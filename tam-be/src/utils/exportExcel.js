const xlsx = require('xlsx');

module.exports = function exportToExcel(res, {
    rows,
    sheetName,
    fileName,
    header
}) {
    if (!rows || rows.length === 0) {
        return false;
    }

    const workbook = xlsx.utils.book_new();

    const worksheet = xlsx.utils.json_to_sheet(rows);

    if (header) {
        xlsx.utils.sheet_add_aoa(worksheet, [header], { origin: 'A1' });
    }

    xlsx.utils.book_append_sheet(workbook, worksheet, sheetName);

    const buffer = xlsx.write(workbook, {
        type: 'buffer',
        bookType: 'xlsx'
    });

    res.setHeader(
        'Content-Type',
        'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet'
    );
    res.setHeader(
        'Content-Disposition',
        `attachment; filename=${fileName}`
    );

    res.send(buffer);
    return true;
};
