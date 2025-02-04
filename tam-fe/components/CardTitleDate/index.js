import React from "react";
import { WrapperCard } from "./element";
import Gap from "../Gap";
import { useRouter } from "next/router";

const Card = ({ souvenirEligible,data, key, width="unset" }) => {
  const router = useRouter();
  const handleClick = () => {
    router.push(data?.link);
  };

  return (
    <WrapperCard
      backgroundimage={data?.background}
      key={key}
      onClick={handleClick}
      width={width}
    >
      {data?.info ? (
        <div className="item1">
          <div className="body-02 info-data">{data?.info}</div>
        </div>
      ) : null}
      <div className="item2">
        <p className="body-02">
          {data?.type === "other" ? data?.subTitle : ""}
          {data?.link === "/souvenir" ? "Complete the Survey" : ""}
        </p>
        <p className="heading-01 semibold pt-3">
        

          {data?.title 
  ? data?.title 
  : (souvenirEligible ? "Claim Your Souvenir" : "Fill the Survey")}

        </p>
      </div>
    </WrapperCard>
  );
};

export default Card;
