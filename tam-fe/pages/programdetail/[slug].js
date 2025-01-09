import { HeaderBack, ProgramDetailComponent } from "@/components";
import { useRouter } from "next/router";
import React, { useEffect, useState } from "react";
import { serverSideTranslations } from "next-i18next/serverSideTranslations";
import { fetchMyProgramDetail } from "@/services/api";

const ProgramDetail = () => {
  const router = useRouter();
  const { slug } = router.query;
  const [data, setData] = useState(null);
  const [loading, setLoading] = useState(true); // New loading state

  useEffect(() => {
    const getDetailProgram = async () => {
      try {
        setLoading(true); // Set loading to true while fetching data
        const result = await fetchMyProgramDetail(slug);
        if (result) {
          setData(result);
        } else {
          console.log("Unable to fetch program data");
        }
      } catch (error) {
        console.log("Error loading program:", error);
      } finally {
        setLoading(false); // Set loading to false once the data is fetched
      }
    };

    getDetailProgram();
  }, [slug]);

  // Render loading state while data is being fetched
  if (loading) {
    return <div>Loading...</div>; // Or any custom loading indicator
  }

  // Render the component when data is available
  return (
    <div>
      {data ? (
        <ProgramDetailComponent data={data} />
      ) : (
        <div>No program data available</div>
      )}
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


export default ProgramDetail;
