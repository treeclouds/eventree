import React, { useEffect, useState } from "react";
import AccommodationComponent from "@/components/AccommodationComponent";
import { fetchAccommodationDetail } from "@/services/api";
import styled from "styled-components";
import { serverSideTranslations } from "next-i18next/serverSideTranslations";
import { useRouter } from "next/router";
const PageWrapper = styled.div`
  min-height: 100vh;
  display: flex;
  flex-direction: column;
`;

const Accommodation = () => {
  const router = useRouter();

  const { slug } = router.query;

  const [accommodationData, setAccommodationData] = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  useEffect(() => {
    const getAccommodationData = async () => {
      try {
        const result = await fetchAccommodationDetail(slug);
        if (result?.data) {
          setAccommodationData(result.data);
        }
      } catch (error) {
        setError(error.message);
      } finally {
        setLoading(false);
      }
    };

    getAccommodationData();
  }, [slug]);

  return (
    <PageWrapper>
      <AccommodationComponent
        data={accommodationData}
        loading={loading}
        error={error}
      />
    </PageWrapper>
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

export default Accommodation;
