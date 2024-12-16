import React from "react";
import { WrapperCard } from "./element";
import Gap from "../Gap";
import { useRouter } from "next/router";

const Card = ({ data, key }) => {
  const router = useRouter();
  const handleClick = () => {
    router.push("/programdetail/123");
  };
  return (
    <WrapperCard key={key} onClick={handleClick}>
      <div className="item1">
        <div className="info-data">
          <img src={"/icons/circle-dot.svg"} alt="circle-dot" /> Up next
        </div>
      </div>
      <div className="item2">
        <p className="body-02">{data?.date}</p>
        <p className="body-02">{data?.time}</p>
        <p className="metadata dim">{data?.location}</p>
        <Gap height="1rem" />
        <p className="heading-01 semibold">{data?.title}</p>
      </div>
    </WrapperCard>
  );
};

export default Card;
