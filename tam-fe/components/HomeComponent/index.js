import React, { useEffect, useState, useRef } from "react";
import {
  Wrapper,
  CardProfile,
  Profile,
  ContentWrapper,
  Section,
  ShowMoreButton,
} from "./element";
import Gap from "../Gap";
import { useTranslation } from "next-i18next";
import Card from "../Card";
import Carousel from "../Carrousel";
import { CardTitleDate } from "..";
import Image from "next/image";
const HomeComponent = () => {
  const [buttonText, setButtonText] = useState("See More");
  const wrapperRef = useRef(null);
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
  const accomodationDummy = {
    info: "6-9 Feb",
    title: "Mulia Resort Nusa Dua Bali",
    subTitle: "",
    background: "/images/accomodation-bg.png",
    link: "/accomodation/2",
  };
  const souvenirDummy = {
    info: "2 Survey Available",
    title: "Claim your souvenir",
    subTitle: "complete the survey",
    background: "/images/souvenir-bg.png",
    link: "/souvenir",
  };

  const otherDummy = [
    {
      info: "",
      title: "News & Gallery",
      subTitle: "",
      background: "/images/gallery.png",
      link: "/gallery",
    },
    {
      info: "",
      title: "Frequently Asked Question",
      subTitle: "",
      background: "/images/faq.png",
      link: "/faq",
    },
  ];
  useEffect(() => {
    const handleScroll = () => {
      if (!wrapperRef.current) return;

      const scrollTop = wrapperRef.current.scrollTop; // Scrolled distance in the container
      const scrollHeight = wrapperRef.current.scrollHeight; // Total scrollable height of the container
      const clientHeight = wrapperRef.current.clientHeight; // Visible height of the container
      const scrollPercentage =
        (scrollTop / (scrollHeight - clientHeight)) * 100; // Calculate percentage scrolled

      // console.log("Scroll Percentage:", scrollPercentage);

      // Update button text based on scroll percentage
      if (scrollPercentage >= 42) {
        setButtonText("Go to Top");
      } else {
        setButtonText("See More");
      }
    };

    const wrapperElement = wrapperRef.current;

    // Attach scroll event listener to the Wrapper div
    if (wrapperElement) {
      wrapperElement.addEventListener("scroll", handleScroll);
    }

    // Clean up event listener on component unmount
    return () => {
      if (wrapperElement) {
        wrapperElement.removeEventListener("scroll", handleScroll);
      }
    };
  }, []);

  const handleClick = () => {
    const sections = [
      document.getElementById("section-1"),
      document.getElementById("section-2"),
      document.getElementById("section-3"),
      document.getElementById("section-4"),
    ];

    // Find the current section based on scroll position
    let currentSectionIndex = -1;
    for (let i = 0; i < sections.length; i++) {
      if (
        sections[i] &&
        sections[i].getBoundingClientRect().top <= window.innerHeight / 2
      ) {
        currentSectionIndex = i;
      }
    }

    // Logic to scroll and toggle button text
    if (currentSectionIndex === 3) {
      // If user is at Section 4, scroll back to Section 1
      sections[0].scrollIntoView({ behavior: "smooth" });
      setButtonText("See More");
    } else if (currentSectionIndex >= 0 && currentSectionIndex < 3) {
      // Scroll to the next section
      sections[currentSectionIndex + 1].scrollIntoView({ behavior: "smooth" });
      setButtonText(currentSectionIndex + 1 === 3 ? "Go to Top" : "See More");
    }
  };

  return (
    <Wrapper ref={wrapperRef}>
      <Section id="section-1">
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
            <Image
              src={"/icons/logo-scan.svg"}
              alt="logo-scan.svg"
              layout="intrinsic" // Automatically calculates dimensions
              objectFit="cover"
              width={80}
              height={80}
            />
          </div>
        </CardProfile>
      </Section>
      <ShowMoreButton onClick={handleClick}>{buttonText}</ShowMoreButton>

      {/* Section 1 */}
      <Section id="section-2">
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
      <Section id="section-3">
        <Gap height="1.3rem" />
        <ContentWrapper>
          <p className="body-02 title">Accommodation</p>
          <p className="body-02">All the details, right here</p>
        </ContentWrapper>
        <Gap height="1rem" />

        <CardTitleDate data={accomodationDummy} />
      </Section>

      {/* Section 3 */}
      <Section id="section-4">
        <Gap height="1.3rem" />
        <ContentWrapper>
          <p className="body-02 title">Souvenir</p>
          <p className="body-02">Exclusive yours</p>
        </ContentWrapper>
        <Gap height="1rem" />

        <CardTitleDate data={souvenirDummy} />
      </Section>

      {/* Section 4 */}
      <Section id="section-5">
        <Gap height="1.3rem" />
        <ContentWrapper>
          <p className="body-02 title">Others</p>
          <p className="body-02">For your information</p>
        </ContentWrapper>
        <Gap height="1rem" />
        <Carousel>
          {otherDummy.map((val, index) => {
            return <CardTitleDate data={val} key={"other_" + index} />;
          })}
        </Carousel>
      </Section>

      <Gap height="100rem" />
    </Wrapper>
  );
};

export default HomeComponent;
