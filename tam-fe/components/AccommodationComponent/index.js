import React, { useState, useRef } from "react";
import { ButtonOutlined, Gap, HeaderBack } from "..";
import {
  TabSection,
  ContentWrapper,
  LocationWrapper,
  StyledDrawer,
  ScheduleWrapper,
  InstructionsWrapper,
  MapWrapper,
  TabSectionWithNavigation,
} from "./element";
import i18n from "i18next";
import { IMAGE_URL_BASE } from "@/services/api";
import { APIProvider, Map, Marker } from "@vis.gl/react-google-maps";
import moment from "moment";

const ProgramDetail = ({ data, loading, error }) => {
  const [activeDrawer, setActiveDrawer] = useState(null);
  const [activeTab, setActiveTab] = useState(0);
  const { t } = i18n;
  const [scrollPosition, setScrollPosition] = useState(0);
  const tabButtonsRef = useRef(null);

  const handleScroll = (direction) => {
    const container = tabButtonsRef.current;
    const tabWidth = container.offsetWidth / 3; // Width of one tab
    let newScrollPosition = scrollPosition;

    if (direction === "left" && scrollPosition > 0) {
      newScrollPosition -= tabWidth;
    } else if (
      direction === "right" &&
      scrollPosition < container.scrollWidth - container.offsetWidth
    ) {
      newScrollPosition += tabWidth;
    }

    container.scrollTo({
      left: newScrollPosition,
      behavior: "smooth",
    });
    setScrollPosition(newScrollPosition);
  };

  // Default coordinates for Mulia Resort Nusa Dua Bali
  const defaultPosition = { lat: -8.803554693667097, lng: 115.18891661525103 };
  const [mapCenter, setMapCenter] = useState(defaultPosition);

  const toggleDrawer = (drawerId) => {
    setActiveDrawer((prevDrawer) =>
      prevDrawer === drawerId ? null : drawerId
    );
  };

  const handleGetDirections = () => {
    const address =
      data?.accommodation?.address ||
      "Kawasan Sawangan, Jl. Raya Nusa Dua Selatan Jl. Nusa Dua, Benoa, Kec. Kuta Sel., Kabupaten Badung, Bali 80362";
    window.location.href = `https://www.google.com/maps/dir/?api=1&destination=${encodeURIComponent(
      address
    )}`;
  };

  const staticData = {
    shuttle: [
      {
        date: "2023-10-05T00:00:00Z",
        title: "Airport to Hotel Mulia",
        times: ["08:00", "12:00", "16:00"],
      },
      {
        date: "2023-10-06T00:00:00Z",
        title: "Hotel Mulia to City Center",
        times: ["09:00", "13:00", "17:00"],
      },
      {
        date: "2023-10-07T00:00:00Z",
        title: "City Center to Airport",
        times: ["10:00", "14:00", "18:00"],
      },
    ],
  };

  const shouldHideButtons = staticData.shuttle.length <= 3;

  return (
    <div>
      <StyledDrawer
        anchor="bottom"
        open={activeDrawer === "drawer1"}
        onClose={() => toggleDrawer("drawer1")}
      >
        <div style={{ padding: "20px" }}>
          <p className="body-01" style={{ textAlign: "center" }}>
            {t("needhelp.needhelp")}
          </p>
          <Gap height="1rem" />
          <p className="heading-01" style={{ textAlign: "left" }}>
            {t("needhelp.info")}
          </p>
          <Gap height="1rem" />
          <div className="content-pic">
            <div className="flex-inline gap-1">
              <img src={"/icons/phone.svg"} alt="phone" />
              <p> {t("needhelp.pic-phone")}</p>
            </div>
            <img src={"/icons/chevron-right.svg"} alt="phone" />
          </div>
          <Gap height="1rem" />

          <div className="content-pic">
            <div className="flex-inline gap-1">
              <img src={"/icons/whatsapp.svg"} alt="phone" />
              <p> {t("needhelp.whatsapp-phone")}</p>
            </div>
            <img src={"/icons/chevron-right.svg"} alt="phone" />
          </div>
        </div>
      </StyledDrawer>

      <ContentWrapper>
        <HeaderBack
          toggleDrawer={() => toggleDrawer("drawer1")}
          title="Accommodation"
          type="dark"
        />

        {loading ? (
          <p>{t("accommodation.loading")}</p>
        ) : error ? (
          <p>
            {t("accommodation.errorLoading")}: {error}
          </p>
        ) : data ? (
          <>
            <p className="heading-01">{data?.accommodation?.hotel_name}</p>
            <Gap height="1rem" />
            <div className="img-section">
              <img
                src={
                  data?.accommodation?.image
                    ? `${IMAGE_URL_BASE}${data?.accommodation?.image}`
                    : "/images/accomodation-bg.png"
                }
                alt="location"
              />
            </div>
            <Gap height="1rem" />
            <LocationWrapper>
              <div className="left-location body-02">
                <p>{t("accommodation.checkin")}:</p>
                <p className="dim">
                  {moment(data.accommodation.default_checkin).format(
                    "ddd, D MMM YYYY"
                  ) || "Fri, 6 Feb 2025"}
                </p>
                <p className="dim">
                  {moment(data.accommodation.default_checkin).format("H:mm") ||
                    "15:00"}
                </p>
              </div>

              <div className="right-location body-02">
                <p>{t("accommodation.checkout")}:</p>
                <p className="dim">
                  {moment(data.accommodation.default_checkout).format(
                    "ddd, D MMM YYYY"
                  ) || "Mon, 9 Feb 2025"}
                </p>
                <p className="dim">
                  {moment(data.accommodation.default_checkin).format("H:mm") ||
                    "12:00"}
                </p>
              </div>
            </LocationWrapper>
            <Gap height="1rem" />

            <InstructionsWrapper>
              <p className="heading-01 reg-text">{t("accommodation.notes")}</p>
              {data?.instruction?.length === 0 ? (
                <p>{t("accommodation.contactAdmin")}</p>
              ) : (
                <ul>
                  {data.instruction.map((note, index) => (
                    <li key={index}>
                      <strong>{note.title}</strong>
                      <span> : {note.description}</span>
                    </li>
                  ))}
                </ul>
              )}
            </InstructionsWrapper>
            <Gap height="1rem" />
            <MapWrapper>
              <div
                className="map-section"
                style={{ width: "100%", height: "100%" }}
              >
                <APIProvider
                  apiKey={process.env.NEXT_PUBLIC_GOOGLE_MAPS_API_KEY}
                >
                  <Map
                    defaultCenter={mapCenter}
                    defaultZoom={15}
                    gestureHandling={"greedy"}
                    style={{ width: "100%", height: "100%" }}
                  >
                    <Marker position={mapCenter} />
                  </Map>
                </APIProvider>
              </div>
              <div className="bottom-section">
                <h2 className="heading-01 reg-text">
                  {t("accommodation.hotel-address")}
                </h2>
                <p className="body-02">
                  {data?.accommodation?.address ||
                    "Kawasan Sawangan, Jl. Raya Nusa Dua Selatan Jl. Nusa Dua, Benoa, Kec. Kuta Sel., Kabupaten Badung, Bali 80362"}
                </p>
                <Gap height="0.5rem" />
                <ButtonOutlined onClick={handleGetDirections}>
                  {t("accommodation.getDirection")}
                </ButtonOutlined>
              </div>
            </MapWrapper>
            <Gap height="1rem" />
            <p className="heading-01"> {t("accommodation.shuttleInfo")}</p>

            <TabSectionWithNavigation>
              {/* Left Button (Hidden if 3 or fewer items) */}
              {!shouldHideButtons && (
                <button
                  className="nav-button left"
                  onClick={() => handleScroll("left")}
                  disabled={scrollPosition === 0}
                >
                  &lt;
                </button>
              )}

              {/* Right Button (Hidden if 3 or fewer items) */}
              {!shouldHideButtons && (
                <button
                  className="nav-button right"
                  onClick={() => handleScroll("right")}
                  disabled={
                    scrollPosition >=
                    tabButtonsRef.current?.scrollWidth -
                      tabButtonsRef.current?.offsetWidth
                  }
                >
                  &gt;
                </button>
              )}
              <div className="tab-buttons" ref={tabButtonsRef}>
                {staticData.shuttle.map((tab, index) => {
                  const day = moment(tab.date).format("ddd"); // Get the day (e.g., Thu)
                  const restOfDate = moment(tab.date).format("DD MMM"); // Get the rest of the date

                  return (
                    <div
                      key={index}
                      className={`tab-div body-02 ${
                        activeTab === index ? "active" : ""
                      }`}
                      onClick={() => setActiveTab(index)}
                    >
                      <p>{day}</p>
                      <p>{restOfDate}</p>
                    </div>
                  );
                })}
              </div>
            </TabSectionWithNavigation>
            <Gap height="1rem" />
            <p className="body-01">
              {" "}
              {staticData.shuttle[activeTab]?.title || ""}{" "}
            </p>
            <p className="body-01">
              {staticData.shuttle[activeTab]?.times?.length || "0"} Shuttle
              {t("accommodation.available")}
            </p>
            <Gap height="1rem" />
            <ScheduleWrapper>
              {staticData.shuttle[activeTab]?.times?.length > 0 ? (
                staticData.shuttle[activeTab].times.map((valtime, index) => {
                  const formattedTimes = valtime;
                  return (
                    <div key={index} className="item-schedule">
                      {formattedTimes}
                    </div>
                  );
                })
              ) : (
                <div className="no-schedule">
                  {t("accommodation.noShuttle")}
                </div>
              )}
            </ScheduleWrapper>
          </>
        ) : null}
      </ContentWrapper>
    </div>
  );
};

export default ProgramDetail;
