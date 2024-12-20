import { useRouter } from "next/router";
import React, { useEffect, useState } from "react";
import Cookies from "universal-cookie";

const PageLogin = () => {
  const router = useRouter();
  const { slug } = router.query;
  const cookies = new Cookies();

  useEffect(() => {
    if (slug) {
      cookies.set("token", slug, { path: "/" });
    }
  }, [slug]); // Runs when slug changes

  return <div>Hellow</div>;
};

export default PageLogin;
