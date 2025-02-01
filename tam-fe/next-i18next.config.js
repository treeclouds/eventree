module.exports = {
  i18n: {
    locales: ["en", "id"],// Your supported languages
    defaultLocale: 'en',
    localeDetection: true, // Automatic locale detection
  },
  react: {
    useSuspense: false, // This can help avoid issues with SSR
  },
};