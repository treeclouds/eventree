import React from "react";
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
} from "./element";
import Button from "../Button";

const ProgramDetail = () => {
  return (
    <div>
      <ContentWrapper>
        <HeaderWrapper>
          <HeaderBack />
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
            <div style={{ padding: "5%", marginTop: "1rem" }}>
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
            <img src="/icons/chevron-right.svg" alt="right" />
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
