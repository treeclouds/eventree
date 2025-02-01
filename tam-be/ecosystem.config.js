module.exports = {
    apps: [{
        name: 'eventree-backend',
        script: './server.js',
        watch: ["server", "client"],
    	// Delay between restart
    	// watch_delay: 1000,
        instances: 4,
        // autorestart: true,
        max_memory_restart: '200M',
        env: {
            TZ: "Asia/Jakarta",
        },
    }]
}


