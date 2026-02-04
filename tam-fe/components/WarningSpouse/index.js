import React from "react";
import { Overlay, AlertBox, Divider } from "./element"; 
import { useRouter } from "next/router";
import { useTranslation } from "next-i18next";

const WarningSpouse = ({ spouseEmail, spousePhone }) => {
  const router = useRouter();
  const { t } = useTranslation("common");

  const handleContinue = () => {
    router.push("/mealplan");
  };

  return (
    <div>
      <Overlay />
      <AlertBox style={{ textAlign: 'center', borderRadius: '16px' }}>
        <div className="p-4">
          {/* Judul Utama */}
          <h2 className="mb-3" style={{ fontSize: '1.2rem' }}>
            {t("spouse.invsent")}
          </h2>

          {/* Deskripsi */}
          <p className="body-02 color-gray" style={{marginBottom : '10px'}}>
            {t("spouse.description")}
          </p>

          {/* Detail Email */}
          <div className="mb-4" style={{marginBottom : '10px'}}>
            <p className="body-02 color-gray mb-2">Email:</p>
            <p className="body-01 color-brandPrimaryBold bold">
              {spouseEmail ?? '-'}
            </p>
          </div>

          {/* Detail WhatsApp */}
          {/* <div className="mb-4" style={{marginBottom : '10px'}}>
            <p className="body-02 color-gray mb-2">WhatsApp:</p>
            <p className="body-01 color-brandPrimaryBold bold">
              {spousePhone ?? '-'}
            </p>
          </div> */}

          {/* Instruksi Lanjutan */}
          <p className="body-02 mt-4">
            {t("spouse.instruction")}
          </p>
        </div>

        <Divider />

        {/* Tombol Continue */}
        <div 
          className="body-01 py-3" 
          style={{ cursor: 'pointer', color: '#4b5563' }} 
          onClick={handleContinue}
        >
          {t("spouse.continue", "Continue")}
        </div>
      </AlertBox>
    </div>
  );
};

export default WarningSpouse;