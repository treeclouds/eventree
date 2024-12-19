const Mailgun = require('mailgun.js');
const formData = require('form-data');

module.exports = {
    sendMail: async (to, subject, text, html) => {
        const mailgun = new Mailgun(formData);

        const mg = mailgun.client({ username: 'api', key: process.env.MAIL_TOKEN, host: "smtp.mailgun.org", domain: "toyotadealerconvention.com" });

        mg.messages.create('mg.toyotadealerconvention.com', {
            from: "Excited User <brad@mg.toyotadealerconvention.com>",
            to: to,
            // to: 'fazrilramadhan2000@gmail.com',
            subject: subject,
            text: text,
            html: html,
        })
            .then(msg => console.log(msg))
            .catch((err) => {
                console.error(err);
            });

        return mg;
    },
}