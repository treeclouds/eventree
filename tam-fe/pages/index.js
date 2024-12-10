// pages/index.js
import { LanguageSwitcher } from "@/components";
import { useTranslation } from "next-i18next";
import { serverSideTranslations } from "next-i18next/serverSideTranslations";
export default function Home() {
  const { t } = useTranslation("common"); // 'common' refers to the common.json file

  return (
    <div>
      <LanguageSwitcher />
      <h1>{t("greeting")}</h1>
      <p>{t("welcome")}</p>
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
