const crypto = require('crypto');
const bcrypt = require('bcryptjs');

// Participants sign in with magic links only; the app never asks them for a
// password. Accounts created by imports or spouse invites used to share one
// known default password ("12345678" / "P4ssw0rd"), so anyone who knew a
// participant's email or phone could log in as them through the password API.
// New accounts get a random password nobody knows instead.
const randomPasswordHash = () => bcrypt.hash(crypto.randomBytes(24).toString('base64url'), 10);

module.exports = { randomPasswordHash };
