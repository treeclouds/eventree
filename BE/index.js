import express from 'express';

import bodyParser from 'body-parser';
import dotenv from 'dotenv';
import path from 'path';
import fileUpload from 'express-fileupload';
import { createNuxt, build } from 'nuxt';
import { fromNodeMiddleware } from 'h3';

const app = express();

app.use(express.json());
app.use(bodyParser.json());
app.use(fileUpload());
app.use(bodyParser.urlencoded({ extended: true }));
// app.use(express.static(path.join(__dirname, 'public')));

async function start() {
    // Load Nuxt
    const nuxt = await createNuxt();
    await nuxt.ready();

    app.use(fromNodeMiddleware(nuxt.server.app));

    // Start the server
    const port = process.env.PORT || 3000;
    app.listen(port, () => {
        console.log(`Server running on http://localhost:${port}`);
    });
}

start();