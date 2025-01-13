// pages/index.js
import { LanguageSwitcher } from "@/components";
import { useTranslation } from "next-i18next";
import { serverSideTranslations } from "next-i18next/serverSideTranslations";
import { useEffect, useState } from "react";
import { useRouter } from "next/router";
import Cookies from "universal-cookie";

export default function Home() {
  const cookies = new Cookies();

  const { t } = useTranslation("common");
  const router = useRouter();
  const [loading, setLoading] = useState(true);
  const [token, setToken] = useState(false);

  useEffect(() => {
    const checkToken = async () => {
      const userToken = cookies.get("token");
      if (!userToken) {
        router.push("/login/magic/:token");
      } else {
        router.push("/home");
      }
    };

    checkToken();
  }, [cookies]);

  if (loading) {
    return <p>{t("loading")}</p>; // Show a loading message while checking token
  }

  return (
    <div>
      <LanguageSwitcher />
    </div>
  );
}

export async function getStaticProps({ locale }) {
  return {
    props: {
      ...(await serverSideTranslations(locale, ["common"])),
    },
  };
}
