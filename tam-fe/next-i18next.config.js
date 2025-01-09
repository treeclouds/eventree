module.exports = {
  i18n: {
    locales: ["en", "id"],
    defaultLocale: "en",
    localeDetection: false,
  },
  defaultNS: "common",
  ns: ["common"],
  fallbackLng: {
    default: ["en"], // Fallback to English if translations are missing
  },
  react: {
    useSuspense: false, // Important for server-side rendering
  },
};
