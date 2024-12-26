import { accommodationComponent, HeaderBack } from "@/components";
import { useRouter } from "next/router";
import React from "react";

const accommodation = () => {
  const router = useRouter();
  const { slug } = router.query;
  return (
    <div>
      <accommodationComponent />
    </div>
  );
};

export default accommodation;
