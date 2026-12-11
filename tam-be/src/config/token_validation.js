const { verifyToken } = require("./jwt");

exports.tokenValidation = async (req, res, next) => {
    try {
        if (req.headers.authorization) {
            let token = '';
            token = await req.headers.authorization.split(" ")[1];

            const decodeToken = verifyToken(token);
            if (decodeToken.id) {
                // Only the id is trusted; older tokens may still carry a full user row.
                req.user = { id: decodeToken.id };

                next();
            } else {
                return res.status(401).send({
                    status: false,
                    message: 'Innvalid Token Credentials!',
                });
            }
        } else {
            return res.status(401).send({
                status: false,
                message: 'Invalid Token Credentials!',
            });
        }
    } catch (e) {
        return res.status(401).send({
            status: false,
            message: 'Innvalid Token Credentials!',
        });
    }
};