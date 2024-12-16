import React, { useState } from "react";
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
} from "./element";
import Button from "../Button";

const ProgramDetail = () => {
  const [activeDrawer, setActiveDrawer] = useState(null);

  const toggleDrawer = (drawerId) => {
    setActiveDrawer((prevDrawer) =>
      prevDrawer === drawerId ? null : drawerId
    );
  };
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

      <StyledDrawer
        type="drawer2"
        anchor="bottom"
        open={activeDrawer === "drawer3"}
        onClose={() => toggleDrawer("drawer3")}
      >
        <div style={{ padding: "20px", margin: "0 auto", textAlign: "center" }}>
          <p className="body-01">Rundown</p>
          <Gap height="1rem" />
          <p className="heading-01">Dealer People Award</p>
          <Gap height="1rem" />
          <ScheduleWrapper>
            <div className="item-schedule">
              <p className="body-02 subtle">5:30</p>
              <p className="bold body-01">Welcoming & Foyer Activity</p>
            </div>
            <div className="item-schedule">
              <p className="body-02 subtle">6:30</p>
              <p className="bold body-01">Opening ballrom</p>
            </div>
            <div className="item-schedule">
              <p className="body-02 subtle">7:30</p>
              <p className="bold body-01">Opening</p>
            </div>
            <div className="item-schedule">
              <p className="body-02 subtle">8:30</p>
              <p className="bold body-01">Opening speech</p>
            </div>
            <div className="item-schedule">
              <p className="body-02 subtle">9:30</p>
              <p className="bold body-01">Awarding</p>
            </div>
            <div className="item-schedule">
              <p className="body-02 subtle">10:30</p>
              <p className="bold body-01">Entertainment</p>
            </div>
            <div className="item-schedule">
              <p className="body-02 subtle">12:30</p>
              <p className="bold body-01">Lunch</p>
            </div>
          </ScheduleWrapper>
        </div>
      </StyledDrawer>

      <ContentWrapper>
        <HeaderWrapper>
          <HeaderBack toggleDrawer={() => toggleDrawer("drawer1")} />
          <div className="title-section">
            <div className="info-data">
              <img src={"/icons/circle-dot.svg"} alt="circle-dot" /> Up next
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
          <div className="rundown-wrapper">
            <p>Rundown</p>
            <img
              src="/icons/chevron-right.svg"
              alt="right"
              onClick={() => toggleDrawer("drawer3")}
            />
          </div>
        </div>
      </ContentWrapper>
      <ButtonWrapper>
        <Button disabled={false}>
          Check-in <img src={"/icons/scan-outline.svg"} alt="scan" />{" "}
        </Button>
      </ButtonWrapper>
    </div>
  );
};

export default ProgramDetail;
