import { SouvenirComponent } from "@/components";
import React from "react";
import { serverSideTranslations } from "next-i18next/serverSideTranslations";

const Survey = () => {
  return (
    <div>
      <SouvenirComponent />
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
export default Survey;
