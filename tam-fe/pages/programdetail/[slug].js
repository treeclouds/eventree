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
  return {
    props: {
      ...(await serverSideTranslations(locale, ["common"])),
    },
  };
}
export default ProgramDetail;
