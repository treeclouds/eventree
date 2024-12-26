import React, { useState } from "react";
import { ButtonOutlined, Gap, HeaderBack } from "..";
import {
  TabSection,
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
  InstructionsWrapper,
  MapWrapper,
} from "./element";
import Button from "../Button";
import QrScanner from "react-qr-scanner";
import TextField from "@mui/material/TextField";
import CameraswitchIcon from "@mui/icons-material/Cameraswitch";
const ProgramDetail = () => {
  const [activeDrawer, setActiveDrawer] = useState(null);
  const [qrData, setQrData] = useState("");
  const [facingMode, setFacingMode] = useState("environment"); // Default to rear camera

  const handleScan = (data) => {
    if (data) {
      setQrData(data.text); // QR Code data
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
    { id: 1, time: "10:00", day: "Tue" },
    { id: 2, time: "10:00", day: "Wed" },
    { id: 3, time: "10:00", day: "Fri" },
    { id: 4, time: "10:00", day: "Sat" },
  ];

  const [value, setValue] = useState("");

  const handleGetDirections = () => {
    window.location.href =
      "https://www.google.com/maps/dir/?api=1&destination=Kawasan+Sawangan,+Jl.+Raya+Nusa+Dua+Selatan+Jl.+Nusa+Dua,+Benoa,+Kec.+Kuta+Sel.,+Kabupaten+Badung,+Bali+80362";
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

      <ContentWrapper>
        <HeaderBack
          toggleDrawer={() => toggleDrawer("drawer1")}
          title="accommodation"
          type="dark"
        />

        <p className="heading-01">Mulia Resort Nusa Dua Bali</p>
        <Gap height="1rem" />
        <div className="img-section">
          <img src="/images/accomodation-bg.png" alt="location" />
        </div>
        <Gap height="1rem" />
        <LocationWrapper>
          <div className="left-location body-02">
            <p>Check-in</p>
            <p className="dim">Fri, 6 Feb 2025</p>
            <p className="dim">15:00</p>
          </div>

          <div className="right-location body-02">
            <p>Check-out</p>
            <p className="dim">Fri, 6 Feb 2025</p>
            <p className="dim">15:00</p>
          </div>
        </LocationWrapper>
        <Gap height="1rem" />

        <InstructionsWrapper>
          <p className="heading-01">Notes & Instructions</p>
          <ul>
            <li>
              <strong>Check-In Area:</strong> JUNIOR BALLROOM 1, 3rd Floor
            </li>
            <li>
              <strong>Hospitality Desk:</strong> Lobby Area
            </li>
            <li>
              <strong>Breakfast Time:</strong> 06:00
            </li>
            <li>
              <strong>Breakfast Location:</strong> The Stones Kitchen Restaurant
            </li>
          </ul>
        </InstructionsWrapper>
        <Gap height="1rem" />
        <MapWrapper>
          <div className="map-section">
            <iframe
              title="Google Map"
              src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3944.7604427378987!2d115.18891661525103!3d-8.803554693667097!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x2dd24102fa4a90d3%3A0xe60d9fc0da50b721!2sKawasan%20Sawangan%2C%20Jl.%20Raya%20Nusa%20Dua%20Selatan%20Jl.%20Nusa%20Dua%2C%20Benoa%2C%20Kec.%20Kuta%20Sel.%2C%20Kabupaten%20Badung%2C%20Bali%2080362!5e0!3m2!1sen!2sid!4v1700000000000!5m2!1sen!2sid"
              width="100%"
              height="100%"
              style={{ border: 0 }}
              allowFullScreen=""
              loading="lazy"
            ></iframe>
          </div>
          <div className="bottom-section">
            <h2 className="heading-01">Hotel Address</h2>
            <p className="body-02">
              Kawasan Sawangan, Jl. Raya Nusa Dua Selatan Jl. Nusa Dua, Benoa,
              Kec. Kuta Sel., Kabupaten Badung, Bali 80362
            </p>
            <ButtonOutlined onClick={handleGetDirections}>
              Get Directions
            </ButtonOutlined>
          </div>
        </MapWrapper>
        <Gap height="1rem" />
        <p className="heading-01">Shuttle Information</p>

        <TabSection>
          <div className="tab-buttons">
            {tabs.map((tab, index) => (
              <div
                key={index}
                className={`tab-div body-02 ${
                  activeTab === index ? "active" : ""
                }`}
                onClick={() => setActiveTab(index)}
              >
                <p>{tab.day}</p>
                <p>{tab.time}</p>
              </div>
            ))}
          </div>
        </TabSection>

        <Gap height="1rem" />
        <p className="body-01">20 Shuttle Available</p>
        <Gap height="1rem" />

        <ScheduleWrapper>
          <div className="item-schedule">08:00</div>
          <div className="item-schedule">08:15</div>
          <div className="item-schedule">08:45</div>
          <div className="item-schedule">09:30</div>
          <div className="item-schedule">10:00</div>
          <div className="item-schedule">10:30</div>
          <div className="item-schedule">11:15</div>
          <div className="item-schedule">12:00</div>
          <div className="item-schedule">12:45</div>
          <div className="item-schedule">13:30</div>
          <div className="item-schedule">14:15</div>
          <div className="item-schedule">15:00</div>
          <div className="item-schedule">15:45</div>
          <div className="item-schedule">16:30</div>
          <div className="item-schedule">17:15</div>
        </ScheduleWrapper>
      </ContentWrapper>
    </div>
  );
};

export default ProgramDetail;
