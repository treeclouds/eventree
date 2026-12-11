const Mailgun = require('mailgun.js');
const formData = require('form-data');

module.exports = {
    sendMail: async (to, subject, name, token) => {
        const mailgun = new Mailgun(formData);

        const mg = mailgun.client({ username: 'api', key: process.env.MAIL_TOKEN, host: "smtp.mailgun.org", domain: "toyotadealerconvention.com" });

        mg.messages.create('mg.toyotadealerconvention.com', {
            from: "No Reply <tdc2026@mg.toyotadealerconvention.com>",
            to: to,
            subject: subject,
            template: "participant_new",
            'o:tracking-clicks': 'no',
            'h:X-Mailgun-Variables': { fullname: name, token: token }
        })
            .then(msg => console.log(msg))
            .catch((err) => {
                console.error(err);
            });

        return mg;
    },
    sendSpouseMail: async (to, subject, name, main_name, token) => {
        const mailgun = new Mailgun(formData);
        const mg = mailgun.client({ username: 'api', key: process.env.MAIL_TOKEN, host: "smtp.mailgun.org", domain: "toyotadealerconvention.com" });
        console.log(name);
        console.log(main_name);
        mg.messages.create('mg.toyotadealerconvention.com', {
            from: "No Reply <tdc2026@mg.toyotadealerconvention.com>",
            to: to,
            subject: subject,
            template: "spouse_new",
            'o:tracking-clicks': 'no',
            'h:X-Mailgun-Variables': { fullname: name, main_fullname: main_name, token: token }
        })
            .then(msg => console.log(msg))
            .catch((err) => {
                console.log('ini');
                console.error(err);
            });

        return mg;
    },
    sendSpouseWithoutMail: async (to, subject, main_name, token) => {
        const mailgun = new Mailgun(formData);
        const mg = mailgun.client({ username: 'api', key: process.env.MAIL_TOKEN, host: "smtp.mailgun.org", domain: "toyotadealerconvention.com" });

        mg.messages.create('mg.toyotadealerconvention.com', {
            from: "No Reply <tdc2026@mg.toyotadealerconvention.com>",
            to: to,
            subject: subject,
            template: "spouse_without_mail",
            'o:tracking-clicks': 'no',
            'h:X-Mailgun-Variables': { main_name: main_name, token: token }
        })
            .then(msg => console.log(msg))
            .catch((err) => {
                console.log('ini');
                console.error(err);
            });

        return mg;
    },
    sendProgramReminderMail: async (to, subject, name, token, program_name) => {
        const mailgun = new Mailgun(formData);

        const mg = mailgun.client({ username: 'api', key: process.env.MAIL_TOKEN, host: "smtp.mailgun.org", domain: "toyotadealerconvention.com" });

        mg.messages.create('mg.toyotadealerconvention.com', {
            from: "No Reply <tdc2026@mg.toyotadealerconvention.com>",
            to: to,
            subject: subject,
            template: "reminder_program",
            'o:tracking-clicks': 'no',
            'h:X-Mailgun-Variables': { fullname: name, token: token, program_name : program_name}
        })
            .then(msg => console.log(msg))
            .catch((err) => {
                console.error(err);
            });

        return mg;
    },
}