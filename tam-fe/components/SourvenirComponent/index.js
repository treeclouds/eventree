import React, { useState } from "react";
import {
  InfoSignWrapper,
  TabSection,
  Wrapper,
  ActiveSurveyWrapper,
  PendingSurveyWrapper,
  ButtonWrapper,
  StyledDrawer,
} from "./element";
import { Gap, HeaderBack } from "..";
import { useRouter } from "next/router";
import Button from "../Button";
import Image from "next/image";
const Souvenir = () => {
  const router = useRouter();
  const tabs = [
    { id: 1, label: "Available Survey" },
    { id: 2, label: "Pending Survey" },
  ];
  const [activeTab, setActiveTab] = useState(0);
  const activeSurveyData = [
    {
      thumbnail: "/images/background-survey.png",
      title: "Gala Dinner",
      description: "Required to claim souvenir",
    },
    {
      thumbnail: "/images/background-survey.png",
      title: "Concert Night",
      description: "RSVP for entry",
    },
    {
      thumbnail: "/images/background-survey.png",
      title: "Food Festival",
      description: "Taste and enjoy your favorites",
    },
    {
      thumbnail: "/images/background-survey.png",
      title: "Workshop on AI",
      description: "Learn about the latest in AI",
    },
  ];

  const pendingSurveyData = [
    {
      thumbnail: "/images/background-survey.png",
      title: "Gala Dinner",
      description: "Required to claim souvenir",
    },
    {
      thumbnail: "/images/background-survey.png",
      title: "Concert Night",
      description: "Required to claim souvenir",
    },
    {
      thumbnail: "/images/background-survey.png",
      title: "Food Festival",
      description: "Taste and enjoy your favorites",
    },
    {
      thumbnail: "/images/background-survey.png",
      title: "Workshop on AI",
      description: "Learn about the latest in AI",
    },
  ];

  const handleClick = () => {
    router.push("/surveyprogram/1");
  };
  const renderSurveyItems = (surveyData, Wrapper, type) => {
    return surveyData.length > 0 ? (
      <Wrapper onClick={type === "activeSurvey" ? handleClick : null}>
        {surveyData.map((item, index) => (
          <div className="item" key={index}>
            <div>
              <Image
                className="thumbnail"
                src={item.thumbnail}
                alt="background"
                layout="intrinsic" // Automatically calculates dimensions
                objectFit="cover"
                width={10}
                height={10}
              />
            </div>
            {type === "activeSurvey" ? (
              <div>
                <p className="body-01 semibold">
                  {item.title || "Gala Dinner"}
                </p>
                <p className="dim body-02">{"Required for souvenir"}</p>
              </div>
            ) : (
              <div>
                <p className="dim body-02">{"Required for souvenir"}</p>
                <p className="body-01 semibold">
                  {item.title || "Gala Dinner"}
                </p>
              </div>
            )}
            {type === "activeSurvey" && (
              <div>
                <Image
                  src={"/icons/chevron-right.svg"}
                  alt="arrow"
                  layout="intrinsic" // Automatically calculates dimensions
                  objectFit="cover"
                  width={10}
                  height={10}
                />
              </div>
            )}
          </div>
        ))}
      </Wrapper>
    ) : (
      <p className="body-01">No more ongoing/upcoming programs</p>
    );
  };
  const [activeDrawer, setActiveDrawer] = useState(null);
  const toggleDrawer = (drawerId) => {
    setActiveDrawer((prevDrawer) =>
      prevDrawer === drawerId ? null : drawerId
    );
  };
  return (
    <>
      <StyledDrawer
        anchor="bottom"
        open={activeDrawer === "drawer1"}
        onClose={() => toggleDrawer("drawer1")}
      >
        <div style={{ padding: "20px" }}>
          <p className="body-01" style={{ textAlign: "center" }}>
            Claim souvenir
          </p>
          <Gap height="2rem" />

          <p className="heading-01" style={{ textAlign: "left" }}>
            Show this page at the souvenir counter to claim your souvenir
          </p>
          <Gap height="1rem" />
          <div className="ticket-number">
            <p className="body-01 bold">Souvenir Counter No.</p>
            <Gap height="1rem" />
            <p className="heading-01">4</p>
          </div>
          <Gap height="1rem" />

          <div className="personal-info">
            <div>
              <img src={"/images/background-survey.png"} alt="profile" />
            </div>
            <div>
              <p className="body-01">Denny Fadhel Akbar</p>
              <p className="dim metadata">dennyfadhelakbar@toyota.co.id</p>
              <p className="dim metadata">081212348765</p>
              <p className="dim metadata">Agung Toyota Batam</p>
            </div>
          </div>
        </div>
      </StyledDrawer>
      <Wrapper>
        <HeaderBack title="Souvenir" type="dark" />
        <Gap height="2rem" />
        <h2 className="heading-01">Fill the survey and get the souvenir</h2>
        <Gap height="2rem" />
        <InfoSignWrapper>
          <div>
            <img src={"/icons/info.svg"} alt="info" />
          </div>
          <div>
            <strong>0/2 required survey</strong> submitted to claim souvenir
          </div>
        </InfoSignWrapper>
        <Gap height="2rem" />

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
                {tab.label}
              </div>
            ))}
          </div>
        </TabSection>
        <Gap height="1rem" />

        {activeTab === 0
          ? renderSurveyItems(
              activeSurveyData,
              ActiveSurveyWrapper,
              "activeSurvey"
            )
          : renderSurveyItems(
              pendingSurveyData,
              PendingSurveyWrapper,
              "pendingSurvey"
            )}
      </Wrapper>
      <ButtonWrapper>
        <Button onClick={() => toggleDrawer("drawer1")} disabled={false}>
          Claim souvenir
        </Button>
      </ButtonWrapper>
    </>
  );
};

export default Souvenir;
