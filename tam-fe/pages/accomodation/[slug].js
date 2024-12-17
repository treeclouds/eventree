import { useRouter } from "next/router";
import React from "react";

const Accomodation = () => {
  const router = useRouter();
  const { slug } = router.query;
  return <div></div>;
};

export default Accomodation;
