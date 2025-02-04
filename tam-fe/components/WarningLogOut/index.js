import React, { useState } from "react";
import { Overlay, AlertBox } from "./element"; // Assuming the styles are in a separate file
import Gap from "../Gap";
import { useRouter } from "next/router";
import Cookies from "universal-cookie";
import { useTranslation } from "react-i18next";

const Warning = ({ message, handleCancel }) => {
  const router = useRouter();
  const { t } = useTranslation("common");

  const handleBackClick = () => {
    // Clear all localStorage data
    localStorage.clear();
    const cookies = new Cookies();
    const allCookies = cookies.getAll();
    Object.keys(allCookies).forEach((cookieName) => {
      cookies.remove(cookieName, { path: "/" }); // Remove cookies for the root path
    });

    router.push("/login"); // Navigate to the previous page
  };
  return (
    <div>
      <Overlay />
      <AlertBox>
        <p className="body-01 bold">{t("logout.title")}</p>
        <Gap height="1rem" />
        <p>{t("logout.subtitle")}</p>
        <Gap height="1rem" />
        <hr />
        <div className="section-button">
          <div className="body-01 no" onClick={handleCancel}>
            {t("logout.no")}
          </div>
          <div className="body-01 yes" onClick={handleBackClick}>
            {t("logout.yes")}
          </div>
        </div>
      </AlertBox>
    </div>
  );
};

export default Warning;
