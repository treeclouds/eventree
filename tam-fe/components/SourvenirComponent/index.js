import React, { useState } from "react";
import {
  InfoSignWrapper,
  TabSection,
  Wrapper,
  ActiveSurveyWrapper,
  PendingSurveyWrapper,
} from "./element";
import { Gap, HeaderBack } from "..";
import { useRouter } from "next/router";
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
              <img
                className="thumbnail"
                src={item.thumbnail}
                alt="background"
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
                <img src={"/icons/chevron-right.svg"} alt="arrow" />
              </div>
            )}
          </div>
        ))}
      </Wrapper>
    ) : (
      <p className="body-01">No more ongoing/upcoming programs</p>
    );
  };

  return (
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
  );
};

export default Souvenir;
