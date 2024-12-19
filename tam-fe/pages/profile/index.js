import { Header, LanguageSwitcher } from "@/components";
import ProfileComponent from "@/components/ProfileComponent";
import { serverSideTranslations } from "next-i18next/serverSideTranslations";
import React from "react";

const ProfilePage = () => {
  return (
    <div>
      <ProfileComponent />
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
export default ProfilePage;
