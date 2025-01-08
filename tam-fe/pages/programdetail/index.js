import React from "react";
import { serverSideTranslations } from "next-i18next/serverSideTranslations";

const ProgramDetail = () => {
  return <div>ProgramDetail</div>;
};
export async function getStaticProps({ locale }) {
  return {
    props: {
      ...(await serverSideTranslations(locale, ["common"])),
    },
  };
}
export default ProgramDetail;
