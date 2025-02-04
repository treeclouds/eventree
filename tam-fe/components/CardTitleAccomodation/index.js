import React from "react";
import { WrapperCard } from "./element";
import Gap from "../Gap";
import { useRouter } from "next/router";
import { useTranslation } from "react-i18next";

const Card = ({ data, allowAccess, key, width = "unset" }) => {
  const router = useRouter();
  const handleClick = () => {
    router.push(data?.link);
  };
  const { t } = useTranslation("common");

  return (
    <WrapperCard
      backgroundimage={data?.background}
      key={key}
      onClick={allowAccess ? handleClick : null}
      width={width}
      className={allowAccess ? "" : "disabled"}
    >
      {data?.info ? (
        <div className="item1">
          <div className="body-02 info-data">
            {allowAccess ? data?.info : "Coming soon"}
          </div>
        </div>
      ) : null}
      <div className="item2">
        <p className="body-02">
          {data?.type === "other" ? data?.subTitle : ""}
          {data?.link === "/souvenir" ? "Complete the survey" : ""}
        </p>
        <p className="heading-01 semibold pt-3">
          {allowAccess ? data?.title : t("home.comingsoon")}
        </p>
      </div>
    </WrapperCard>
  );
};

export default Card;
