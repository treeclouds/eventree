import { AccommodationComponent, HeaderBack } from "@/components";
import { useRouter } from "next/router";
import React from "react";

const accommodation = () => {
  const router = useRouter();
  const { slug } = router.query;
  return (
    <div>
      <AccommodationComponent />
    </div>
  );
};

export default accommodation;
