import { HeaderBack, ProgramDetailComponent } from "@/components";
import { useRouter } from "next/router";
import React from "react";
import { serverSideTranslations } from "next-i18next/serverSideTranslations";

const ProgramDetail = () => {
  const router = useRouter();
  const { slug } = router.query;
  return (
    <div>
      <ProgramDetailComponent id={slug} />
    </div>
  );
};

export async function getServerSideProps({ locale }) {
  const translations = await serverSideTranslations(locale, ["common"]);
  console.log("Translations fetched:", translations);
  return {
    props: {
      ...translations,
    },
  };
}
export default ProgramDetail;
