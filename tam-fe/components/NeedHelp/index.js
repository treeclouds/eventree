import React from "react";
import { Gap } from "..";
import { StyledDrawer } from "./element";
import { useTranslation } from "next-i18next";

const NeedHelp = ({ anchor = "bottom", drawerName, activeDrawer, setActiveDrawer }) => {
  const { t } = useTranslation("common");
  const toggleDrawer = (drawerId) => {
    setActiveDrawer((prevDrawer) =>
      prevDrawer === drawerId ? null : drawerId
    );
  };
  
  return (
    <StyledDrawer
      anchor={anchor}
      open={activeDrawer === `${drawerName}`}
      onClose={() => toggleDrawer(`${drawerName}`)}
    >
      <div style={{ padding: "20px" }}>
        <p className="body-01" style={{ textAlign: "center" }}>
          {t("needhelp.needhelp")}
        </p>
        <Gap height="1rem" />
        <p className="heading-01" style={{ textAlign: "left" }}>
          {t("needhelp.info")}
        </p>
        <Gap height="1rem" />
        <div className="content-pic">
          <div className="flex-inline gap-1">
            <img src={"/icons/phone.svg"} alt="phone" />
            <p>{t("needhelp.pic-phone")}</p>
          </div>
          <img src={"/icons/chevron-right.svg"} alt="phone" />
        </div>
        <Gap height="1rem" />

        <div className="content-pic">
          <div className="flex-inline gap-1">
            <img src={"/icons/whatsapp.svg"} alt="phone" />
            <p>{t("needhelp.whatsapp-phone")}</p>
          </div>
          <img src={"/icons/chevron-right.svg"} alt="phone" />
        </div>
      </div>
    </StyledDrawer>
  );
};

export default NeedHelp;
