var express = require('express');
var router = express.Router();
const pool = require('../config/connect');

router.post('/create', async (req, res, next) => {
    const connect = await pool.connect();
    try {
        const { title, description } = req.body;

        await connect.query(`
            INSERT INTO tbl_faq (title, description) 
            VALUES ($1, $2)    
        `, [title, description]);

        req.flash('success', 'Faq successfully created!');
        return res.redirect('/faq');
    } catch (e) {
        req.flash('failure', 'Failed created!');
        return res.redirect('/faq');
    } finally {
        connect.release();
    }
});

const faqFields = (body) => ({
    title: String(body.title ?? '').trim(),
    description: String(body.description ?? '').trim(),
});

router.post('/update/:id', async (req, res) => {
    const { id } = req.params;
    const { title, description } = faqFields(req.body);
    if (!title || !description) {
        req.flash('failure', 'Title and description are required');
        return res.redirect('/faq/edit/' + id);
    }
    try {
        const result = await pool.query(`
            UPDATE tbl_faq SET title = $1, description = $2, updated_at = NOW()
            WHERE id::TEXT = $3 AND deleted_at IS NULL
        `, [title, description, id]);
        if (result.rowCount === 0) {
            req.flash('failure', 'FAQ not found');
        } else {
            req.flash('success', 'FAQ successfully updated!');
        }
    } catch (e) {
        console.error('[FAQ update]', e);
        req.flash('failure', 'Failed to update FAQ');
    }
    return res.redirect('/faq');
});

// Soft delete: the row keeps its data and can be restored by clearing deleted_at.
router.post('/delete/:id', async (req, res) => {
    try {
        const result = await pool.query(`
            UPDATE tbl_faq SET deleted_at = NOW(), updated_at = NOW()
            WHERE id::TEXT = $1 AND deleted_at IS NULL
        `, [req.params.id]);
        req.flash(result.rowCount ? 'success' : 'failure', result.rowCount ? 'FAQ deleted' : 'FAQ not found');
    } catch (e) {
        console.error('[FAQ delete]', e);
        req.flash('failure', 'Failed to delete FAQ');
    }
    return res.redirect('/faq');
});

module.exports = router;