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

export async function getServerSideProps({ locale }) {
  const translations = await serverSideTranslations(locale, ["common"]);
  console.log("Translations fetched:", translations);
  return {
    props: {
      ...translations,
    },
  };
}

export default ProgramDetail;
