// next-i18next.config.js
module.exports = {
  i18n: {
    locales: ["en", "en"], // List of languages (English and Indonesian)
    defaultLocale: "en", // Default language (Indonesian)
    localeDetection: false, // Disables automatic locale detection (you can enable it if desired)
  },
  defaultNS: "common",
  ns: ["common"],
  reloadOnPrerender: process.env.NODE_ENV === "development", // Optional: allows reloading on every page load in development
};
