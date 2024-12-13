const checkFileIsExcel = (filePath) => {
    if (filePath === 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet' ||
        filePath === 'application/vnd.ms-excel') {
        return true;
    } else {
        return false;
    }
};

module.exports = checkFileIsExcel;