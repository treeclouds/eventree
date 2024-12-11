module.exports = {
    apps: [{
        name: 'eventree-backend',
        script: './server.js',
        instances: 4,
        autorestart: true,
        max_memory_restart: '100M',
        env: {
            TZ: "Asia/Jakarta",
        },
    }]
}


