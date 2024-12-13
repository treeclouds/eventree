import React, { useEffect, useState } from "react";
import {
  Wrapper,
  CardProfile,
  Profile,
  ContentWrapper,
  Section,
  FirstSection,
  SecondSection,
} from "./element";
import Gap from "../Gap";
import { useTranslation } from "next-i18next";
import Card from "../Card";
import Carousel from "../Carrousel";
const HomeComponent = () => {
  const { t } = useTranslation("common");
  const dummyProgram = [
    {
      date: "Tue, 6 Feb 2024",
      time: "08:30 - 11:30",
      location: "Pecatu Hall - Bali Nusa Dua Convention Centre 2",
      title: "Dealer People Award",
    },
    {
      date: "Wed, 7 Feb 2024",
      time: "10:00 - 12:00",
      location: "Garuda Room - Grand Bali Resort",
      title: "Annual Sales Conference",
    },
    {
      date: "Thu, 8 Feb 2024",
      time: "14:00 - 16:00",
      location: "Kintamani Room - Bali Hyatt",
      title: "Marketing Strategy Workshop",
    },
    {
      date: "Fri, 9 Feb 2024",
      time: "09:00 - 11:00",
      location: "Legian Hall - Beachside Convention Center",
      title: "Leadership Training Session",
    },
    {
      date: "Sat, 10 Feb 2024",
      time: "16:30 - 18:30",
      location: "Ubud Pavilion - Cultural Center",
      title: "Product Launch Event",
    },
  ];

  return (
    <Wrapper>
      <Section>
        <Profile>
          <p className="title-main">Welcome,</p>
          <p className="title-main">Doe</p>
        </Profile>
        <Gap height="1.3rem" />
        <CardProfile>
          <div className="left-card">
            <div>
              <p className="body-01 semibold">John Doe</p>
              <p className="sub-title dim">Depok Motor Megah</p>
            </div>
            <div>
              <p className="status">{t("home.checkin")}</p>
              <p className="sub-title subtle">{t("home.scanprogram")}</p>
            </div>
          </div>
          <div className="right-card">
            <img src="/icons/logo-scan.svg" alt="phone" />
          </div>
        </CardProfile>
      </Section>

      {/* Section 1 */}
      <Section>
        <Gap height="1.3rem" />
        <ContentWrapper>
          <p className="body-02 title">Program</p>
          <p className="body-02">Be part of the convention</p>
        </ContentWrapper>
        <Gap height="1rem" />
        <Carousel>
          {dummyProgram.map((val, index) => {
            return <Card data={val} key={"program_" + index} />;
          })}
        </Carousel>
      </Section>

      {/* Section 2 */}
      <Section>
        <Gap height="1.3rem" />
        <ContentWrapper>
          <p className="body-02 title">Accommodation</p>
          <p className="body-02">All the details, right here</p>
        </ContentWrapper>
        <Gap height="1rem" />
        <Carousel>
          <Card />
          <Card />
          <Card />
        </Carousel>
      </Section>

      {/* Section 3 */}
      <Section>
        <Gap height="1.3rem" />
        <ContentWrapper>
          <p className="body-02 title">Souvenir</p>
          <p className="body-02">Exclusive yours</p>
        </ContentWrapper>
        <Gap height="1rem" />
        <Carousel>
          <Card />
          <Card />
          <Card />
        </Carousel>
      </Section>

      {/* Section 4 */}
      <Section>
        <Gap height="1.3rem" />
        <ContentWrapper>
          <p className="body-02 title">Others</p>
          <p className="body-02">For your information</p>
        </ContentWrapper>
        <Gap height="1rem" />
        <Carousel>
          <Card />
          <Card />
          <Card />
        </Carousel>
      </Section>

      <Gap height="100rem" />
    </Wrapper>
  );
};

export default HomeComponent;
