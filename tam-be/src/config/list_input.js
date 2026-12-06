// List fields from dashboard forms (program rules, dress code rules, survey
// options). They used to be comma separated text, so any item containing a
// comma ("Hadir 15 menit sebelum acara, lalu ...") was split in two on save.

const cleanList = (items) => items
    .map((item) => String(item ?? '').trim())
    .filter((item) => item !== '');

// Textareas: one item per line.
const linesToList = (value) => (Array.isArray(value)
    ? cleanList(value)
    : cleanList(String(value ?? '').split(/\r?\n/)));

// Survey options: the form sends arrays. A plain string still comes from
// older clients, where options were comma separated.
const optionsToList = (value) => (Array.isArray(value)
    ? cleanList(value)
    : cleanList(String(value ?? '').split(',')));

// For textareas in EJS: stored jsonb array -> one item per line.
const listToLines = (value) => (Array.isArray(value) ? value.join('\n') : (value ?? ''));

module.exports = { linesToList, optionsToList, listToLines };
