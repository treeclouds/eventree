import React, { useEffect, useRef, useState } from "react";
import { useRouter } from "next/router";
import { ButtonOutlined, Gap, HeaderBack } from "..";
import CloseIcon from "@mui/icons-material/Close";
import {
  HeaderWrapper,
  ContentWrapper,
  ButtonWrapper,
  LocationWrapper,
  WarningWrapper,
  SeatingLayoutWrapper,
  DressCodeWrapper,
  RulesWrapper,
  StyledDrawer,
  ScheduleWrapper,
  StyledDrawerTab,
  SuccessCheckinWrapper,
} from "./element";
import { useTranslation } from "next-i18next";
import Button from "../Button";
import NeedHelp from "../NeedHelp";
import QrScanner from "react-qr-scanner";
import Cookies from "universal-cookie";
import TextField from "@mui/material/TextField";
import CameraswitchIcon from "@mui/icons-material/Cameraswitch";
import { getScanQRCode, IMAGE_URL_BASE } from "@/services/api";
import moment from "moment";
import DOMPurify from "dompurify";
import Accordion from "./accordion";
import Dialog from '@mui/material/Dialog';
import DialogContent from '@mui/material/DialogContent';

const ProgramDetail = (data) => {
  const {
    data: result = null,
    dress_code: dressCode = null,
    rules = null,
    rundown = null,
  } = data?.data || {};
  const { t } = useTranslation("common");

  const [activeDrawer, setActiveDrawer] = useState(null);
  const [facingMode, setFacingMode] = useState("environment"); // Default to rear camera

  const cookies = new Cookies();
  const [value, setValue] = useState("");
  const [successCheckin, setSuccessCheckin] = useState(false);
  const [error, setError] = useState(null);
  const [QRLoading, setQRLoading] = useState(false);
  const [selectedValue, setSelectedValue] = useState(
    cookies.get("NEXT_LOCALE") || locale || "id"
  );

  const [errorMessage, setErrorMessage] = useState("");

  const [qrMessage, setQrMessage] = useState("");
  const [checkinClosed, setCheckinClosed] = useState(false);
  const scanInFlight = useRef(false);
  const router = useRouter();
  const programId = router.query.slug;

  const handleScan = async (data) => {
    if (!data?.text) {
      console.error("Invalid QR Code data.");
      return;
    }

    // The scanner fires on every frame: send one request at a time.
    if (scanInFlight.current) return;
    scanInFlight.current = true;
    setQRLoading(true);
    let response;
    try {
      // The server checks the code belongs to this program.
      response = await getScanQRCode(data.text, programId);
    } finally {
      scanInFlight.current = false;
    }

    if (!response) {
      console.error("Failed to scan QR Code or no data found.");
      setQrMessage("Invalid QR Code data.");
      setSuccessCheckin(false);
      setQRLoading(false);
      return;
    }

    // Check if program is closed
    if (response?.status === false && response?.message?.toLowerCase().includes("closed")) {
      setCheckinClosed(true);
      setQRLoading(false);
      setActiveDrawer(null);
      return;
    }

    // Check if response has error
    if (response?.status === false) {
      setQrMessage(response?.message || "Invalid QR Code data.");
      setSuccessCheckin(false);
      setQRLoading(false);
      return;
    }

    // Success check-in
    setActiveDrawer(null);
    setSuccessCheckin(true);
    setQRLoading(false);
    setError(false);
    setErrorMessage("");
    setQrMessage("");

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
      response = await getScanQRCode(uppercaseValue, programId);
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
      setActiveDrawer(null);
      return;
    }

    // Check if response has error
    if (response?.status === false) {
      setError(true);
      setSuccessCheckin(false);
      setErrorMessage(response?.message || "Failed to scan QR Code");
      return;
    }

    // Success check-in
    setActiveDrawer(null);
    setSuccessCheckin(true);
    setError(false);
    setErrorMessage("");
  };

  const handleError = (err) => {
    console.error("Error scanning QR code: ", err);
  };

  const toggleCamera = () => {
    // Switch between 'user' (front) and 'environment' (rear)
    setFacingMode(facingMode === "environment" ? "user" : "environment");
  };
  const toggleDrawer = (drawerId) => {
    setActiveDrawer((prevDrawer) =>
      prevDrawer === drawerId ? null : drawerId
    );
  };
  const tabs = [
    { id: 1, label: "Scan QR Code" },
    { id: 2, label: t("programdetail.input-code") },
  ];

  const handleClear = () => {
    setValue("");
  };

  const formatTime = (time) => {
    return time?.split(":")?.slice(0, 2)?.join(":");
  };

  const [activeTab, setActiveTab] = useState(0);

  return (
    <div>
      <NeedHelp
        anchor="bottom"
        drawerName="drawer1"
        activeDrawer={activeDrawer}
        setActiveDrawer={setActiveDrawer}
      />
      <StyledDrawer
        type="drawer2"
        anchor="bottom"
        open={activeDrawer === "drawer2"}
        onClose={() => toggleDrawer("drawer2")}
      >
        <div style={{ padding: "20px", margin: "0 auto", textAlign: "center" }}>
          <p className="body-01">{t("programdetail.seat-layout")}</p>
          <Gap height="1rem" />
          <img src={`${IMAGE_URL_BASE}${result?.setting_layout}`} alt="bg" />
        </div>
      </StyledDrawer>

      <StyledDrawerTab
        anchor="bottom"
        open={activeDrawer === "drawer4"}
        onClose={() => toggleDrawer("drawer4")}
      >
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

              {/* Scanned Data */}
              {/* {qrData && (
                <div
                  style={{
                    position: "absolute",
                    bottom: "20px",
                    width: "100%",
                    textAlign: "center",
                    color: "white",
                    backgroundColor: "rgba(0, 0, 0, 0.6)",
                    padding: "10px",
                  }}
                >
                  <strong>Scanned Data:</strong> {qrData}
                </div>
              )} */}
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

      <ContentWrapper title={result?.title}>
        <HeaderWrapper
          isFinished={result?.status_text}
          backgroundimage={`${IMAGE_URL_BASE}${result?.header_image}`}
        >
          <HeaderBack
            goto="home"
            toggleDrawer={() => toggleDrawer("drawer1")}
          />
          <div className="title-section">
            <p className="heading-01">{result?.title}</p>
          </div>
        </HeaderWrapper>

        <div className="content-section safari-only">
          <LocationWrapper>
            <div className="top-location">
              <div>
                <img src={"/icons/location.svg"} alt="place" />
              </div>
              <div>
                <p className="body-02 color-textSubtle">{result?.location?.replace(/^[\s\-•]+/, "")}</p>
              </div>
            </div>
            <hr className="hr-naturalSoftest" />
            <div className="bottom-location">
              <div>
                <img src={"/icons/calendar.svg"} alt="calendar" />
              </div>
              <div>
                <p className="body-02 color-textSubtle">
                  {moment(result?.date).format("ddd, D MMM YYYY")}
                </p>
                <p className="body-02 color-textSubtle">
                  {formatTime(result?.start_time)} -{" "}
                  {formatTime(result?.end_time)}
                </p>
              </div>
            </div>
          </LocationWrapper>
          <Gap height="1rem" />
          {result?.title === "Star Award Dinner" ? null : (
            <WarningWrapper>
              {!result?.checkin_date ? (
                <div className="warning-info">
                  <img src="/icons/info-blue.svg" alt="icon" />
                  <div>
                    <p className="body-02 color-brandPrimaryBold text-start">
                      {result?.title === "Service Manager Dinner"
                        ? "Check-in by scanning the QR code or Input the program code"
                        : t("programdetail.checkin-guide")}
                    </p>
                    {result?.title !== "Service Manager Dinner" && (
                      <>
                        <br />
                        <p className="body-02 color-brandPrimaryBold text-start bold">
                          {t("programdetail.checkin-guide2")}
                        </p>
                      </>
                    )}
                  </div>
                </div>
              ) : !result?.venue_gate && !result?.venue_seat ? (
                <p className="heading-01 title">Checked-In</p>
              ) : (
                <div className={`checkin-result-container${!result?.venue_gate ? " centered" : ""}`}>
                  <p className="gate-text">
                    {result?.venue_gate}
                  </p>
                  <p className="seat-text">
                    Kursi: {result?.venue_seat || "-"}
                  </p>
                </div>
              )}
            </WarningWrapper>
          )}

          <Gap height="1rem" />
          {result?.title !== "Star Award Dinner" && (
            <SeatingLayoutWrapper>
              <img
                src={`${IMAGE_URL_BASE}${result?.setting_layout}`}
                alt="seating"
              />
              <p className="heading-01 px-3 pt-3" style={{ fontWeight: "300" }}>
                {t("programdetail.seat-layout")}
              </p>
              <div
                className="px-3 pb-3"
                style={{ marginTop: "1rem" }}
                onClick={() => toggleDrawer("drawer2")}
              >
                <ButtonOutlined>{t("programdetail.see-detail")}</ButtonOutlined>
              </div>
            </SeatingLayoutWrapper>
          )}
          <Gap height="1rem" />
          <DressCodeWrapper>
            <img
              src={`${IMAGE_URL_BASE}${dressCode?.dress_code_image}`}
              alt="seating"
            />
            <div className="dress-code-section">
              <p className="heading-01" style={{ fontWeight: "300"}}>
                {t("programdetail.dress-code")}
              </p>
              <div className="body-02 listing">
                <ul>
                  {dressCode?.dress_rules?.map((val, index) => {
                    return <li key={index} style={{ fontSize : '16px'}}>{val}</li>;
                  })}
                </ul>
              </div>
            </div>
          </DressCodeWrapper>
          <Gap height="1rem" />

          <RulesWrapper>
            <p className="heading-01 title">{t("programdetail.houserule")}</p>

            <ul className="rules-list">
              {rules?.map((val, index) => (
                <li key={index}>{val}</li>
              ))}
            </ul>
          </RulesWrapper>

          <Gap height="1rem" />

          <RulesWrapper>
            <div className="section-rundown">
              <p className="heading-01" style={{ fontWeight: "300"}}>{t("programdetail.rundown")}</p>
              <Gap height="2rem" />
              <ScheduleWrapper>
                {rundown
                  ?.sort((a, b) => {
                    // Extract the time without the timezone (+00)
                    const timeA = a?.time?.slice(0, 8); // Get "HH:mm:ss" from "HH:mm:ss+00"
                    const timeB = b?.time?.slice(0, 8); // Get "HH:mm:ss" from "HH:mm:ss+00"

                    // Compare times as strings (they will be sorted lexicographically)
                    return timeA.localeCompare(timeB);
                  })
                  .map((val, index) => {
                    return (
                      <div key={index} className="item-schedule">
                        <p className="body-02 subtle" style={{ fontSize : "16px", marginRight: "16px"}}>
                          {val?.time?.slice(0, 5)}
                        </p>
                        <p className="semibold body-01 align-right" style={{ fontSize : "18px"}}>
                          {val?.activity}
                        </p>
                      </div>
                    );
                  })}
              </ScheduleWrapper>
            </div>
          </RulesWrapper>
        </div>
      </ContentWrapper>
    
      {/* Modal Check-in Success */}
      <Dialog
        open={successCheckin}
        onClose={() => {
          setSuccessCheckin(false);
          window.location.reload();
        }}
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
          {/* Judul dengan font tebal dan hitam pekat */}
          <h2 style={{ 
            marginBottom: '14px', 
            fontWeight: '700', 
            fontSize: '22px', 
            color: '#000',
            letterSpacing: '-0.5px'
          }}>
            {
              selectedValue === "id" 
                ? "Check-in Berhasil"
                : "Check-in Successful"
            }
          </h2>
          
          <div style={{ fontSize: '15px', lineHeight: '1.4' }}>
            <p style={{ marginBottom: '18px' }}>
            {
              selectedValue === "id" 
                ? "Survei akan muncul setelah program ini selesai."
                : "The survey will appear after this program ends."
            }
            </p>
            
            <p style={{margin: '0 auto' }}>
            {
              selectedValue === "id" 
                ? "Mohon isi survei segera setelah program berakhir agar proses pengambilan souvenir lebih lancar."
                : "Please complete it right after the program for a smoother souvenir pickup."
            }
            </p>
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
          onClick={() => {
            setSuccessCheckin(false);
            window.location.reload();
          }}
        >
          {
            selectedValue === "id"
              ? "Ok, mengerti"
              : "Ok, understand"
          }
        </div>
      </Dialog>
      {/* End Modal Check-in Success */}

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
                : "The check-in period for this program has ended and the session is in progress."
            }
            </p>

            <p style={{ marginTop: '12px', marginBottom: '12px' }}>
            {
              selectedValue === "id"
                ? "Jika Anda memiliki pertanyaan, silakan hubungi panitia atau kontak berikut:"
                : "If you have any questions, please contact the committee or the following:"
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

      {result?.title === "Star Award Dinner" ? null : (
        <ButtonWrapper>
          <Button
            disabled={
              result?.checkin_date || result?.status_text === "Finished"
            }
            onClick={() => toggleDrawer("drawer4")}
          >
            Check-in <img src={"/icons/scan-outline.svg"} alt="scan" />{" "}
          </Button>
        </ButtonWrapper>
      )}
    </div>
  );
};

export default ProgramDetail;
