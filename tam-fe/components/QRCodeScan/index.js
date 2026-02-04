import React, { useState, useCallback } from "react";
import QrScanner from "react-qr-scanner";
import Gap from "../Gap";
import CameraswitchIcon from "@mui/icons-material/Cameraswitch";
import { getScanQRCodeWinVersion } from "@/services/api";
import TextField from "@mui/material/TextField";
import Button from "../Button";
import { StyledDrawerTab, SuccessCheckinWrapper } from "./element";
import i18n from "i18next";
import { debounce } from "lodash";
import CloseIcon from "@mui/icons-material/Close";
import { useRouter } from "next/router";
import { useTranslation } from "next-i18next";



const QRScanner = ({ redirectID,accessPass, titleProgram, openQR, onClose }) => {
      const { t } = useTranslation("common");

  const tabs = [
    { id: 1, label: "Scan QR Code" },
    { id: 2, label: t("programdetail.input-code") },
  ];
    const router = useRouter();
    
  
  const [errorMessage, setErrorMessage] = useState("");
  const [activeTab, setActiveTab] = useState(0);
  const [qrMessage, setQrMessage] = useState("");
  const [value, setValue] = useState("");
  const [successCheckin, setSuccessCheckin] = useState(false);
  const [error, setError] = useState(null);
  const [facingMode, setFacingMode] = useState("environment"); // Default to rear camera
  const [QRLoading, setQRLoading] = useState(false);
  const handleError = (err) => {
    console.error("Error scanning QR code: ", err);
  };
  const toggleCamera = () => {
    // Switch between 'user' (front) and 'environment' (rear)
    setFacingMode(facingMode === "environment" ? "user" : "environment");
  };
  // Debounced handleScan to reduce multiple triggers
  const handleScan = async (data) => {
    if (!data?.text) {
      console.error("Invalid QR Code data.");
      return;
    }

    if (accessPass !== data.text) {
      setQrMessage(`QR Code is not valid: ${data?.text}`);
      setTimeout(() => {
        setQrMessage("");
      }, 2000);
      setSuccessCheckin(false);
      return;
    }

    const response = await getScanQRCodeWinVersion(data.text); // Fetch data using the scanned QR code

    if (!response.status) {
      console.error("Failed to scan QR Code or no data found.");
      setQrMessage(response?.message || "Access Code Wrong");
      setSuccessCheckin(false);
      return;
    }
    onClose();
    setSuccessCheckin(true);
    setQRLoading(true);
    setError(false);
    setErrorMessage(""); // Clear any error message
    setQrMessage(`Successfully Scanned: ${data.text}`);
    router.push(`/programdetail/${redirectID}`);
    // Delay before executing the next part
    setTimeout(() => {
      // Second delay before reload
      setTimeout(() => {
        window.location.reload();
      }, 2000); // 1 second delay before reload
    }, 2000); // 1 second delay before starting the reload process
  };

  const handleInputCodeManually = async () => {
    if (!value) {
      setError(true);
      setErrorMessage("Please input a valid code text");
      return;
    }

    const uppercaseValue = value.toUpperCase();

    // if (accessPass !== uppercaseValue) {
    //   setError(true);
    //   setSuccessCheckin(false);
    //   setErrorMessage("QR Code is not valid");
    //   return;
    // }

    const response = await getScanQRCodeWinVersion(uppercaseValue); // Call your async function

    if (!response) {
      setError(true);
      setSuccessCheckin(false);
      setErrorMessage("Failed to scan QR Code or no data found.");
      return;
    }

    setSuccessCheckin(true);
    setError(false);
    setErrorMessage(""); // Clear any error message
    router.push(`/programdetail/${redirectID}`);

  };

  return (
    <>
      {successCheckin && (
        <SuccessCheckinWrapper>
          <img src="/icons/user-check.svg" alt="icon" />
          <p className="body-02">
            Check-in to <strong> {titleProgram} </strong>{" "}
            {t("programdetail.success")} !
          </p>
          <CloseIcon
            fontSize="medium"
            onClick={() => setSuccessCheckin(false)}
          />
        </SuccessCheckinWrapper>
      )}
      <StyledDrawerTab anchor="bottom" open={openQR} onClose={onClose}>
        <div
          style={{
            margin: "0 auto",
            textAlign: "center",
            width: "100%",
            height: "100%",
          }}
        >
          <p className="body-01 pt-3">Check-in</p>
          <Gap height="1.5rem" />
          {qrMessage && (
            <p className="body-02 color-alert semi-bold">{qrMessage}</p>
          )}
          <div className="tab-buttons">
            {tabs.map((tab, index) => (
              <div
                key={index}
                className={`tab-div body-02 ${
                  activeTab === index ? "active" : ""
                }`}
                onClick={() => setActiveTab(index)}
              >
                {tab.label}
              </div>
            ))}
          </div>
          {activeTab === 0 ? (
            <div className="fullscreen-scanner">
              {/* Scanner Preview */}
              <QrScanner
                scanDelay={1000}
                constraints={{
                  audio: false,
                  video: { facingMode: facingMode },
                }}
                onError={handleError}
                onScan={handleScan}
                className="camera-preview"
              />

              {/* Overlay Controls */}
              <div className="overlay-buttons">
                <CameraswitchIcon onClick={toggleCamera} />
              </div>

              {QRLoading && (
                <img
                  src={"/icons/roll-loading.svg"}
                  alt="roll-loading"
                  style={{ position: "absolute" }}
                />
              )}
            </div>
          ) : (
          <div style={{ padding: "1rem" }}>
                    <TextField
                      fullWidth
                      label={t("programdetail.program-input")}
                      variant="standard"
                      value={value}
                      onChange={(e) => {
                        setValue(e.target.value.toUpperCase().slice(0, 3));
                      }}
                      error={error}
                      helperText={error ? errorMessage : t("programdetail.code-3-digit-description")}
                      focused
                      inputProps={{
                        maxLength: 3,
                      }}
                    />

                  <Gap height="2rem" />
                  <Button onClick={handleInputCodeManually}>{t("confirm")}</Button>
            </div>
          )}
        </div>
      </StyledDrawerTab>
    </>
  );
};

export default QRScanner;
