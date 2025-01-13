import { HeaderBack, ProgramDetailComponent } from "@/components";
import { useRouter } from "next/router";
import React from "react";

const ProgramDetail = () => {
  const router = useRouter();
  const { slug } = router.query;
  return (
    <div>
      <ProgramDetailComponent id={slug} />
    </div>
  );
};

export default ProgramDetail;
