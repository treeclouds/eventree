import React from "react";
import { WrapperCard } from "./element";
import Gap from "../Gap";
import { useRouter } from "next/router";

const Card = ({ data, key }) => {
  const router = useRouter();
  const handleClick = () => {
    router.push(data?.link);
  };
  return (
    <WrapperCard
      backgroundimage={data?.background}
      key={key}
      onClick={handleClick}
    >
      {data?.info ? (
        <div className="item1">
          <div className="info-data">{data?.info}</div>
        </div>
      ) : null}
      <div className="item2">
        <p className="body-02">{data?.subTitle}</p>
        <p className="heading-01 semibold">{data?.title}</p>
      </div>
    </WrapperCard>
  );
};

export default Card;
