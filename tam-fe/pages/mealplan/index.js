import MealPlan from "@/components/MealPlan";
import React from "react";
import { serverSideTranslations } from "next-i18next/serverSideTranslations";

const MealPlans = () => {
  return (
    <div style={{ backgroundColor: "#F5F5F5", minHeight: "100vh" }}>
      <MealPlan />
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

export default MealPlans;
