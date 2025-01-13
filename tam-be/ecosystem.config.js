module.exports = {
    apps: [{
        name: 'eventree-backend',
        script: './server.js',
        watch: ["server", "client"],
    	// Delay between restart
    	// watch_delay: 1000,
        instances: "max",
        autorestart: true,
        max_memory_restart: '400M',
        env: {
            TZ: "Asia/Jakarta",
        },
    }]
}


