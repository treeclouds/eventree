import React, { useEffect, useState } from "react";
import { ButtonOutlined, Gap, HeaderBack } from "..";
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
} from "./element";
import Button from "../Button";
import QrScanner from "react-qr-scanner";
import TextField from "@mui/material/TextField";
import CameraswitchIcon from "@mui/icons-material/Cameraswitch";
import { fetchMyProgramDetail } from "@/services/api";
const ProgramDetail = (id) => {
  const [activeDrawer, setActiveDrawer] = useState(null);
  const [qrData, setQrData] = useState("");
  const [facingMode, setFacingMode] = useState("environment"); // Default to rear camera
  const [result, setResult] = useState(null);
  const [error, setError] = useState(null);

  useEffect(() => {
    if (!id?.id) return; // Ensure id is fully defined before making the call

    const getDetailProgram = async () => {
      try {
        const result = await fetchMyProgramDetail(id.id);
        console.log("getDetailProgram", result);
        if (result) {
          setResult(result);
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

  const handleScan = (data) => {
    if (data) {
      alert(data?.text || "not detected");
      setQrData(data.text);
    }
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

  const [value, setValue] = useState("");

  const handleClear = () => {
    setValue("");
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
          <img src={"/images/seating-layout.jpg"} alt="bg" />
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
              {qrData && (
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
              )}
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
                helperText="This is 6-digits numberical code"
                focused
              />
              <Gap height="2rem" />
              <Button>Confirm</Button>
            </div>
          )}
        </div>
      </StyledDrawerTab>

      <ContentWrapper>
        <HeaderWrapper>
          <HeaderBack toggleDrawer={() => toggleDrawer("drawer1")} />
          <div className="title-section">
            <div className="info-data">
              <img src={"/icons/circle-dot.svg"} alt="circle-dot" /> Up nextss
            </div>
            <p className="heading-01">Dealer People Award</p>
          </div>
        </HeaderWrapper>

        <div className="content-section">
          <LocationWrapper>
            <div className="top-location">
              <div>
                <img src={"/icons/location.svg"} alt="place" />
              </div>
              <div>
                <p>Pecatu Hall - Bali Nusa Dua Convention Centre 2</p>
              </div>
            </div>
            <hr />
            <div className="bottom-location">
              <div>
                <img src={"/icons/calendar.svg"} alt="calendar" />
              </div>
              <div>
                <p>Tue, 6 Feb 2024</p>
                <p>07:30 - 11:00</p>
              </div>
            </div>
          </LocationWrapper>
          <Gap height="1rem" />
          <WarningWrapper>
            <p className="body-01 sub-title">Gate A</p>
            <p className="heading-01 title">Seat: A13</p>
          </WarningWrapper>
          <Gap height="1rem" />
          <SeatingLayoutWrapper>
            <img src={"/images/seating-layout.jpg"} alt="seating" />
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
      <ButtonWrapper>
        <Button disabled={false} onClick={() => toggleDrawer("drawer4")}>
          Check-in <img src={"/icons/scan-outline.svg"} alt="scan" />{" "}
        </Button>
      </ButtonWrapper>
    </div>
  );
};

export default ProgramDetail;
