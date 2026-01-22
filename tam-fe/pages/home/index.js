import { Header, LanguageSwitcher } from "@/components";
import HomeComponent from "@/components/HomeComponent";
import { serverSideTranslations } from "next-i18next/serverSideTranslations";
import React from "react";

const Home = () => {
  return (
    <div
      style={{
        background:'#fff'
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
