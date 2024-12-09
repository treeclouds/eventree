import express from 'express';
import { loadNuxt, build } from 'nuxt';

// Initialize Express app
const app = express();
const isDev = process.env.NODE_ENV !== 'production';

// Example Express API route
app.get('/api/hello', (req, res) => {
    res.json({ message: 'Hello from Express API!' });
});

// Set up Nuxt 3
async function start() {
    const nuxt = await loadNuxt(isDev ? 'dev' : 'start'); // Load Nuxt in development or production mode

    if (isDev) {
        await build(nuxt); // Build Nuxt if in development mode
    }

    // Use Nuxt's rendering middleware to handle frontend requests
    app.use(nuxt.render);

    // Start the server
    const port = process.env.PORT || 3000;
    app.listen(port, () => {
        console.log(`Server running at http://localhost:${port}`);
    });
}

start().catch((error) => {
    console.error(error);
    process.exit(1);
});
