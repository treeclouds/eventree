// pages/_app.js
import { appWithTranslation } from "next-i18next";
import AuthGuard from "@/components/AuthGuard";
import "../styles/globals.css"; // Or your global styles
import "slick-carousel/slick/slick.css";
import "slick-carousel/slick/slick-theme.css";
import Cookies from "universal-cookie";

import { useEffect } from "react";
import { useRouter } from "next/router";

function MyApp({ Component, pageProps }) {
  const router = useRouter();

  useEffect(() => {
    const cookies = new Cookies(); // Instantiate Cookies class
    const storedLocale = cookies.get("NEXT_LOCALE"); // Get locale from cookies

    if (storedLocale && storedLocale !== router.locale) {
      router.push(router.pathname, router.asPath, { locale: storedLocale });
    }

    console.log("router.locale", router.locale);
    console.log("storedLocale", storedLocale);
  }, [router]);

  return (
    <AuthGuard>
      <Component {...pageProps} />
    </AuthGuard>
  );
}

export default appWithTranslation(MyApp);
