import { SurveyComponent } from "@/components";
import { serverSideTranslations } from "next-i18next/serverSideTranslations";
import { useRouter } from "next/router";
import React from "react";

const Survey = () => {
  return (
    <div>
      <SurveyComponent />
    </div>
  );
};

// Fetch translations and other data for this specific slug
export async function getStaticProps({ params, locale }) {
  return {
    props: {
      ...(await serverSideTranslations(locale, ["common"])), // Load translations for the 'common' namespace
      slug: params.slug, // Pass slug to the component
    },
  };
}

// Define dynamic routes
export async function getStaticPaths() {
  // You can pre-generate some slugs or leave it empty for fallback rendering
  return {
    paths: [], // Leave empty if slugs are dynamic
    fallback: "blocking", // Enable fallback for dynamic paths
  };
}

export default Survey;
