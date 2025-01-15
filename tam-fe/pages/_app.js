import { appWithTranslation, useTranslation } from "next-i18next";
import AuthGuard from "@/components/AuthGuard";
import "../styles/globals.css"; // Or your global styles
import "slick-carousel/slick/slick.css";
import "slick-carousel/slick/slick-theme.css";

import { useEffect } from "react";
import { useRouter } from "next/router";

function MyApp({ Component, pageProps }) {
  const { locale } = useRouter();
  const { i18n } = useTranslation();

  useEffect(() => {
    // Only change language if the locale differs from the current language
    if (locale && i18n.language !== locale) {
      i18n.changeLanguage(locale);
    }
  }, [locale, i18n]);

  return (
    <AuthGuard>
      <Component {...pageProps} />
    </AuthGuard>
  );
}

export default appWithTranslation(MyApp);
