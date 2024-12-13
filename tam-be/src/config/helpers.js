const bcrypt = require('bcryptjs');

module.exports = {
    splitId: (data) => {
        var result = '';
        var id = data.split(" ");
        for (let i = 0; i < id.length; i++) {
            const d = id[i].charAt(0);
            result += d;
        }

        return result;
    },
    generateImportRequest: async (data) => {
        // var id = module.exports.splitId(data.__EMPTY_5);
        var id = data.__EMPTY_5 ?? 'TEST';
        var name = data.__EMPTY_8 ?? '';
        var company_name = data.__EMPTY_5 ?? '';
        var category = data.__EMPTY_6 ?? '';
        var email = data['10'] ?? module.exports.generateRandomEmail(15);
        var phone = data['9'] ?? Math.floor(Math.random() * 899999 + 100000);
        var company_branch = data.__EMPTY_15 ?? '';
        var passBcrypted = await bcrypt.hash('12345678', 10);
        var position = data.__EMPTY_7;
        var gender = data['6'];

        var fields = [
            name,
            email,
            phone,
            passBcrypted,
            '',
            null,
            null,
            category,
            gender,
            company_name,
            company_branch,
            position,
        ];

        return fields;
    },
    generateRandomEmail: (length) => {
        let result = '';
        const characters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
        const charactersLength = characters.length;
        let counter = 0;
        while (counter < length) {
            result += characters.charAt(Math.floor(Math.random() * charactersLength));
            counter += 1;
        }
        return result + '@g.toyotadealerconvention.com';
    }
}