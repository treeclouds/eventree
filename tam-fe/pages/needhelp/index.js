import { Header, LanguageSwitcher } from "@/components";
import NeedHelpComponent from "@/components/NeedHelpComponent";
import { serverSideTranslations } from "next-i18next/serverSideTranslations";
import React from "react";

const NeedHelpPage = () => {
  return (
    <div>
      <NeedHelpComponent />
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
export default NeedHelpPage;
