import React, { useEffect, useState, useRef } from "react";
import {
  Wrapper,
  CardProfile,
  Profile,
  ContentWrapper,
  Section,
  ShowMoreButton,
  EndScrollMessage,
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
  fetchProgress,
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
  const [souvenirEligible, setSouvenirEligible] = useState(false);
  const [error, setError] = useState(null);
  const [latestIDProgram, setLatestIdProgram] = useState("");
  const router = useRouter();
  const profileDetail = localStorage.getItem("user");
  const user = profileDetail ? JSON.parse(profileDetail) : null;
  const getNearestProgramId = (programs) => {
    if (!programs || programs.length === 0) {
      return null;
    }
    const today = moment(); // Get today's date using moment
    const nearestProgram = programs.reduce((nearest, current) =>
      moment(current.date).isSameOrAfter(today) &&
      moment(current.date).diff(today) < moment(nearest.date).diff(today)
        ? current
        : nearest
    );
    return nearestProgram.program_id;
  };

  const [accesPass, setAccessPass] = useState("");
  const [welcomeText, setWelcomeText] = useState("");

  const [allowAccess, setAllowAccess] = useState(false);
  const [redirectID, setRedirectID] = useState("");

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

        // Only update localStorage if we get valid user data
        if (userData && userData.user && !userData.error) {
          localStorage.setItem("user", JSON.stringify(userData));
        }
      } catch (error) {
        console.error("Error fetching user profile:", error);
        // Don't modify localStorage on error to preserve existing valid user data
      }
    };

    handleUserRedirect();
  }, []);
  function parseTime(timeString) {
    const [hours, minutes] = timeString.split(":").map(Number); // Split into hours and minutes
    const now = new Date(); // Get the current date
    now.setHours(hours, minutes, 0, 0); // Set the time to the specified time
    return now;
  }

  function parseDateTime(dateString, timeString) {
    // Remove the weekday (e.g., "Thu") and split the remaining date string (e.g., "06 Feb 2025")
    const [day, monthName, year] = dateString.split(" ").slice(1); // ["06", "Feb", "2025"]

    // Map the month name to a month number (Jan = 0, Feb = 1, ..., Dec = 11)
    const monthMap = {
      Jan: 0,
      Feb: 1,
      Mar: 2,
      Apr: 3,
      May: 4,
      Jun: 5,
      Jul: 6,
      Aug: 7,
      Sep: 8,
      Oct: 9,
      Nov: 10,
      Dec: 11,
    };
    const month = monthMap[monthName];

    // Parse the time (e.g., "08:00") into hours and minutes
    const [hours, minutes] = timeString.split(":").map(Number);

    // Create a Date object (Note: months are 0-based in JavaScript Date, so we subtract 1)
    const date = new Date(year, month, day, hours, minutes);

    return date;
  }

  useEffect(() => {
    const getMyProgramList = async () => {
      try {
        const result = await fetchMyProgramList();
        if (result) {
          const nearestProgramId = getNearestProgramId(result);
          const today = moment(); // Get today's date using moment
          // Get the current time
     

          // if (nearestProgramDate.isSame(today, "day")) {
          //   setWelcomeText(
          //     `${earliestProgram.program_name} starts at ${nearestProgram.time}`
          //   ); // if the program is today
          // } else if (nearestProgramDate.isSame(today.add(1, "days"), "day")) {
          //   setWelcomeText("The convention starts tomorrow"); // if the program is tomorrow
          // } else {
          //   setWelcomeText(`${t("welcome-user")},\n${user?.user?.fullname}`);
          // }

          setLatestIdProgram(nearestProgramId);

          const currentDateTime = new Date();
          const sortedPrograms = result
            ?.map((program) => {
              const [start, end] = program.time.split(" - ");
              const startDateTime = parseDateTime(program.date, start);
              const endDateTime = parseDateTime(program.date, end);
              return { ...program, startDateTime, endDateTime };
            })
            .sort((a, b) => a.startDateTime - b.startDateTime); // Sort by start date-time

          // Separate ongoing and finished programs
          const ongoingPrograms = sortedPrograms.filter(
            (program) => currentDateTime <= program?.endDateTime
          );
          const finishedPrograms = sortedPrograms.filter(
            (program) => currentDateTime > program?.endDateTime
          );

          // Combine ongoing programs first, then finished ones
          const reorderedPrograms = [...ongoingPrograms, ...finishedPrograms];
          console.log(reorderedPrograms)
          setAccessPass(ongoingPrograms?.[0]);
          setRedirectID(ongoingPrograms[0]?.program_id); //for home scanQR to redirect to program detail
          setWelcomeText(
            ongoingPrograms?.[0] 
              ? `${ongoingPrograms[0]?.program_name} starts at ${ongoingPrograms[0]?.time}`
              : "Thank you for your participation, Don't forget to share your feedback below"
          );
          setMyProgramData(reorderedPrograms);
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
    const checkProgress = async () => {
      try {
        const result = await fetchProgress();
        if (result) {
          setSouvenirEligible(result.souvenir_eligible);
        }
      } catch (error) {
        console.error("Error fetching accommodation:", error);
      }
    };
    checkProgress();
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

    let formattedCheckin, formattedCheckout;

    if (accommodationData.checkin && accommodationData.checkout) {
      formattedCheckin = moment(accommodationData.checkin).format("D");
      formattedCheckout = moment(accommodationData.checkout).format("D MMM");
    } else {
      // Default to 6-8 Feb when no dates are provided
      formattedCheckin = "6";
      formattedCheckout = "8 Feb";
    }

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
      if (scrollPercentage >= 98) {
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
    // If button text is "Back to top," scroll back to top
    if (buttonText === "Back to top") {
      wrapperRef.current.scrollTo({ top: 0, behavior: "smooth" });
      setButtonText("See more");
      return;
    }

    const sections = [
      document.getElementById("section-1"),
      document.getElementById("section-2"),
      document.getElementById("section-3"),
      document.getElementById("section-4"),
      document.getElementById("section-5"),
    ];

    // Find the current section based on scroll position
    let currentSectionIndex = -1;
    for (let i = 0; i < sections.length; i++) {
      if (sections[i] && sections[i].getBoundingClientRect().top <= 200) {
        currentSectionIndex = i;
      }
    }

    // Scroll to the next section
    const nextIndex = currentSectionIndex + 1;
    if (nextIndex < sections.length) {
      console.log(nextIndex, sections.length);
      sections[nextIndex].scrollIntoView({ behavior: "smooth" });
      setButtonText(
        nextIndex === sections.length - 1 ? "Back to top" : "See more"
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
      <Section id="section-1" className="home-padding">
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
        <ContentWrapper className="home-padding">
          <p className="body-02 title">Program</p>
          <p className="body-02">{t("home.program-sub")}</p>
        </ContentWrapper>
        <Gap height="1rem" />
        <Carousel marginRight="-5.25%">
          {myProgramData?.map((val, index) => (
            <Card
              allowAccess={allowAccess}
              data={val}
              key={"program_" + index}
              indexData = {index}
              maxWidth="265px"
            />
          ))}
        </Carousel>
      </Section>
      <QRScanner
        accessPass={accesPass?.access_pass || ""}
        titleProgram={accesPass?.program_name || ""}
        openQR={openQR}
        onClose={closeQrScanner}
        redirectID={redirectID}

      />
      {/* Section 2 */}
      {accommodationData && (
        <Section id="section-3" className="home-padding">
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
      <Section id="section-4" className="home-padding">
        <Gap height="1.3rem" />
        <ContentWrapper>
          <p className="body-02 title">
            {souvenirEligible ? "Souvenir" : "Survey"}
          </p>
          <p className="body-02">
            {souvenirEligible ? t("home.souvenir-sub") : t("home.survey-sub")}{" "}
          </p>
        </ContentWrapper>
        <Gap height="1rem" />

        <CardTitleDate souvenirEligible={souvenirEligible} data={souvenir} />
      </Section>

      <Section id="section-5">
        <Gap height="1.3rem" />
        <ContentWrapper className="home-padding">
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

      <Section id="section-6" $isFooter>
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
