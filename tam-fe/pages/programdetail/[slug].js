import { HeaderBack, ProgramDetailComponent } from "@/components";
import { useRouter } from "next/router";
import React, { useEffect, useState } from "react";
import { serverSideTranslations } from "next-i18next/serverSideTranslations";
import { fetchMyProgramDetail } from "@/services/api";
import { useTranslation } from "next-i18next";

const ProgramDetail = () => {
  const router = useRouter();
  const { slug } = router.query;
  const { i18n } = useTranslation(); // Use next-i18next's useTranslation hook
  const [data, setData] = useState(null);
  const [loading, setLoading] = useState(true);

  // Sync i18n language with the router's locale
  useEffect(() => {
    if (router.locale !== i18n.language) {
      i18n.changeLanguage(router.locale); // Ensure the correct language is set
    }
  }, [router.locale, i18n]);

  useEffect(() => {
    if (!router.isReady) return;

    const getDetailProgram = async () => {
      try {
        setLoading(true);
        const result = await fetchMyProgramDetail(slug);
        if (result) {
          setData(result);
        } else {
          console.log("Unable to fetch program data");
        }
      } catch (error) {
        console.log("Error loading program:", error);
      } finally {
        setLoading(false);
      }
    };

    getDetailProgram();
  }, [router.isReady, slug]);

  if (loading) {
    return <div>Loading...</div>;
  }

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

// Fetch translations and data
export async function getStaticProps({ params, locale }) {
  return {
    props: {
      ...(await serverSideTranslations(locale, ["common"])), // Load the 'common' namespace
      slug: params.slug,
    },
  };
}

// Define dynamic paths
// export async function getStaticPaths() {
//   return {
//     paths,
//     fallback: "blocking",
//   };
// }
export async function getStaticPaths({ locales }) {
  const projects = getProjects({ locale: "en" });
  const paths = projects.flatMap((_project) => {
    return locales.map((locale) => {
      return {
        params: {
          type: _project.slug,
          slug: _project.slug,
        },
        locale: locale,
      };
    });
  });

  return {
    paths,
    fallback: true,
  };
}

export default ProgramDetail;
