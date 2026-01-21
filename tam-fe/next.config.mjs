/** @type {import('next').NextConfig} */
const nextConfig = {
  reactStrictMode: true,
  compiler: {
    styledComponents: true,
  },
  i18n: {
    locales: ["en", "id"], // Supported languages
    defaultLocale: "id", // Default language
    localeDetection: false, // Turn off automatic language detection
  },
  images: {
    domains: ["d2sohzqkgkge3s.cloudfront.net"], // Add the allowed domain here
  },
};

export default nextConfig;
