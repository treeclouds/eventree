import React from "react";
import { WrapperCard } from "./element";
import Gap from "../Gap";
import { useRouter } from "next/router";

const Card = ({ data, key }) => {
  const router = useRouter();
  const handleClick = () => {
    router.push(data?.link);
  };
  console.log("wawa",data);
  return (
    <WrapperCard
      backgroundimage={data?.link == "/souvenir" ? "/images/souvenir.png" : (data?.link == "/gallery" ? "/images/news-gallery.png" : data?.background)}
      key={key}
      onClick={handleClick}
    >
      {data?.info ? (
        <div className="item1">
          <div className="body-02 info-data">{data?.info}</div>
        </div>
      ) : null}
      <div className="item2">
        <p className="body-02">
          {data?.subTitle ? data?.subTitle : "Complete the survey"}
        </p>
        <p className="heading-01 semibold pt-3">
          {data?.title ? data?.title : "Claim your souvenir"}
        </p>
      </div>
    </WrapperCard>
  );
};

export default Card;
