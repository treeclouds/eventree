import React, { useEffect, useState } from "react";
import AccommodationComponent from "@/components/AccommodationComponent";
import { fetchAccommodation } from "@/services/api";
import styled from "styled-components";

const PageWrapper = styled.div`
  min-height: 100vh;
  display: flex;
  flex-direction: column;
`;

const Accommodation = () => {
  const [accommodationData, setAccommodationData] = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  useEffect(() => {
    const getAccommodationData = async () => {
      try {
        const result = await fetchAccommodation();
        if (result?.data?.length > 0) {
          setAccommodationData(result.data[0]);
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
      <AccommodationComponent data={accommodationData} loading={loading} error={error} />
    </PageWrapper>
  );
};

export default Accommodation;
