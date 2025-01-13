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

export async function getServerSideProps({ locale }) {
  const translations = await serverSideTranslations(locale, ["common"]);
  console.log("Translations fetched:", translations);
  return {
    props: {
      ...translations,
    },
  };
}
export default Accommodation;
