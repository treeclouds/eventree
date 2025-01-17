import React from "react";
import { Gap } from "..";
import { StyledDrawer } from "./element";
import i18n from "i18next";
import { useRouter } from "next/router";

const NeedHelp = ({
  anchor = "bottom",
  drawerName,
  activeDrawer,
  setActiveDrawer,
}) => {
  const { t } = i18n;
  const router = useRouter();
  const toggleDrawer = (drawerId) => {
    setActiveDrawer((prevDrawer) =>
      prevDrawer === drawerId ? null : drawerId
    );
  };

  const handleWhatapp = () => {
    const phoneNumber = "+6281906601922"; // Replace with the target phone number
    const message = encodeURIComponent("Hello! I would like to chat with you.");
    const whatsappUrl = `https://wa.me/${phoneNumber}?text=${message}`;

    router.push(whatsappUrl);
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
        <a href={`tel:+6281906601922`}>
          <div className="content-pic">
            <div className="flex-inline gap-1">
              <img src={"/icons/phone.svg"} alt="phone" />
              <p>{t("needhelp.pic-phone")}</p>
            </div>
            <img src={"/icons/chevron-right.svg"} alt="phone" />
          </div>
        </a>
        <Gap height="1rem" />

        <div className="content-pic" onClick={handleWhatapp}>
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
