const Mailgun = require('mailgun.js');
const formData = require('form-data');

module.exports = {
    sendMail: async (to, subject, name, token) => {
        const mailgun = new Mailgun(formData);

        const mg = mailgun.client({ username: 'api', key: process.env.MAIL_TOKEN, host: "smtp.mailgun.org", domain: "toyotadealerconvention.com" });

        mg.messages.create('mg.toyotadealerconvention.com', {
            from: "No Reply <brad@mg.toyotadealerconvention.com>",
            to: to,
            subject: subject,
            template: "participant",
            'h:X-Mailgun-Variables': { fullname: name, token: token }
        })
            .then(msg => console.log(msg))
            .catch((err) => {
                console.error(err);
            });

        return mg;
    },
}