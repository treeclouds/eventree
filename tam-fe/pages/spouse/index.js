import SpouseComponent from "@/components/SpouseComponent";
import { serverSideTranslations } from "next-i18next/serverSideTranslations";
import React from "react";

const SpousePage = () => {
  return (
    <div>
      <SpouseComponent />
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
export default SpousePage;
