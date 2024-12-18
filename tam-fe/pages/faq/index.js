import { Header, LanguageSwitcher } from "@/components";
import FaqComponent from "@/components/FaqComponent";
import { serverSideTranslations } from "next-i18next/serverSideTranslations";
import React from "react";

const FaqPage = () => {
  return (
    <div>
      <FaqComponent />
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
export default FaqPage;
