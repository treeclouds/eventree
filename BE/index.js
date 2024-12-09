const express = require('express');
const bodyParser = require('body-parser');
const dotenv = require('dotenv');
const path = require('path');
const fileUpload = require('express-fileupload');

const app = express();

app.use(express.json());
app.use(bodyParser.json());
app.use(fileUpload());
app.use(bodyParser.urlencoded({ extended: true }));
app.use(express.static(path.join(__dirname, 'public')));

app.listen(process.env.APP_PORT,
    console.log(`Server running on port ${process.env.APP_PORT}`)
);
