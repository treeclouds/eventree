import React, { useState, useEffect } from "react";
import {
  InfoSignWrapper,
  TabSection,
  Wrapper,
  ActiveSurveyWrapper,
  PendingSurveyWrapper,
  ButtonWrapper,
  StyledDrawer,
  Avatar,
  ThankYouWrapper,
  ThankYouInfo,
  WrapperInformationSouvenir,
} from "./element";
import { Gap, HeaderBack, LoadingComponent } from "..";
import { useRouter } from "next/router";
import Button from "../Button";
import NeedHelp from "../NeedHelp";
import Image from "next/image";
import {
  claimSouvenir,
  fetchProgress,
  fetchSurveyList,
  IMAGE_URL_BASE,
} from "@/services/api";

import CheckIcon from "@mui/icons-material/Check";
import { useTranslation } from "next-i18next";
const Souvenir = () => {
  const router = useRouter();
  const [pendingSurveyData, setSurveyPending] = useState(null);
  const [activeSurveyData, setSurveyAvailable] = useState(null);
  const [progress, setProgress] = useState(null);
  const [eligableToClaim, setEligible] = useState(false);
  const { t } = useTranslation("common");
  const [detailClaim, setDetailClaim] = useState(null);
  const [loading, setLoading] = useState(true);

  const [informationSouvenir, setInformationSouvenir] = useState(null);

  useEffect(() => {
    const getSurveyAvailable = async () => {
      try {
        const result = await fetchSurveyList();
        if (result) {
          let { pending, available } = result.data;
          setLoading(false);
          setSurveyPending(pending);
          setSurveyAvailable(available);
        }
      } catch (error) {
        console.error("Error fetching accommodation:", error);
      }
    };

    const checkProgress = async () => {
      try {
        const result = await fetchProgress();
        if (result) {
          setEligible(result.status_completed);
          setProgress(result);
        } else {
        }
      } catch (error) {
        console.error("Error fetching accommodation:", error);
      }
    };
    checkProgress();
    getSurveyAvailable();
  }, []);

  const tabs = [
    { id: 1, label: t("souvenir.avail-survey") },
    { id: 2, label: t("souvenir.pending-survey") },
  ];
  const [activeTab, setActiveTab] = useState(0);

  const handleClick = (id) => {
    router.push(`/surveyprogram/${id}`);
  };
  const renderSurveyItems = (surveyData, Wrapper, type) => {
    return surveyData?.length > 0 ? (
      <Wrapper>
        {surveyData.map((item, index) => (
          <div
            className="item"
            key={index}
            onClick={
              item.status !== "PENDING" && item.status !== "COMPLETED"
                ? () => handleClick(item.id)
                : null
            }
          >
            <div>
              <img
                className="thumbnail"
                src={`${IMAGE_URL_BASE}${item?.program_image}`}
                alt="background"
              />
            </div>
            {type === "activeSurvey" ? (
              <div>
                <p className="body-01 semibold">
                  {item?.program_name || "Gala Dinner"}
                </p>

                <p
                  className="dim body-02"
                  style={{
                    display: "flex",
                    alignItems: "center",
                    textAlign: "left",
                    color: item.status === "COMPLETED" ? "#0A3D71" : "#707070",
                  }}
                >
                  {item.status === "COMPLETED" ? (
                    <>
                      {t("souvenir.surveysubmitted")}
                      <CheckIcon
                        fontSize="small"
                        style={{ marginLeft: "0.3rem", marginBottom: "0.3rem" }}
                      />
                    </>
                  ) : (
                    item.is_mandatory && t("souvenir.require")
                  )}
                </p>
              </div>
            ) : (
              <div>
                <p className="body-01 color-default semibold">
                  {item.program_name || "Gala Dinner"}
                </p>
                <p className="dim body-02">
                  {item.is_mandatory && "Required for souvenir"}
                </p>
              </div>
            )}
            {item.status !== "PENDING" && (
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
      <p className="body-01 text-center py-4 px-3">
        {t("souvenir.empty-survey")}
      </p>
    );
  };
  const [activeDrawer, setActiveDrawer] = useState(null);
  const toggleDrawer = (drawerId) => {
    setActiveDrawer((prevDrawer) =>
      prevDrawer === drawerId ? null : drawerId
    );
  };

  const [isClaiming, setIsClaiming] = useState(false);
  const handleClaimSouvenir = async () => {
    // Ignore repeated taps while a claim request is in flight.
    if (isClaiming) return;
    setIsClaiming(true);
    try {
      const result = await claimSouvenir();
      if (result) {
        // Format the information data from API response
        const formattedData = [
          {
            location: result?.counter_location || "Unknown Location",
            date: result?.date ? new Date(result.date).toLocaleDateString('en-US', { weekday: 'short', year: 'numeric', month: 'short', day: 'numeric' }) : "Unknown Date",
            start_time: result?.start_time || null,
            end_time: result?.end_time || null,
            table_no: result?.table_no || null,
          },
        ];
        setInformationSouvenir(formattedData);
        setDetailClaim(result);
      }
    } catch (error) {
      console.error("Error claiming souvenir:", error.message);
    } finally {
      setIsClaiming(false);
      toggleDrawer("drawer1");
    }
  };
  return (
    <>
      {loading ? (
        <div
          className="loading-container"
          style={{
            display: "flex",
            justifyContent: "center", // Centers horizontally
            alignItems: "center", // Centers vertically
            height: "100vh", // Full height of the viewport or parent container
          }}
        >
          <LoadingComponent type="hashloader" size={50} color="#ff5733" />
        </div>
      ) : (
        <>
          <StyledDrawer
            anchor="bottom"
            open={activeDrawer === "drawer1"}
            onClose={() => toggleDrawer("drawer1")}
          >
            <div style={{ padding: "5%" }}>
              <p className="body-01" style={{ textAlign: "center" }}>
                {t("souvenir.claim")}
              </p>
              <Gap height="2rem" />
              <p className="heading-01" style={{ textAlign: "left" }}>
                {t("souvenir.show")}
              </p>
              <Gap height="1rem" />
              <div className="ticket-number">
                <p className="body-01 bold">Souvenir Information</p>
                <Gap height="1rem" />

                {informationSouvenir?.length ? (
                  informationSouvenir.map((val, index) => (
                    <WrapperInformationSouvenir key={index}>
                      <div className="bold">Location</div>
                      <div>{val.location}</div>

                      <div className="bold">Date</div>
                      <div>{val.date}</div>

                      {val.start_time && val.end_time && (
                        <>
                          <div className="bold">Time</div>
                          <div>{val.start_time.slice(0, -3)} - {val.end_time.slice(0, -3)}</div>
                        </>
                      )}

                      {val.table_no && (
                        <>
                          <div className="bold">Counter</div>
                          <div>{val.table_no}</div>
                        </>
                      )}
                    </WrapperInformationSouvenir>
                  ))
                ) : (
                  <div>No information available</div>
                )}
              </div>
              <Gap height="1rem" />
              <div className="personal-info">
                <Avatar>
                  {detailClaim?.user?.fullname?.substring(0, 2) || "NA"}
                </Avatar>
                <div>
                  <p className="body-01">{detailClaim?.user?.fullname}</p>
                  <p className="dim metadata">{detailClaim?.user?.company}</p>
                </div>
              </div>
            </div>
          </StyledDrawer>
          <NeedHelp
            anchor="bottom"
            drawerName="drawer2"
            activeDrawer={activeDrawer}
            setActiveDrawer={setActiveDrawer}
          />
          <Wrapper>
            <HeaderBack
              title={t("souvenir.title")}
              type="dark"
              goto="home"
              toggleDrawer={() => toggleDrawer("drawer2")}
            />
            <Gap height="1rem" />
            <h2 className="title-main">
              {progress?.souvenir_eligible
                ? t("souvenir.fill-survey")
                : t("souvenir.submit")}
            </h2>
            <Gap height="2rem" />
            <InfoSignWrapper>
              <div>
                <img src={"/icons/info.svg"} alt="info" />
              </div>
              <div>
                {progress?.total_completed >= progress?.total_mandatory ? (
                  <>
                    {progress?.souvenir_eligible
                      ? t("souvenir.canclaim")
                      : t("thankyou")}
                  </>
                ) : (
                  <>
                    <strong>
                      {progress?.total_completed}/{progress?.total_mandatory}{" "}
                      {t("souvenir.req-survey")}{" "}
                    </strong>
                    {progress?.souvenir_eligible
                      ? t("souvenir.req-survey-info")
                      : "submitted"}
                  </>
                )}
              </div>
            </InfoSignWrapper>
            <Gap height="1rem" />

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
          {progress?.souvenir_eligible ? (
            <ButtonWrapper>
              <Button onClick={handleClaimSouvenir} disabled={!eligableToClaim || isClaiming}>
                {t("souvenir.claim")}
              </Button>
            </ButtonWrapper>
          ) : progress?.status_completed ? (
            <ThankYouWrapper>
              <ThankYouInfo>
                <div>
                  <img src={"/icons/check.svg"} alt="info" />
                </div>
                <div>{t("souvenir.thankyou")}</div>
              </ThankYouInfo>
            </ThankYouWrapper>
          ) : null}
        </>
      )}
    </>
  );
};

export default Souvenir;
