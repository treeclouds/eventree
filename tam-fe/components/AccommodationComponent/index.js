import React, { useState, useRef, useEffect } from "react";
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
import NeedHelp from "../NeedHelp";

const ProgramDetail = ({ data, loading, error }) => {
  const [activeDrawer, setActiveDrawer] = useState(null);
  const [activeTab, setActiveTab] = useState(0);
  const { t } = i18n;
  const [scrollPosition, setScrollPosition] = useState(0);
  const tabButtonsRef = useRef(null);
  // Default coordinates for Mulia Resort Nusa Dua Bali
  const defaultPosition = { lat: -8.803554693667097, lng: 115.18891661525103 };
  const [mapCenter, setMapCenter] = useState(defaultPosition);

  const [shuttleData, setShuttleData] = useState([]);

  const oldStaticData = {
    MULIA: {
      shuttle: [
        {
          date: "2025-02-05T00:00:00Z",
          title: "Airport to Hotel Mulia",
          times: [
            "09:00",
            "09:45",
            "10:30",
            "11:15",
            "12:00",
            "12:45",
            "13:30",
            "14:15",
            "15:00",
            "15:45",
            "16:30",
            "17:15",
            "18:00",
            "18:45",
            "19:30",
            "20:15",
          ],
          shuttleAvailable: 16,
        },
        {
          date: "2025-02-05T00:00:00Z",
          title: "Hotel Mulia to Ulam",
          times: ["17:20 - 17:35"],
          shuttleAvailable: 4,
        },
        {
          date: "2025-02-05T00:00:00Z",
          title: "Ulam to Hotel Mulia",
          times: ["20:00 - 20:30"],
          shuttleAvailable: 4,
        },
        {
          date: "2025-02-06T00:00:00Z",
          title: "Hotel Mulia to BNDCC 2",
          times: ["07:00 - 07:30"],
          shuttleAvailable: 10,
        },
        {
          date: "2025-02-06T00:00:00Z",
          title: "BNDCC 2 to Hotel Mulia",
          times: ["11:45 - 12:15"],
          shuttleAvailable: 10,
        },
        {
          date: "2025-02-06T00:00:00Z",
          title: "Hotel Mulia to BNDCC 2",
          times: ["16:45 - 17:15"],
          shuttleAvailable: 10,
        },
        {
          date: "2025-02-06T00:00:00Z",
          title: "BNDCC 2 to Hotel Mulia",
          times: ["20:10 - 20:40"],
          shuttleAvailable: 10,
        },
        {
          date: "2025-02-07T00:00:00Z",
          title: "Hotel Mulia to BNDCC 1",
          times: ["07:45"],
          shuttleAvailable: 7,
        },
        {
          date: "2025-02-07T00:00:00Z",
          title: "BNDCC 1 to Hotel Mulia",
          times: ["11:30 - 13:15"],
          shuttleAvailable: 7,
        },
        {
          date: "2025-02-07T00:00:00Z",
          title: "Hotel Mulia to BNDCC 1",
          times: ["18:00"],
          shuttleAvailable: 13,
        },
        {
          date: "2025-02-07T00:00:00Z",
          title: "BNDCC 1 to Hotel Mulia",
          times: ["21:00 - 21:30"],
          shuttleAvailable: 13,
        },
        {
          date: "2025-02-07T00:00:00Z",
          title: "Hotel Sofitel to Mulia",
          times: ["07:45 - 08:10"],
          shuttleAvailable: 18,
        },
        {
          date: "2025-02-07T00:00:00Z",
          title: "Hotel Mulia to Sofitel",
          times: ["11:30 - 12:00"],
          shuttleAvailable: 18,
        },
        {
          date: "2025-02-07T00:00:00Z",
          title: "Hotel Conrad to Mulia",
          times: ["07:45 - 08:20"],
          shuttleAvailable: 20,
        },
        {
          date: "2025-02-07T00:00:00Z",
          title: "Hotel Mulia to Conrad",
          times: ["11:30 - 12:00"],
          shuttleAvailable: 20,
        },
        {
          date: "2025-02-08T00:00:00Z",
          title: "Hotel Mulia to Airport",
          times: [
            "05:00",
            "06:00",
            "07:00",
            "08:00",
            "09:00",
            "10:00",
            "11:00",
            "12:00",
            "13:00",
            "14:00",
            "15:00",
            "16:00",
            "17:00",
            "18:00",
            "19:00",
            "20:00",
          ],
          shuttleAvailable: 16,
        },
      ],
    },
    SOFITEL: {
      shuttle: [
        {
          date: "2025-02-05T00:00:00Z",
          title: "Airport to Hotel Sofitel",
          times: ["09:00", "13:00", "17:00", "21:00"],
          shuttleAvailable: 4,
        },
        {
          date: "2025-02-06T00:00:00Z",
          title: "Airport to Hotel Sofitel",
          times: [
            "09:00",
            "09:45",
            "10:30",
            "11:15",
            "12:00",
            "12:45",
            "13:30",
            "14:15",
            "15:00",
            "15:45",
            "16:30",
            "17:15",
            "18:00",
            "18:45",
            "19:30",
            "20:15",
          ],
          shuttleAvailable: 16,
        },
        {
          date: "2025-02-06T00:00:00Z",
          title: "Hotel Sofitel to BNDCC 2",
          times: ["07:00 - 07:10"],
          shuttleAvailable: 2,
        },
        {
          date: "2025-02-06T00:00:00Z",
          title: "BNDCC 2 to Hotel Sofitel",
          times: ["11:45 - 12:15"],
          shuttleAvailable: 2,
        },
        {
          date: "2025-02-06T00:00:00Z",
          title: "Hotel Sofitel to BNDCC 2",
          times: ["16:45 - 17:00"],
          shuttleAvailable: 4,
        },
        {
          date: "2025-02-06T00:00:00Z",
          title: "BNDCC 2 to Hotel Sofitel",
          times: ["20:10 - 20:40"],
          shuttleAvailable: 4,
        },
        {
          date: "2025-02-07T00:00:00Z",
          title: "Hotel Sofitel to BNDCC 1",
          times: ["08:00 - 08:10"],
          shuttleAvailable: 8,
        },
        {
          date: "2025-02-07T00:00:00Z",
          title: "BNDCC 1 to Hotel Sofitel",
          times: ["11:30 - 13:15"],
          shuttleAvailable: 8,
        },
        {
          date: "2025-02-07T00:00:00Z",
          title: "Sofitel to Hotel Mulia",
          times: ["07:45 - 08:10"],
          shuttleAvailable: 18,
        },
        {
          date: "2025-02-07T00:00:00Z",
          title: "Hotel Mulia to Sofitel",
          times: ["11:30 - 12:00"],
          shuttleAvailable: 18,
        },
        {
          date: "2025-02-07T00:00:00Z",
          title: "Hotel Sofitel to BNDCC 1",
          times: ["18:00 - 18:10"],
          shuttleAvailable: 12,
        },
        {
          date: "2025-02-07T00:00:00Z",
          title: "BNDCC 1 to Hotel Sofitel",
          times: ["21:00 - 21:30"],
          shuttleAvailable: 12,
        },
        {
          date: "2025-02-08T00:00:00Z",
          title: "Hotel Sofitel to Airport",
          times: [
            "05:00",
            "06:00",
            "07:00",
            "08:00",
            "09:00",
            "10:00",
            "11:00",
            "12:00",
            "13:00",
            "14:00",
            "15:00",
            "16:00",
            "17:00",
            "18:00",
            "19:00",
            "20:00",
          ],
          shuttleAvailable: 16,
        },
      ],
    },
    CONRAD: {
      shuttle: [
        {
          date: "2025-02-06T00:00:00Z",
          title: "Airport to Hotel Conrad",
          times: [
            "09:00",
            "09:45",
            "10:30",
            "11:15",
            "12:00",
            "12:45",
            "13:30",
            "14:15",
            "15:00",
            "15:45",
            "16:30",
            "17:15",
            "18:00",
            "18:45",
            "19:30",
            "20:15",
          ],
          shuttleAvailable: 16,
        },
        {
          date: "2025-02-07T00:00:00Z",
          title: "Hotel Conrad to BNDCC 1",
          times: ["08:00 - 08:15"],
          shuttleAvailable: 14,
        },
        {
          date: "2025-02-07T00:00:00Z",
          title: "BNDCC 1 to Hotel Conrad",
          times: ["11:30 - 13:15"],
          shuttleAvailable: 14,
        },
        {
          date: "2025-02-07T00:00:00Z",
          title: "Conrad to Hotel Mulia",
          times: ["07:45 - 08:20"],
          shuttleAvailable: 20,
        },
        {
          date: "2025-02-07T00:00:00Z",
          title: "Hotel Mulia to Conrad",
          times: ["11:30 - 12:00"],
          shuttleAvailable: 20,
        },
        {
          date: "2025-02-07T00:00:00Z",
          title: "Hotel Conrad to BNDCC 1",
          times: ["18:00 - 18:15"],
          shuttleAvailable: 18,
        },
        {
          date: "2025-02-07T00:00:00Z",
          title: "BNDCC 1 to Hotel Conrad",
          times: ["21:00 - 21:30"],
          shuttleAvailable: 18,
        },
        {
          date: "2025-02-08T00:00:00Z",
          title: "Hotel Conrad to Airport",
          times: [
            "05:00",
            "06:00",
            "07:00",
            "08:00",
            "09:00",
            "10:00",
            "11:00",
            "12:00",
            "13:00",
            "14:00",
            "15:00",
            "16:00",
            "17:00",
            "18:00",
            "19:00",
            "20:00",
          ],
          shuttleAvailable: 16,
        },
      ],
    },
    COURTYARD: {
      shuttle: [
        {
          date: "2025-02-05T00:00:00Z",
          title: "Airport to Hotel Courtyard",
          times: [
            "09:00",
            "10:00",
            "11:00",
            "12:00",
            "13:00",
            "14:00",
            "15:00",
            "16:00",
            "17:00",
            "18:00",
            "19:00",
            "20:00",
          ],
          shuttleAvailable: 12,
        },
        {
          date: "2025-02-05T00:00:00Z",
          title: "Hotel Courtyard to BNDCC 2",
          times: ["15:20 - 15:35"],
          shuttleAvailable: 6,
        },
        {
          date: "2025-02-05T00:00:00Z",
          title: "BNDCC 2 to Hotel Courtyard",
          times: ["17:30 - 18:00"],
          shuttleAvailable: 6,
        },
        {
          date: "2025-02-06T00:00:00Z",
          title: "Airport to Hotel Courtyard",
          times: ["09:00", "12:00", "15:00", "18:00"],
          shuttleAvailable: 4,
        },
        {
          date: "2025-02-06T00:00:00Z",
          title: "Hotel Courtyard to BNDCC 2",
          times: ["07:00 - 07:15"],
          shuttleAvailable: 6,
        },
        {
          date: "2025-02-06T00:00:00Z",
          title: "BNDCC 2 to Hotel Courtyard",
          times: ["11:45 - 12:15"],
          shuttleAvailable: 6,
        },
        {
          date: "2025-02-06T00:00:00Z",
          title: "Hotel Courtyard to BNDCC 2",
          times: ["16:45"],
          shuttleAvailable: 1,
        },
        {
          date: "2025-02-06T00:00:00Z",
          title: "BNDCC 2 to Hotel Courtyard",
          times: ["20:10"],
          shuttleAvailable: 1,
        },
        {
          date: "2025-02-06T00:00:00Z",
          title: "Hotel Courtyard to Pirates Cruise",
          times: ["15:15"],
          shuttleAvailable: 4,
        },
        {
          date: "2025-02-06T00:00:00Z",
          title: "Pirates Cruise to Hotel Courtyard",
          times: ["19:15"],
          shuttleAvailable: 4,
        },
        {
          date: "2025-02-07T00:00:00Z",
          title: "Hotel Courtyard to Airport",
          times: [
            "05:00",
            "06:00",
            "07:00",
            "08:00",
            "09:00",
            "10:00",
            "11:00",
            "12:00",
            "13:00",
            "14:00",
            "15:00",
            "16:00",
          ],
          shuttleAvailable: 12,
        },
        {
          date: "2025-02-07T00:00:00Z",
          title: "Hotel Courtyard to BNDCC 1",
          times: ["07:45 - 08:00"],
          shuttleAvailable: 4,
        },
        {
          date: "2025-02-07T00:00:00Z",
          title: "BNDCC 1 to Hotel Courtyard",
          times: ["11:30 - 13:15"],
          shuttleAvailable: 4,
        },
        {
          date: "2025-02-07T00:00:00Z",
          title: "Hotel Courtyard to BNDCC 1",
          times: ["18:00 - 18:15"],
          shuttleAvailable: 4,
        },
        {
          date: "2025-02-07T00:00:00Z",
          title: "BNDCC 1 to Hotel Courtyard",
          times: ["21:00 - 21:30"],
          shuttleAvailable: 4,
        },
        {
          date: "2025-02-08T00:00:00Z",
          title: "Hotel Courtyard to Airport",
          times: [
            "05:00",
            "07:00",
            "09:00",
            "11:00",
            "13:00",
            "15:00",
            "17:00",
            "19:00",
          ],
          shuttleAvailable: 8,
        },
      ],
    },
    MOVENPICK: {
      shuttle: [
        {
          date: "2025-02-06T00:00:00Z",
          title: "Airport to Hotel MovenPick",
          times: [
            "09:00",
            "09:30",
            "10:00",
            "10:30",
            "11:00",
            "11:30",
            "12:00",
            "12:30",
            "13:00",
            "13:30",
            "14:00",
            "14:30",
            "15:00",
            "15:30",
            "16:00",
            "16:30",
          ],
          shuttleAvailable: 16,
        },
        {
          date: "2025-02-06T00:00:00Z",
          title: "Hotel MovenPick to BNDCC 2",
          times: ["16:00"],
          shuttleAvailable: 13,
        },
        {
          date: "2025-02-06T00:00:00Z",
          title: "BNDCC 2 to Hotel MovenPick",
          times: ["20:10 - 20:40"],
          shuttleAvailable: 13,
        },
        {
          date: "2025-02-07T00:00:00Z",
          title: "Hotel MovenPick to BNDCC 1",
          times: ["07:15"],
          shuttleAvailable: 13,
        },
        {
          date: "2025-02-07T00:00:00Z",
          title: "BNDCC 1 to Hotel MovenPick",
          times: ["11:30 - 13:15"],
          shuttleAvailable: 13,
        },
        {
          date: "2025-02-08T00:00:00Z",
          title: "Hotel MovenPick to Airport",
          times: [
            "05:00",
            "05:30",
            "06:00",
            "06:30",
            "07:00",
            "07:30",
            "08:00",
            "08:30",
            "09:00",
            "09:30",
            "10:00",
            "10:30",
            "11:00",
            "11:30",
            "12:00",
            "12:30",
            "13:00",
            "13:30",
            "14:00",
            "14:30",
            "15:00",
            "15:30",
            "16:00",
            "16:30",
            "17:00",
            "17:30",
            "18:00",
            "18:30",
          ],
          shuttleAvailable: 28,
        },
      ],
    },
  };

  const mapContainerRef = useRef(null);

  useEffect(() => {
    // Force a resize event to ensure map renders correctly
    if (mapContainerRef.current) {
      window.dispatchEvent(new Event('resize'));
    }
  }, []);

  const newStaticData = { ...oldStaticData };

  Object.keys(newStaticData).forEach((hotel) => {
    newStaticData[hotel].shuttle = newStaticData[hotel].shuttle.map(
      (shuttle) => {
        if (shuttle.title.toLowerCase().includes("airport")) {
          return {
            ...shuttle,
            shuttleAvailable: `${shuttle.shuttleAvailable} Schedule`,
          };
        } else {
          return {
            ...shuttle,
            shuttleAvailable: `${shuttle.shuttleAvailable} Shuttle`,
          };
        }
      }
    );
  });

  useEffect(() => {
    const hotelName = data?.accommodation?.hotel_name;

    if (hotelName) {
      const normalize = (str) => str.toLowerCase().replace(/ö/g, "o"); // Add more replacements if needed

      const matchedKey = Object.keys(newStaticData).find((key) =>
        normalize(hotelName).includes(normalize(key))
      );

      setShuttleData(matchedKey ? newStaticData[matchedKey] : []);
    }

    const lat = parseFloat(data?.accommodation?.latitude);
    const lng = parseFloat(data?.accommodation?.longitude);

    if (!isNaN(lat) && !isNaN(lng)) {
      setMapCenter({ lat, lng });
    }
  }, [
    data?.accommodation?.hotel_name,
    data?.accommodation?.latitude,
    data?.accommodation?.longitude,
  ]);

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

  const toggleDrawer = (drawerId) => {
    setActiveDrawer((prevDrawer) =>
      prevDrawer === drawerId ? null : drawerId
    );
  };

  const handleGetDirections = () => {
    const latitude = data?.accommodation?.latitude || -8.794242; // Example latitude
    const longitude = data?.accommodation?.longitude || 115.216393; // Example longitude

    window.location.href = `https://www.google.com/maps/dir/?api=1&destination=${latitude},${longitude}`;
  };

  const uniqueDates = [
    ...new Set(shuttleData?.shuttle?.map((tab) => tab.date)),
  ];
  const shouldHideButtons = uniqueDates.length <= 3;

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

      <NeedHelp
        anchor="bottom"
        drawerName="drawer2"
        activeDrawer={activeDrawer}
        setActiveDrawer={setActiveDrawer}
      />

      <ContentWrapper>
        <HeaderBack
          toggleDrawer={() => toggleDrawer("drawer2")}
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
                    15:00 WITA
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
                  12:00 WITA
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
                ref={mapContainerRef}
                className="map-section"
                style={{ width: "100%", height: "100%" }}
              >
                {process.env.NEXT_PUBLIC_GOOGLE_MAPS_API_KEY ? (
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
                ) : (
                  <div
                    style={{
                      width: "100%",
                      height: "100%",
                      display: "flex",
                      alignItems: "center",
                      justifyContent: "center",
                      backgroundColor: "#f5f5f5",
                      color: "#666"
                    }}
                  >
                    <div style={{ textAlign: "center", padding: "20px" }}>
                      <p>Google Maps is not configured</p>
                      <p style={{ fontSize: "14px" }}>Please add NEXT_PUBLIC_GOOGLE_MAPS_API_KEY to .env.local</p>
                    </div>
                  </div>
                )}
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
                {[...new Set(shuttleData?.shuttle?.map((tab) => tab.date))].map(
                  (uniqueDate, index) => {
                    const day = moment(uniqueDate).format("ddd"); // Get the day (e.g., Thu)
                    const restOfDate = moment(uniqueDate).format("DD MMM"); // Get the rest of the date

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
                  }
                )}
              </div>
            </TabSectionWithNavigation>
            <Gap height="1rem" />

            <Gap height="1rem" />
            {shuttleData?.shuttle
              ?.filter((tab) => tab.date === uniqueDates[activeTab]) // Get all shuttles matching the selected date
              ?.map((schedule, scheduleIndex) => (
                <div key={scheduleIndex}>
                  {" "}
                  {/* Use div instead of fragment for better performance */}
                  <p className="body-01 dim">Destination:</p>
                  <p className="body-01 bold"> From {schedule.title || ""} </p>
                  <br></br>
                  <p className="body-01">
                    {schedule.shuttleAvailable} {t("accommodation.available")}
                  </p>
                  <Gap height="1rem" />
                  <ScheduleWrapper>
                    {schedule.times.length > 0 ? (
                      schedule.times.map((valtime, timeIndex) => (
                        <div key={timeIndex} className="item-schedule">
                          {valtime}
                        </div>
                      ))
                    ) : (
                      <div className="no-schedule">
                        {t("accommodation.noShuttle")}
                      </div>
                    )}
                  </ScheduleWrapper>
                  <Gap height="1rem" />
                </div>
              ))}
          </>
        ) : null}
      </ContentWrapper>
    </div>
  );
};

export default ProgramDetail;
