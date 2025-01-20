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

const QRScanner = ({ accessPass, openQR, onClose }) => {
  const tabs = [
    { id: 1, label: "Scan QR Code" },
    { id: 2, label: "Input Code" },
  ];
  const [errorMessage, setErrorMessage] = useState("");
  const [activeTab, setActiveTab] = useState(0);
  const [qrMessage, setQrMessage] = useState("");
  const [value, setValue] = useState("");
  const [successCheckin, setSuccessCheckin] = useState(false);
  const [error, setError] = useState(null);
  const { t } = i18n;
  const [facingMode, setFacingMode] = useState("environment"); // Default to rear camera
  const handleError = (err) => {
    console.error("Error scanning QR code: ", err);
  };
  const toggleCamera = () => {
    // Switch between 'user' (front) and 'environment' (rear)
    setFacingMode(facingMode === "environment" ? "user" : "environment");
  };
  // Debounced handleScan to reduce multiple triggers
  const handleScan = useCallback(
    debounce(async (data) => {
      if (!data?.text) {
        setQrMessage("No QR Code data detected. Please try again.");
        setSuccessCheckin(false);
        return; // Ignore empty or invalid scans
      }

      try {
        // Clear previous messages before starting a new scan
        setQrMessage("");
        setSuccessCheckin(false);

        // Fetch data using the scanned QR code
        const response = await getScanQRCodeWinVersion(data.text);

        if (!response) {
          setQrMessage("Invalid QR Code data.");
          setSuccessCheckin(false);
          return;
        }

        // Handle successful scan
        setQrMessage("Check-in successful!");
        setSuccessCheckin(true);

        // Optionally reload
        setTimeout(() => window.location.reload(), 1000);
      } catch (error) {
        console.error("Error during QR code scan:", error);

        // Handle error state
        setQrMessage("Failed to scan QR Code. Please try again.");
        setSuccessCheckin(false);
      }
    }, 1000), // 1-second debounce delay
    []
  );
  

  const handleInputCodeManually = async () => {
    if (!value) {
      setError(true);
      setErrorMessage("Please input a valid code text");
      return;
    }

    const uppercaseValue = value.toUpperCase();

    if (accessPass !== uppercaseValue) {
      setError(true);
      setSuccessCheckin(false);
      setErrorMessage("QR Code is not valid");
      return;
    }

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
    window.location.reload();
  };

  return (
    <>
      {successCheckin && (
        <SuccessCheckinWrapper>
          <img src="/icons/user-check.svg" alt="icon" />
          <p className="body-02">
            Check-in to <strong>{result?.title}</strong>{" "}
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
          {qrMessage ? (
            <>
              <p className="body-02 color-alert text-start semi-bold">
                {qrMessage}
              </p>
              <Gap height=".5rem" />
            </>
          ) : (
            ""
          )}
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
            </div>
          ) : (
            <div style={{ padding: "1rem" }}>
              {accessPass}
              <TextField
                fullWidth
                label="Program's Code"
                variant="standard" // Standard variant
                value={value}
                onChange={(e) => setValue(e.target.value)}
                error={error} // Controls the red outline
                helperText={
                  error ? errorMessage : "This is 6-digits numberical code"
                } // Displays helper or error text
                focused
              />
              <Gap height="2rem" />
              <Button onClick={handleInputCodeManually}>Confirm</Button>
            </div>
          )}
        </div>
      </StyledDrawerTab>
    </>
  );
};

export default QRScanner;
