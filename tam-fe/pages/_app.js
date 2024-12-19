// pages/_app.js
import { appWithTranslation } from "next-i18next";
import AuthGuard from "@/components/AuthGuard";
import "../styles/globals.css"; // Or your global styles
import "slick-carousel/slick/slick.css";
import "slick-carousel/slick/slick-theme.css";


function MyApp({ Component, pageProps }) {
  return (
    <AuthGuard>
      <Component {...pageProps} />
    </AuthGuard>
  );
}

export default appWithTranslation(MyApp);
