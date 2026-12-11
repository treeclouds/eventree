import React, { useState, useCallback, useRef } from "react";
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
import Dialog from '@mui/material/Dialog';
import DialogContent from '@mui/material/DialogContent';
import Cookies from "universal-cookie";



const QRScanner = ({ redirectID, titleProgram, openQR, onClose }) => {
      const { t } = useTranslation("common");
  const cookie = new Cookies();
  const currentLanguage = cookie.get("NEXT_LOCALE");

  console.log("currentLanguage ", currentLanguage)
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
  const [checkinClosed, setCheckinClosed] = useState(false);
  const scanInFlight = useRef(false);
  const [selectedValue, setSelectedValue] = useState(
    currentLanguage || "id"
  );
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

    // The scanner fires on every frame: send one request at a time.
    if (scanInFlight.current) return;
    scanInFlight.current = true;
    let response;
    try {
      // The server checks the code belongs to this program.
      response = await getScanQRCodeWinVersion(data.text, redirectID);
    } finally {
      scanInFlight.current = false;
    }

    if (!response) {
      console.error("Failed to scan QR Code or no data found.");
      setQrMessage("Access Code Wrong");
      setSuccessCheckin(false);
      return;
    }

    // Check if program is closed
    if (response?.status === false && response?.message?.toLowerCase().includes("closed")) {
      setCheckinClosed(true);
      setQRLoading(false);
      return;
    }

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

    if (scanInFlight.current) return;
    scanInFlight.current = true;
    let response;
    try {
      response = await getScanQRCodeWinVersion(uppercaseValue, redirectID);
    } finally {
      scanInFlight.current = false;
    }

    if (!response) {
      setError(true);
      setSuccessCheckin(false);
      setErrorMessage("Failed to scan QR Code or no data found.");
      return;
    }

    // Check if program is closed
    if (response?.status === false && response?.message?.toLowerCase().includes("closed")) {
      setCheckinClosed(true);
      return;
    }

    if (!response.status) {
      setError(true);
      setSuccessCheckin(false);
      setErrorMessage(response?.message || "Failed to scan QR Code");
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

      {/* Modal Check-in Closed */}
      <Dialog
        open={checkinClosed}
        onClose={() => setCheckinClosed(false)}
        PaperProps={{
          style: {
            borderRadius: '14px',
            padding: '0px',
            textAlign: 'center',
            maxWidth: '340px',
            width: '90%',
            margin: 'auto',
            overflow: 'hidden'
          },
        }}
      >
        <DialogContent style={{ padding: '36px 20px 24px 20px' }}>
          <h2 style={{
            marginBottom: '14px',
            fontWeight: '700',
            fontSize: '22px',
            color: '#000',
            letterSpacing: '-0.5px'
          }}>
            {
              selectedValue === "id"
                ? "Check-in Ditutup"
                : "Check-in Closed"
            }
          </h2>

          <div style={{ fontSize: '15px', lineHeight: '1.4' }}>
            <p>
            {
              selectedValue === "id"
                ? "Periode check-in untuk program ini telah berakhir, dan sesi sedang berlangsung."
                : "The check-in period for this program has ended, and the session is currently in progress."
            }
            </p>

            <p style={{ marginTop: '12px', marginBottom: '12px' }}>
            {
              selectedValue === "id"
                ? "Jika Anda memiliki pertanyaan, silakan hubungi panitia terdekat atau kontak berikut:"
                : "If you have any questions, please contact the nearest event staff or reach us at:"
            }
            </p>

            <a
              href="tel:081906601922"
              style={{ marginTop: '8px', fontWeight: '600', color: '#000', textDecoration: 'none' }}
            >
              081906601922
            </a>
          </div>
        </DialogContent>

        <div style={{ width: '100%', height: '1px', backgroundColor: '#E5E5E5' }} />

        <div
          style={{
            padding: '18px',
            cursor: 'pointer',
            color: '#7F7F7F',
            fontSize: '18px',
            fontWeight: '400',
            backgroundColor: '#fff',
            display: 'block'
          }}
          onClick={() => setCheckinClosed(false)}
        >
          {
            selectedValue === "id"
              ? "Ok, mengerti"
              : "Ok, understand"
          }
        </div>
      </Dialog>
      {/* End Modal Check-in Closed */}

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
