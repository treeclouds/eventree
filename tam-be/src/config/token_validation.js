const jwt = require("jsonwebtoken");

exports.tokenValidation = async (req, res, next) => {
    try {
        if (req.headers.authorization) {
            let token = '';
            token = await req.headers.authorization.split(" ")[1];

            const decodeToken = jwt.verify(token, process.env.SECRET_KEY);
            console.log(decodeToken);
            if (decodeToken.id) {
                req.user = decodeToken;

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