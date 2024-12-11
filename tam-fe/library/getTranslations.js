import { serverSideTranslations } from "next-i18next/serverSideTranslations";

export async function getTranslations(locale, namespaces = ["common"]) {
  return {
    ...(await serverSideTranslations(locale, namespaces)),
  };
}
