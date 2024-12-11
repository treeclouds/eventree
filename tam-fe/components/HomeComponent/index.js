import React from "react";
import { Wrapper, CardProfile, Profile } from "./element";
import Gap from "../Gap";
import { useTranslation } from "next-i18next";

const HomeComponent = () => {
  const { t } = useTranslation("common");

  return (
    <Wrapper>
      <Profile>
        <p className="title-main">Welcome,</p>
        <p className="title-main">Nikolas</p>
      </Profile>
      <Gap height="2rem" />
      <CardProfile>
        <div className="left-card">
          <div>
            <p className="profile-name">Nikolas Wijaya</p>
            <p className="sub-title">Depok Motor Megah</p>
          </div>
          <div>
            <p className="status">{t("home.checkin")}</p>
            <p className="sub-title">{t("home.scanprogram")}</p>
          </div>
        </div>
        <div className="right-card">
          <img src="/icons/logo-scan.svg" alt="phone" />
        </div>
      </CardProfile>
    </Wrapper>
  );
};

export default HomeComponent;
