import React, { useState } from "react";
import { Overlay, AlertBox, Divider } from "./element"; // Assuming the styles are in a separate file
import { useRouter } from "next/router";
import { useTranslation } from "next-i18next";

const WarningSpouse = ({ attend, spouseEmail }) => {
  const router = useRouter();
  const { t } = useTranslation("common");

  const handleContinue = () => {
    router.push("/mealplan"); // Navigate to the previous page
  };

  return (
    <div>
      <Overlay />
      <AlertBox>
        <div className="p-3">
          {attend && (
            <>
              <p className="body-01 bold pt-2">{t("spouse.invsent")}</p>
              <p className="body-02 pt-3">{t("spouse.pleasecheck")}</p>
              <p className="body-01 color-brandPrimaryBold bold pt-3">
                {spouseEmail || "-"}
              </p>
              <p className="body-02 pt-3">{t("spouse.login")}</p>
            </>
          )}
          {!attend && <p className="body-01 bold pt-2">{t("spouse.")}</p>}
        </div>
        <Divider />
        <div className="body-01 py-3" onClick={handleContinue}>
          {t("spouse.continue")}
        </div>
      </AlertBox>
    </div>
  );
};

export default WarningSpouse;
