const { uploadFile } = require('../config/upload_configuration');
const path = require('path');
const { getRandFileName } = require('../config/rand_filename');
const fs = require('fs');
const { generateQr } = require('./generate_qr');

module.exports = {
    normalizeArrayInput: (input) => {
        return Array.isArray(input) ? input : (input ? [input] : []);
    },

    handleFileUploads: async (files) => {
        if (!files) return {};

        const uploadPaths = {
            program: 'program/',
            setting: 'setting_layout/',
            dress_code_image: 'dress_code/'
        };

        const results = {};

        for (const [key, folder] of Object.entries(uploadPaths)) {
            if (files[key]) {
                const randName = getRandFileName();
                const extension = path.extname(files[key].name);
                const filePath = folder + randName + extension;
                await uploadFile(files[key], filePath);
                results[`${key}Image`] = filePath;
            }
        }

        return results;
    },

    updateMainProgram: async (connect, data) => {
        console.log(data);
        const query = `
            UPDATE tbl_programs SET 
                title_id = $1, title_en = $2,
                description_id = $3, description_en = $4,
                address = $5, venue = $6,
                latitude = $7, longitude = $8,
                date = $9, start_time = $10,
                end_time = $11, rules_id = $12,
                rules_en = $13
                ${data.image ? ', image = $14' : ''}
                 ${data.setting_layout ? ', setting_layout = $' + (data.image ? '15' : '14') : ''}
          WHERE id::TEXT = $${data.image && data.setting_layout ? '16' :
                data.image || data.setting_layout ? '15' : '14'}
        `;

        const values = [
            data.title_id, data.title_en,
            data.description_id, data.description_en,
            data.address, data.venue,
            data.latitude, data.longitude,
            data.date, data.start_time,
            data.end_time, data.program_rules.id,
            data.program_rules.en
        ];

        if (data.image) {
            values.push(data.image);
        }
        if (data.setting_layout) {
            values.push(data.setting_layout);
        }
        values.push(data.id);

        await connect.query(query, values);
    },

    upsertProgramInformation: async (connect, data) => {
        const check = await connect.query(
            'SELECT id FROM tbl_program_information WHERE program_id = $1',
            [data.program_id]
        );

        if (check.rowCount === 0) {
            await connect.query(`
                INSERT INTO tbl_program_information(program_id, title_id, title_en)
                VALUES($1, $2, $3)
            `, [data.program_id, data.information_id, data.information_en]);
        } else {
            await connect.query(`
                UPDATE tbl_program_information 
                SET title_id = $1, title_en = $2 
                WHERE id = $3
            `, [data.information_id, data.information_en, check.rows[0].id]);
        }
    },

    upsertProgramDressCode: async (connect, data) => {
        const check = await connect.query(
            'SELECT id FROM tbl_program_dress_code WHERE program_id = $1',
            [data.program_id]
        );

        console.log(data.image);

        if (check.rowCount === 0) {
            await connect.query(`
                INSERT INTO tbl_program_dress_code(
                    program_id, title_id, title_en, 
                    image, rules_id, rules_en
                )
                VALUES($1, $2, $3, $4, $5, $6)
            `, [
                data.program_id, data.title_id, data.title_en,
                data.image, data.rules.id, data.rules.en
            ]);
        } else {
            await connect.query(`
                UPDATE tbl_program_dress_code 
                SET title_id = $1, title_en = $2,
                    rules_id = $3, rules_en = $4
                    ${data.image ? ', image = $5' : ''}
                WHERE id = $${data.image ? '6' : '5'}
            `, [
                data.title_id, data.title_en,
                data.rules.id, data.rules.en,
                ...(data.image ? [data.image] : []),
                check.rows[0].id
            ]);
        }
    },

    updateProgramRundown: async (connect, data) => {
        await connect.query(
            'DELETE FROM tbl_program_rundown WHERE program_id = $1',
            [data.program_id]
        );

        const query = `
            INSERT INTO tbl_program_rundown(
                program_id, activity_id, activity_en, start_time
            )
            VALUES($1, $2, $3, $4)
        `;

        for (const activity of data.activities) {
            await connect.query(query, [
                data.program_id,
                activity.activity_id,
                activity.activity_en,
                activity.start_time
            ]);
        }
    },

    updateProgramRules: async (connect, data) => {
        await connect.query(
            'DELETE FROM tbl_program_rules WHERE program_id = $1',
            [data.program_id]
        );

        if (data.rules.length > 0) {
            const query = `
                INSERT INTO tbl_program_rules(program_id, title_id, title_en)
                VALUES($1, $2, $3)
            `;

            for (const rule of data.rules) {
                await connect.query(query, [
                    data.program_id,
                    rule.id,
                    rule.en
                ]);
            }
        }
    },

    handleQRCodeUpdate: async (connect, programId) => {
        const checkProgram = await connect.query(
            'SELECT qr_data, access_pass FROM tbl_programs WHERE id = $1',
            [programId]
        );

        if (checkProgram.rows[0]?.qr_data) {
            const generatedQR = await generateQr(checkProgram.rows[0].access_pass, programId);


            try {
                const publicFolderPath = path.resolve(__dirname, 'public');
                const qrFilePath = path.join(publicFolderPath, generatedQR.name);


                const fileExists = await fs.promises.access(qrFilePath)
                    .then(() => true)
                    .catch(() => false);

                if (fileExists) {
                    const fileBuffer = await fs.promises.readFile(qrFilePath);

                    const file = {
                        data: fileBuffer,
                        mimetype: 'image/png',
                    };

                    await uploadFile(file, generatedQR.key);
                    await connect.query(
                        'UPDATE tbl_programs SET qr_data = $1 WHERE id = $2',
                        [generatedQR.key, programId]
                    );


                    await fs.promises.unlink(qrFilePath);
                }
            } catch (error) {
                console.error('Error handling QR code update:', error);
                throw error;
            }
        }
    },

    generateQr: async (accessPass, programId) => {
        try {

            const randomString = crypto.randomBytes(8).toString('hex');
            const fileName = `qr_${programId}_${randomString}.png`;


            const publicPath = path.resolve(__dirname, 'public');
            const qrPath = path.join(publicPath, fileName);


            const qrOptions = {
                errorCorrectionLevel: 'H',
                type: 'png',
                quality: 0.92,
                margin: 1,
                width: 300,
                color: {
                    dark: '#000000',
                    light: '#ffffff'
                }
            };

            await QRCode.toFile(qrPath, accessPass, qrOptions);

            const storageKey = `qr_codes/${programId}/${fileName}`;

            return {
                name: fileName,
                key: storageKey
            };
        } catch (error) {
            console.error('Error generating QR code:', error);
            throw new Error('Failed to generate QR code');
        }
    }
}