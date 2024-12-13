const moveFile = (file, destination) => {
    return new Promise((resolve, reject) => {
        file.mv(destination, (err) => {
            if (err) {
                reject(err);
                return false;
            } else {
                resolve();
                return true;
            }
        });
    });
};

module.exports = moveFile;