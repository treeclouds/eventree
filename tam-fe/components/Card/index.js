import React from "react";
import { WrapperCard } from "./element";
import Gap from "../Gap";
import { useRouter } from "next/router";
import { IMAGE_URL_BASE } from "@/services/api";

const Card = ({ allowAccess, data, key, maxWidth = "unset" }) => {
  const router = useRouter();
  const handleClick = () => {
    router.push(`/programdetail/${data.program_id}`);
  };
  const backgroundImg = `${IMAGE_URL_BASE}${data?.program_image}`;
  return (
    <WrapperCard
      bgImage={backgroundImg}
      isFinished={data?.status_text}
      key={key}
      onClick={allowAccess ? handleClick : null}
      maxWidth={maxWidth}
      className={allowAccess ? "" : "disabled"}
    >
      {allowAccess ? (
        data?.status_text?.toLowerCase() === "up next" && (
          <div className="item1">
            <div className="body-02 info-data">
              <img src="/icons/circle-dot.svg" alt="Status indicator" />
              {data?.status_text}
            </div>
          </div>
        )
      ) : (
        <div className="item1">
          <div className="body-02 info-data">Coming soon</div>
        </div>
      )}

      <div className="item2">
        <p className="body-02">{data?.date}</p>
        <p className="body-02">{data?.time} WITA</p>
        <p className="metadata-01 color-outlineBold">{data?.location}</p>
        <Gap height="1rem" />
        <p className="heading-01 semibold">{data?.program_name}</p>
      </div>
    </WrapperCard>
  );
};

export default Card;
