import { SurveyComponent } from "@/components";
import { useRouter } from "next/router";
import React from "react";

const Survey = () => {
  const router = useRouter();
  const { slug } = router.query;
  return (
    <div>
      <SurveyComponent />
    </div>
  );
};

export default Survey;
