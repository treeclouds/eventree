/** @type {import('next').NextConfig} */
const nextConfig = {
  reactStrictMode: true,
  compiler: {
    styledComponents: true,
  },
  i18n: {
    locales: ["en", "id"], // Supported languages
    defaultLocale: "en", // Default language (Indonesian)
  },
};

export default nextConfig;
