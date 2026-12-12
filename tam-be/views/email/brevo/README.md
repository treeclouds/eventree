# Brevo email templates

The HTML for the four emails the app sends when `MAIL_PROVIDER=brevo`.

| File | Template | Variables |
|---|---|---|
| `participant_new.html` | Invitation to the main participant | `fullname`, `token` |
| `spouse_new.html` | Invitation to a spouse with their own email | `fullname`, `main_fullname`, `token` |
| `spouse_without_mail.html` | Spouse's link, sent to the main participant | `main_name`, `token` |
| `reminder_program.html` | Reminder 1 hour before a program | `fullname`, `token`, `program_name` |

`token` is the participant's full magic-login URL. In Brevo the variables are
written as `{{ params.fullname }}`.

## Sending

With `MAIL_PROVIDER=brevo`, an email whose `BREVO_TEMPLATE_*` is empty is sent
as its file here, with the variables filled in by the app: nothing has to be
set up in Brevo except the API key and a verified sender. Set a template id
only to send a template edited in Brevo instead.

## Setup in Brevo (optional)

1. Campaigns → Templates → New template → Paste your code, paste the file,
   and save. The subject set in Brevo is replaced by the one the app sends.
2. Activate the template, then put its ID in `.env`:
   `BREVO_TEMPLATE_PARTICIPANT_NEW`, `BREVO_TEMPLATE_SPOUSE_NEW`,
   `BREVO_TEMPLATE_SPOUSE_WITHOUT_MAIL`, `BREVO_TEMPLATE_REMINDER_PROGRAM`.
3. Verify the sender address used in `MAIL_FROM_EMAIL` (Senders, domains &
   dedicated IPs), and set `MAIL_PROVIDER=brevo` and `BREVO_API_KEY`.
4. Turn off click tracking for transactional email, so each participant gets
   their magic link as is and not a tracking redirect.

Images are served from the CloudFront CDN. The event date and place in the
invitation text are plain text: edit them in Brevo for each event.
