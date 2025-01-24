import React, { useEffect, useState, useRef } from "react";
import {
  Wrapper,
  CardProfile,
  Profile,
  ContentWrapper,
  Section,
  ShowMoreButton,
  EndScrollMessage
} from "./element";
import Gap from "../Gap";
import { useTranslation } from "next-i18next";
import Card from "../Card";
import Carousel from "../Carrousel";
import { CardTitleAccomodation, CardTitleDate } from "..";
import Image from "next/image";
import {
  fetchMyProgramList,
  fetchAccommodation,
  IMAGE_URL_BASE,
  fetchSurveyAvailable,
  fetchMyProgramDetail,
  fetchUserProfile,
} from "@/services/api";
import { useRouter } from "next/router";
import moment from "moment";
import QRScanner from "../QRCodeScan";
import Slider from "react-slick";

const HomeComponent = () => {
  const [buttonText, setButtonText] = useState("See More");
  const wrapperRef = useRef(null);
  const { t } = useTranslation("common");
  const [myProgramData, setMyProgramData] = useState(null);
  const [accommodationData, setAccommodationData] = useState(null);
  const [souvenir, setSouvenir] = useState(null);

  const [error, setError] = useState(null);
  const [latestIDProgram, setLatestIdProgram] = useState("");
  const router = useRouter();
  const profileDetail = localStorage.getItem("user");
  const user = profileDetail ? JSON.parse(profileDetail) : null;
  const getNearestProgramId = (programs) => {
    const today = moment(); // Get today's date using moment
    return programs.reduce((nearest, current) =>
      moment(current.date).isSameOrAfter(today) &&
      moment(current.date).diff(today) < moment(nearest.date).diff(today)
        ? current
        : nearest
    ).program_id;
  };
  const [accesPass, setAccessPass] = useState("");
  const [welcomeText, setWelcomeText] = useState("");

  const [allowAccess, setAllowAccess] = useState(false);

  useEffect(() => {
    const userPanitia = user.user.type === "PANITIA";

    if (userPanitia) {
      setAllowAccess(true);
    } else {
      const currentDate = new Date();
      const accessDate = new Date("2025-02-01T00:00:00.000Z");

      setAllowAccess(currentDate >= accessDate);
    }
  }, [user]);

  //overwrite previous userData
  useEffect(() => {
    const handleUserRedirect = async () => {
      try {
        // Fetch user profile
        const userData = await fetchUserProfile();

        // Save user data to localStorage
        if (userData) {
          localStorage.setItem("user", JSON.stringify(userData));
        }
      } catch (error) {
        console.error("Error fetching user profile:", error);
        // Optional: Handle errors appropriately, such as redirecting to an error page or login
      }
    };

    handleUserRedirect();
  }, []);

  useEffect(() => {
    const getMyProgramList = async () => {
      try {
        const result = await fetchMyProgramList();
        if (result) {
          const nearestProgramId = getNearestProgramId(result);
          const today = moment(); // Get today's date using moment

          const nearestProgram = result.reduce((nearest, current) =>
            moment(current.date).isSameOrAfter(today) &&
            moment(current.date).diff(today) < moment(nearest.date).diff(today)
              ? current
              : nearest
          );

          const nearestProgramDate = moment(nearestProgram.date);
          setAccessPass(result?.[0]);

          if (nearestProgramDate.isSame(today, "day")) {
            setWelcomeText(
              `Your next program starts at ${nearestProgram.time}`
            ); // if the program is today
          } else if (nearestProgramDate.isSame(today.add(1, "days"), "day")) {
            setWelcomeText("The convention starts tomorrow"); // if the program is tomorrow
          } else {
            setWelcomeText(`${t("welcome-user")},\n${user?.user?.fullname}`);
          }

          setLatestIdProgram(nearestProgramId);
          setMyProgramData(result);
          setError(null);
        } else {
          setError("Unable to fetch profile data");
          // Optionally redirect to login if token is invalid
          // router.push('/login');
        }
      } catch (error) {
        setError(error.message);
        console.error("Error loading profile:", error);
      }
    };

    getMyProgramList();
  }, []);

  useEffect(() => {
    const getAccommodationData = async () => {
      try {
        const result = await fetchAccommodation();
        if (result?.data?.length > 0) {
          setAccommodationData(result.data);
        }
      } catch (error) {
        console.error("Error fetching accommodation:", error);
      }
    };

    getAccommodationData();
  }, []);

  useEffect(() => {
    const getSurveyAvailable = async () => {
      try {
        const result = await fetchSurveyAvailable();
        if (result) {
          let dataFormatted = {
            info: `${result.count} Survey available`,
            title: "",
            subTitle: "",
            background: `${IMAGE_URL_BASE}${result.thumbnail}`,
            link: "/souvenir",
          };
          setSouvenir(dataFormatted);
        }
      } catch (error) {
        console.error("Error fetching accommodation:", error);
      }
    };

    getSurveyAvailable();
  }, []);

  const getAccommodationCard = (accommodationData) => {
    if (!accommodationData) return null;

    const formattedCheckin = moment(accommodationData.checkin).format("D");
    const formattedCheckout = moment(accommodationData.checkout).format(
      "D MMM YY"
    );

    return {
      info: `${formattedCheckin} - ${formattedCheckout}`,
      title: accommodationData.hotel_name,
      subTitle: accommodationData.accommodation_address,
      background: accommodationData.accommodation_image
        ? `${IMAGE_URL_BASE}${accommodationData.accommodation_image}`
        : "/images/accomodation-bg.png",
      link: `/accommodation/${
        accommodationData.id || "9861b07b-c503-4168-9436-f9714247f21e"
      }`,
    };
  };

  const otherDummy = [
    {
      info: "",
      title: "News & Gallery",
      subTitle: "",
      type: "other",
      background: "/images/news-gallery.png",
      link: "/gallery",
    },
    {
      info: "",
      title: "Frequently Asked Question",
      subTitle: "",
      type: "other",
      background: "/images/faq.png",
      link: "/faq/general",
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

      // Update button text based on scroll percentage
      if (scrollPercentage >= 62) {
        setButtonText("Back to top");
      } else {
        setButtonText("See more");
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
      document.getElementById("section-5"),
      document.getElementById("section-6"),
    ];

    // If button text is "Back to top," scroll back to Section 1
    if (buttonText === "Back to top") {
      sections[0].scrollIntoView({ behavior: "smooth" });
      setButtonText("See more");
      return; // Exit the function to avoid further logic
    }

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

    // Scroll to the next section
    if (currentSectionIndex >= 0 && currentSectionIndex < sections.length - 1) {
      sections[currentSectionIndex + 1].scrollIntoView({ behavior: "smooth" });
      setButtonText(
        currentSectionIndex + 1 === sections.length - 1
          ? "Back to top"
          : "See more"
      );
    }
  };

  const [openQR, setOpenQR] = useState(false);
  const openQRScanner = () => {
    setOpenQR(true);
    // router.push(`/programdetail/${latestIDProgram}`);
  };
  const closeQrScanner = () => {
    setOpenQR(false);
  };

  const settings = {
    dots: false,
    infinite: false,
    speed: 500,
    swipeToSlide: true,
    slidesToShow: 1, // Show one main slide at a time
    slidesToScroll: 1,
    centerMode: false, // Enables the centered slide effect
    focusOnSelect: true, // Allows clicking to select a slide
  };

  return (
    <Wrapper ref={wrapperRef}>
      <Section id="section-1">
        <Profile>
          <p className="title-main" style={{ whiteSpace: "pre-line" }}>
            {welcomeText}
          </p>
        </Profile>
        <Gap height="2rem" />
        <CardProfile>
          <div className="left-card">
            <div>
              <p className="body-01 color-white semibold">
                {user?.user?.gender}
                {user?.user?.fullname}
              </p>
              <p className="metadata-01 color-disabled">
                {user?.user?.company_branch}, {user?.user?.company_name}
              </p>
            </div>
            <div>
              <p className="heading-01 color-white">{t("home.checkin")}</p>
              <Gap height="2px" />
              <p className="metadata-01 color-white">{t("home.scanprogram")}</p>
            </div>
          </div>
          <div className="right-card" onClick={openQRScanner}>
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
      <ShowMoreButton onClick={handleClick}>
        {buttonText}
        {buttonText == "See more" ? (
          <Image
            src={"/icons/arrow-down.svg"}
            alt="arrow-down.svg"
            layout="intrinsic"
            width={20}
            height={20}
          />
        ) : (
          <Image
            src={"/icons/arrow-up.svg"}
            alt="arrow-up.svg"
            layout="intrinsic"
            width={20}
            height={20}
          />
        )}
      </ShowMoreButton>

      {/* Section 1 */}
      <Section id="section-2">
        <Gap height="1.3rem" />
        <ContentWrapper>
          <p className="body-02 title">Program</p>
          <p className="body-02">{t("home.program-sub")}</p>
        </ContentWrapper>
        <Gap height="1rem" />
        <Carousel marginRight="-5.25%">
          {myProgramData
            ?.sort((a, b) => {
              // Determine priority based on "Up Next" status
              const priorityA =
                a.status_text?.toLowerCase() === "up next" ? 0 : 1;
              const priorityB =
                b.status_text?.toLowerCase() === "up next" ? 0 : 1;

              // If priorities are different, sort by priority
              if (priorityA !== priorityB) {
                return priorityA - priorityB;
              }

              // Convert date and time to milliseconds
              const parseDateTimeToMillis = (program) => {
                const combinedDateTime = `${program.date} ${
                  program.time.split(" - ")[0]
                }`; // Combine date and start time
                const momentDate = moment(
                  combinedDateTime,
                  "ddd, DD MMM YYYY HH:mm",
                  true
                ); // Parse strictly
                return momentDate.isValid() ? momentDate.valueOf() : Infinity; // Use Infinity for invalid dates
              };

              const millisA = parseDateTimeToMillis(a);
              const millisB = parseDateTimeToMillis(b);

              return millisA - millisB;
            })
            .map((val, index) => (
              <Card
                allowAccess={allowAccess}
                data={val}
                key={"program_" + index}
                maxWidth="265px"
              />
            ))}
        </Carousel>
      </Section>
      <QRScanner
        accessPass={accesPass.access_pass || ""}
        titleProgram={accesPass.program_name || ""}
        openQR={openQR}
        onClose={closeQrScanner}
      />

      {/* Section 2 */}
      {accommodationData && (
        <Section id="section-3">
          <Gap height="1.3rem" />
          <ContentWrapper>
            <p className="body-02 title">{t("accommodation.accommodation")}</p>
            <p className="body-02">{t("home.accommodation-sub")}</p>
          </ContentWrapper>
          <Gap height="1rem" />
          <Slider {...settings}>
            {accommodationData?.map((val, index) => (
              <CardTitleAccomodation
                allowAccess={allowAccess}
                data={getAccommodationCard(val)}
                key={"accommodationData_" + index}
              />
            ))}
          </Slider>
        </Section>
      )}

      {/* Section 3 */}
      <Section id="section-4">
        <Gap height="1.3rem" />
        <ContentWrapper>
          <p className="body-02 title">Souvenir</p>
          <p className="body-02">{t("home.souvenir-sub")}</p>
        </ContentWrapper>
        <Gap height="1rem" />

        <CardTitleDate data={souvenir} />
      </Section>

      {/* Section 4 */}
      <Section id="section-5">
        <Gap height="1.3rem" />
        <ContentWrapper>
          <p className="body-02 title">{t("others")}</p>
          <p className="body-02">{t("home.others-sub")}</p>
        </ContentWrapper>
        <Gap height="1rem" />
        <Carousel marginRight="-5.25%">
          {otherDummy.map((val, index) => {
            return (
              <CardTitleDate data={val} key={"other_" + index} width="265px" />
            );
          })}
        </Carousel>
      </Section>

      {/* Section 5 */}
      <Section id="section-6">
        <Gap height="1.3rem" />
        <ContentWrapper>
          <EndScrollMessage>{t("home.footer-text")}</EndScrollMessage>
        </ContentWrapper>
      </Section>

      <Gap height="5rem" />
    </Wrapper>
  );
};

export default HomeComponent;
