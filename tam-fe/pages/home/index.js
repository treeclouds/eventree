import { Header, LanguageSwitcher } from "@/components";
import HomeComponent from "@/components/HomeComponent";
import { serverSideTranslations } from "next-i18next/serverSideTranslations";
import React from "react";

const Home = () => {
  return (
    <div
      style={{
        background:
          "linear-gradient(107deg, rgba(245, 245, 245, 1) 24%, rgba(236, 244, 246, 1) 37%, rgba(236, 244, 246, 1) 49%, rgba(227, 243, 247, 1) 63%, rgba(179, 235, 255, 1) 100%)",
      }}
    >
      <Header />
      <HomeComponent />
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
export default Home;
