import { Header, LanguageSwitcher } from "@/components";
import FaqGeneralComponent from "@/components/FaqGeneralComponent";
import { serverSideTranslations } from "next-i18next/serverSideTranslations";
import React from "react";

const FaqGeneralPage = () => {
  return (
    <div>
      <FaqGeneralComponent />
    </div>
  );
};
export async function getStaticProps({ locale }) {
  return {
    props: {
      ...(await serverSideTranslations(locale, ["common"])),
    },
  };
}
export default FaqGeneralPage;
