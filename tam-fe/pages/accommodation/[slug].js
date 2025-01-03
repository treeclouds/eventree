import React, { useEffect, useState } from "react";
import AccommodationComponent from "@/components/AccommodationComponent";
import { fetchAccommodation, fetchAccommodationDetail } from "@/services/api";
import styled from "styled-components";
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
        console.log(result);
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
  }, []);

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

export default Accommodation;
