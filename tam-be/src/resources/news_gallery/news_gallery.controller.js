const pool = require('../../config/connect');
const axios = require('axios');

module.exports = {
    get: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            const { id } = req.user;
            const { lang, category } = req.query;
            let lang_query = ``;

            if (lang == 'id') {
                lang_query = `
                    tbl_news_gallery.title_id AS title,
                `;
            } else {
                lang_query = `
                tbl_news_gallery.title_en AS title,
            `;
            }
            // if (category) {
            //     category_query = `AND tbl_news_gallery.category = '${category}'`;
            // }
            const data = await connect.query(`
                SELECT 
                    tbl_news_gallery.id AS id,
                    ${lang_query}
                    COALESCE(ARRAY_AGG(tbl_news_gallery_image.image) FILTER (WHERE tbl_news_gallery_image.image IS NOT NULL), ARRAY[]::text[]) AS images,
                    COALESCE(ARRAY_AGG(tbl_news_gallery_image.thumbnail) FILTER (WHERE tbl_news_gallery_image.thumbnail IS NOT NULL), ARRAY[]::text[]) AS thumbnails
                FROM 
                    tbl_user_program
                INNER JOIN
                    tbl_news_gallery
                ON
                    tbl_news_gallery.program_id=tbl_user_program.program_id
                LEFT JOIN 
                    tbl_news_gallery_image
                ON
                    tbl_news_gallery_image.ng_id=tbl_news_gallery.id
                WHERE 
                    tbl_user_program.user_id = $1   
                GROUP BY tbl_user_program.id, tbl_news_gallery.id
            `, [id]);

            return res.status(200).send({
                status: true,
                message: "SUCCESS",
                result: data.rows,
            });
        } catch (e) {
            console.log(e);
            return res.status(500).send({
                status: false,
                message: 'Server failure!',
            });
        } finally {
            connect.release();
        }
    },
    detail: async (req, res, next) => {
        const connect = await pool.connect();
        try {
            const { id } = req.params;
            const { lang, page = 1, category } = req.query; // Default to page 1 if not provided
            const limit = 10;
            const offset = (page - 1) * limit;

            let lang_query = ``;
            let category_query = ``;
            console.log(category);
            if (lang === 'id') {
                lang_query = `
                    tbl_news_gallery.title_id AS title,
                    tbl_news_gallery.description_id AS description,
                `;
            } else {
                lang_query = `
                    tbl_news_gallery.title_en AS title,
                    tbl_news_gallery.description_en AS description,
                `;
            }

            if (category) {
                category_query = `AND tbl_news_gallery_image.category = '${category}'`;
            }

            const categoriesList = await connect.query(`
                SELECT
                    name
                FROM 
                    tbl_news_gallery_category 
                WHERE     
                    ng_id = $1
                ORDER BY 
                    created_at ASC
            `, [id]);

            const detail = await connect.query(`
                SELECT
                    ${lang_query}
                    COUNT(tbl_news_gallery_image.id) AS total_image,
                    ARRAY(
                        SELECT image
                        FROM tbl_news_gallery_image
                        WHERE tbl_news_gallery_image.ng_id = tbl_news_gallery.id
                         ${category_query}
                        LIMIT $2 OFFSET $3
                    ) AS images,
                    ARRAY(
                        SELECT thumbnail
                        FROM tbl_news_gallery_image
                        WHERE tbl_news_gallery_image.ng_id = tbl_news_gallery.id
                         ${category_query}
                        LIMIT $2 OFFSET $3
                    ) AS thumbnails
                FROM
                    tbl_news_gallery
                LEFT JOIN tbl_news_gallery_image
                    ON tbl_news_gallery_image.ng_id = tbl_news_gallery.id
                WHERE tbl_news_gallery.id = $1
                GROUP BY tbl_news_gallery.id
            `, [id, limit, offset]);

            const totalImagesQuery = await connect.query(`
                SELECT COUNT(*) AS total_images
                FROM tbl_news_gallery_image
                WHERE ng_id = $1
                ${category_query}
            `, [id]);

            const totalImages = parseInt(totalImagesQuery.rows[0].total_images, 10);
            const totalPages = Math.ceil(totalImages / limit);
            let listCategory = [];
            categoriesList.rows.forEach(element => {
                listCategory.push(element.name);
            });
            return res.status(200).send({
                status: true,
                message: "SUCCESS",
                result: detail.rows[0] ?? null,
                category: listCategory,
                pagination: {
                    currentPage: parseInt(page, 10),
                    totalPages,
                    totalImages,
                },
            });
        } catch (e) {
            console.error(e);
            return res.status(500).send({
                status: false,
                message: 'Server failure!',
            });
        } finally {
            connect.release();
        }
    },
    download: async (req, res) => {
        try {
            const { url } = req.query;

            if (!url) {
                return res.status(400).send("Image URL is required");
            }

            if (!url.startsWith('https://d2sohzqkgkge3s.cloudfront.net')) {
                return res.status(403).send("Forbidden");
            }

            const response = await axios.get(url, {
                responseType: 'arraybuffer',
            });

            const filename = url.split('/').pop() || 'image.jpg';

            res.setHeader('Content-Type', response.headers['content-type'] || 'application/octet-stream');
            res.setHeader(
                'Content-Disposition',
                `attachment; filename="${filename}"`
            );

            return res.send(response.data);
        } catch (error) {
            console.error("Download error:", error.message);
            return res.status(500).send("Download failed");
        }
    }
};