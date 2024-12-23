import React, { useEffect, useState } from "react";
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
import Button from "../Button";
import QrScanner from "react-qr-scanner";
import TextField from "@mui/material/TextField";
import CameraswitchIcon from "@mui/icons-material/Cameraswitch";
import {
  fetchMyProgramDetail,
  getScanQRCode,
  IMAGE_URL_BASE,
} from "@/services/api";
import Cookies from "universal-cookie";
import moment from "moment";

const ProgramDetail = (id) => {
  const [activeDrawer, setActiveDrawer] = useState(null);
  const [facingMode, setFacingMode] = useState("environment"); // Default to rear camera
  const [result, setResult] = useState(null);
  const [error, setError] = useState(null);
  const [value, setValue] = useState("");
  const [successCheckin, setSuccessCheckin] = useState(false);
  const cookie = new Cookies();
  const languageCurrent = cookie.get("NEXT_LOCALE") || "en";
  const [errorMsg, setErrorMsg] = useState(false);
  const [errorMessage, setErrorMessage] = useState("");
  useEffect(() => {
    if (!id?.id) return; // Ensure id is fully defined before making the call

    const getDetailProgram = async () => {
      try {
        const result = await fetchMyProgramDetail(id?.id);
        console.log(result);
        if (result) {
          setResult(result?.data);
          setError(null);
        } else {
          setError("Unable to fetch profile data");
        }
      } catch (error) {
        setError(error.message);
        console.error("Error loading profile:", error);
      }
    };

    getDetailProgram();
  }, [id]);

  const handleScan = async (data) => {
    if (!data?.text) {
      console.error("Invalid QR Code data.");
      return;
    }

    if (result?.access_pass !== data.text) {
      console.error("QR Code is not valid.");
      setSuccessCheckin(false);
      return;
    }

    const response = await getScanQRCode(data.text); // Fetch data using the scanned QR code

    if (!response) {
      console.error("Failed to scan QR Code or no data found.");
      setSuccessCheckin(false);
      return;
    }

    console.log("QR Code scanned successfully:", response);
    toggleDrawer("drawer4");
    setSuccessCheckin(true);
  };

  const handleInputCodeManually = async () => {
    if (!value) {
      setError(true);
      setErrorMessage("Please input a valid code text");
      return;
    }

    const uppercaseValue = value.toUpperCase();

    if (result?.access_pass !== uppercaseValue) {
      setError(true);
      setSuccessCheckin(false);
      setErrorMessage("QR Code is not valid");
      return;
    }

    const response = await getScanQRCode(uppercaseValue); // Call your async function

    if (!response) {
      setError(true);
      setSuccessCheckin(false);
      setErrorMessage("Failed to scan QR Code or no data found.");
      return;
    }

    console.log("QR Code scanned successfully:", response);
    toggleDrawer("drawer4");
    setSuccessCheckin(true);
    setError(false);
    setErrorMessage(""); // Clear any error message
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
    { id: 2, label: "Input Code" },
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
      <StyledDrawer
        anchor="bottom"
        open={activeDrawer === "drawer1"}
        onClose={() => toggleDrawer("drawer1")}
      >
        <div style={{ padding: "20px" }}>
          <p className="body-01" style={{ textAlign: "center" }}>
            Need Help?
          </p>
          <Gap height="1rem" />
          <p className="heading-01" style={{ textAlign: "left" }}>
            You can call or chat us
          </p>
          <Gap height="1rem" />
          <div className="content-pic">
            <div className="flex-inline gap-1">
              <img src={"/icons/phone.svg"} alt="phone" />
              <p>Call PIC</p>
            </div>
            <img src={"/icons/chevron-right.svg"} alt="phone" />
          </div>
          <Gap height="1rem" />

          <div className="content-pic">
            <div className="flex-inline gap-1">
              <img src={"/icons/whatsapp.svg"} alt="phone" />
              <p>WhatsApp PIC</p>
            </div>
            <img src={"/icons/chevron-right.svg"} alt="phone" />
          </div>
        </div>
      </StyledDrawer>

      <StyledDrawer
        type="drawer2"
        anchor="bottom"
        open={activeDrawer === "drawer2"}
        onClose={() => toggleDrawer("drawer2")}
      >
        <div style={{ padding: "20px", margin: "0 auto", textAlign: "center" }}>
          <p className="body-01">Seating Layout</p>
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
            padding: "20px",
            margin: "0 auto",
            textAlign: "center",
            width: "100%",
          }}
        >
          <p className="body-01">Check-in</p>
          <Gap height="2rem" />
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
          <Gap height="2rem" />
          {activeTab === 0 ? (
            <div className="fullscreen-scanner">
              {/* Scanner Preview */}
              <QrScanner
                delay={300}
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
            </div>
          ) : (
            <div>
              <Gap height="1rem" />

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

      <ContentWrapper>
        <HeaderWrapper>
          <HeaderBack toggleDrawer={() => toggleDrawer("drawer1")} />
          <div className="title-section">
            <div className="info-data">
              <img src={"/icons/circle-dot.svg"} alt="circle-dot" /> Up next
            </div>
            <p className="heading-01">
              {languageCurrent === "en" ? result?.title_en : result?.title_id}
            </p>
          </div>
        </HeaderWrapper>

        <div className="content-section">
          <LocationWrapper>
            <div className="top-location">
              <div>
                <img src={"/icons/location.svg"} alt="place" />
              </div>
              <div>
                <p>{result?.venue}</p>
              </div>
            </div>
            <hr />
            <div className="bottom-location">
              <div>
                <img src={"/icons/calendar.svg"} alt="calendar" />
              </div>
              <div>
                <p>{moment(result?.date).format("ddd, D MMM YYYY")}</p>
                <p>
                  {formatTime(result?.start_time)} -
                  {formatTime(result?.end_time)}
                </p>
              </div>
            </div>
          </LocationWrapper>
          <Gap height="1rem" />
          <WarningWrapper>
            <p className="body-01 sub-title">{result?.venue_gate || "-"} </p>
            <p className="heading-01 title">
              Seat: {result?.venue_seat || "-"}
            </p>
          </WarningWrapper>
          <Gap height="1rem" />
          <SeatingLayoutWrapper>
            <img
              src={`${IMAGE_URL_BASE}${result?.setting_layout}`}
              alt="seating"
            />
            <div
              style={{ padding: "5%", marginTop: "1rem" }}
              onClick={() => toggleDrawer("drawer2")}
            >
              <ButtonOutlined>See Detail</ButtonOutlined>
            </div>
          </SeatingLayoutWrapper>
          <Gap height="1rem" />
          <DressCodeWrapper>
            <img src={"/images/design.png"} alt="seating" />
            <div className="dress-code-section">
              <p className="heading-01">Dress code</p>
              <div className="body-02 listing">
                <ul>
                  <li>Navy/Dark Blazer</li>
                  <li>Shirt (No Tie)</li>
                  <li>Formal Pants</li>
                  <li>Formal Shoes</li>
                </ul>
              </div>
            </div>
          </DressCodeWrapper>
          <Gap height="1rem" />

          <RulesWrapper>
            <p className="heading-01">Rules & Procedures</p>
            <div className="body-02 listing">
              <ul>
                <li>
                  Participant must arrive at the location no later than 15
                  minutes before the event starts.
                </li>
                <li>Participant MUST wear the specified dress code.</li>
                <li>Participant MUST sit in the assigned seat number.</li>
                <li>
                  All participants MUST follow the series of events from start
                  to finish
                </li>
                <li>
                  Participants MUST adhere to health protocol during the event
                </li>
              </ul>
            </div>
          </RulesWrapper>
          <Gap height="1rem" />

          <RulesWrapper>
            <p className="heading-01">Rundown</p>
            <Gap height="1rem" />
            <ScheduleWrapper>
              <div className="item-schedule">
                <p className="body-02 subtle">5:30</p>
                <p className="bold body-01 align-right">
                  Welcoming & Foyer Activity
                </p>
              </div>
              <div className="item-schedule">
                <p className="body-02 subtle">6:30</p>
                <p className="bold body-01 align-right">Opening ballrom</p>
              </div>
              <div className="item-schedule">
                <p className="body-02 subtle">7:30</p>
                <p className="bold body-01 align-right">Opening</p>
              </div>
              <div className="item-schedule">
                <p className="body-02 subtle">8:30</p>
                <p className="bold body-01 align-right">Opening speech</p>
              </div>
              <div className="item-schedule">
                <p className="body-02 subtle">9:30</p>
                <p className="bold body-01 align-right">Awarding</p>
              </div>
              <div className="item-schedule">
                <p className="body-02 subtle">10:30</p>
                <p className="bold body-01 align-right">Entertainment</p>
              </div>
              <div className="item-schedule">
                <p className="body-02 subtle">12:30</p>
                <p className="bold body-01 align-right">Lunch</p>
              </div>
            </ScheduleWrapper>
          </RulesWrapper>
        </div>
      </ContentWrapper>

      {successCheckin && (
        <SuccessCheckinWrapper>
          <img src="/icons/user-check.svg" alt="icon" />
          <p className="body-02">
            Check-in to <strong>Dealer People Award</strong> Successful!
          </p>
          <CloseIcon
            fontSize="medium"
            onClick={() => setSuccessCheckin(false)}
          />
        </SuccessCheckinWrapper>
      )}
      <ButtonWrapper>
        <Button
          disabled={result?.checkin_date ? true : false}
          onClick={() => toggleDrawer("drawer4")}
        >
          Check-in <img src={"/icons/scan-outline.svg"} alt="scan" />{" "}
        </Button>
      </ButtonWrapper>
    </div>
  );
};

export default ProgramDetail;
