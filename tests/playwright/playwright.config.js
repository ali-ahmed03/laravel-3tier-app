const { defineConfig } = require('@playwright/test');

module.exports = defineConfig({
    testDir: './specs',
    fullyParallel: false,
    reporter: 'list',
    use: {
        baseURL: process.env.BASE_URL || 'http://16.16.192.163',
        browserName: 'chromium',
        headless: true,
        screenshot: 'only-on-failure',
        trace: 'retain-on-failure',
    },
    timeout: 30000,
    expect: {
        timeout: 10000,
    },
});
