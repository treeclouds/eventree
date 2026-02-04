import React, { useEffect, useState, useRef, useCallback, useMemo } from "react";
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
  fetchUserProfile,
  fetchProgress,
} from "@/services/api";
import { useRouter } from "next/router";
import moment from "moment";
import QRScanner from "../QRCodeScan";
import Slider from "react-slick";
import Dialog from '@mui/material/Dialog';
import DialogContent from '@mui/material/DialogContent';


const HomeComponent = () => {
  const [buttonText, setButtonText] = useState("See More");
  const [showArrowDown, setShowArrowDown] = useState(true);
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
  const [showMobileDialog, setShowMobileDialog] = useState(false);
  const [isMobile, setIsMobile] = useState(false);
  const [activeSectionIndex, setActiveSectionIndex] = useState(0);

  useEffect(() => {
      const checkDevice = () => {
        const mobile = window.innerWidth <= 768;
        setIsMobile(mobile);

        if (!mobile) {
          setShowMobileDialog(true);
        }
      };

      checkDevice();
      window.addEventListener("resize", checkDevice);

      return () => window.removeEventListener("resize", checkDevice);
  }, []);


  const handleCloseMobileDialog = () => {
    setShowMobileDialog(false);
  };


  const getNearestProgramId = (programs) => {
    if (!programs || programs.length === 0) return null; 
    const today = moment(); 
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
    const userPanitia = user?.user?.type === "PANITIA";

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
    const [hours, minutes] = timeString.split(":").map(Number);
    const now = new Date();
    now.setHours(hours, minutes, 0, 0);
    return now;
  }

  function parseDateTime(dateString, timeString) {
    const [day, monthName, year] = dateString.split(" ").slice(1);
    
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

    const [hours, minutes] = timeString.split(":").map(Number);
    const date = new Date(year, month, day, hours, minutes);

    return date;
  }

  useEffect(() => {
    const getMyProgramList = async () => {
      try {
        const result = await fetchMyProgramList();
        if (result) {
          const nearestProgramId = getNearestProgramId(result);
          const today = moment();

          setLatestIdProgram(nearestProgramId);

          const currentDateTime = new Date();
          const sortedPrograms = result
            ?.map((program) => {
              const [start, end] = program.time.split(" - ");
              const startDateTime = parseDateTime(program.date, start);
              const endDateTime = parseDateTime(program.date, end);
              return { ...program, startDateTime, endDateTime };
            })
            .sort((a, b) => a.startDateTime - b.startDateTime);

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
          setRedirectID(ongoingPrograms[0]?.program_id);
          setWelcomeText(
            ongoingPrograms?.[0] 
              ? `${ongoingPrograms[0]?.program_name} ${t("home.starts-at")} ${ongoingPrograms[0]?.time}`
              : t("feedback.thankYou")
          );
          setMyProgramData(reorderedPrograms);
          setError(null);
        } else {
          setError("Unable to fetch profile data");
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

  // Menggunakan useMemo untuk menentukan sectionIds berdasarkan kondisi accommodationData
  const sectionIds = useMemo(() => {
    const ids = ['section-1', 'section-2', 'section-3', 'section-5', 'section-6'];
    if (accommodationData && accommodationData.length > 0) {
      // Sisipkan section-4 (accommodation) setelah section-3 (survey/souvenir)
      ids.splice(3, 0, 'section-4');
    }
    return ids;
  }, [accommodationData]);

  // Mengatur Intersection Observer untuk semua section
  useEffect(() => {
    if (!wrapperRef.current) return;

    const sections = sectionIds
      .map(id => document.getElementById(id))
      .filter(section => section !== null);

    if (sections.length === 0) return;

    const observers = [];
    
    // Untuk setiap section, buat observer
    sections.forEach((section, index) => {
      const observer = new IntersectionObserver((entries) => {
        entries.forEach(entry => {
          if (entry.isIntersecting) {
            setActiveSectionIndex(index);
          }
        });
      }, {
        root: wrapperRef.current,
        threshold: 0.1, // 10% dari section terlihat
        rootMargin: '0px 0px -80% 0px' // Section dianggap aktif ketika 20% atasnya terlihat
      });

      observer.observe(section);
      observers.push(observer);
    });

    // Observer khusus untuk section terakhir untuk mengubah tombol
    const lastSection = sections[sections.length - 1];
    const lastObserver = new IntersectionObserver((entries) => {
      entries.forEach(entry => {
        if (entry.isIntersecting) {
          setButtonText("Back to top");
          setShowArrowDown(false);
        } else {
          // Hanya ubah ke "See More" jika tidak di paling atas
          const wrapper = wrapperRef.current;
          if (wrapper && wrapper.scrollTop > 100) {
            setButtonText("See More");
            setShowArrowDown(true);
          }
        }
      });
    }, {
      root: wrapperRef.current,
      threshold: 0.5,
    });

    if (lastSection) {
      lastObserver.observe(lastSection);
      observers.push(lastObserver);
    }

    // Cleanup observers
    return () => {
      observers.forEach(observer => observer.disconnect());
    };
  }, [sectionIds]);

  // Handle scroll untuk update button state
  useEffect(() => {
    const handleScroll = () => {
      if (!wrapperRef.current) return;

      const scrollTop = wrapperRef.current.scrollTop;
      
      // Reset ke "See More" ketika scroll di atas
      if (scrollTop < 100 && buttonText !== "See More") {
        setButtonText("See More");
        setShowArrowDown(true);
        setActiveSectionIndex(0);
      }
    };

    const wrapperElement = wrapperRef.current;
    
    if (wrapperElement) {
      wrapperElement.addEventListener("scroll", handleScroll, { passive: true });
    }

    return () => {
      if (wrapperElement) {
        wrapperElement.removeEventListener("scroll", handleScroll);
      }
    };
  }, [buttonText]);

  const handleClick = useCallback(() => {
    if (!wrapperRef.current) return;

    // Jika button text adalah "Back to top," scroll kembali ke atas
    if (buttonText === "Back to top") {
      wrapperRef.current.scrollTo({ top: 0, behavior: "smooth" });
      setButtonText("See More");
      setShowArrowDown(true);
      setActiveSectionIndex(0);
      return;
    }

    // Jika button text adalah "See More," scroll ke section berikutnya
    const sections = sectionIds
      .map(id => document.getElementById(id))
      .filter(section => section !== null);

    if (sections.length === 0) return;

    // Scroll ke section berikutnya
    const nextIndex = activeSectionIndex + 1;
    
    if (nextIndex < sections.length) {
      // Pastikan section berikutnya muncul di bagian atas viewport
      sections[nextIndex].scrollIntoView({ 
        behavior: "smooth", 
        block: "start"
      });
      
      // Update active section index
      setActiveSectionIndex(nextIndex);
      
      // Jika ini adalah section terakhir, ubah tombol
      if (nextIndex === sections.length - 1) {
        setTimeout(() => {
          setButtonText("Back to top");
          setShowArrowDown(false);
        }, 300);
      }
    }
  }, [buttonText, sectionIds, activeSectionIndex]);

  const [openQR, setOpenQR] = useState(false);
  const openQRScanner = () => {
    setOpenQR(true);
  };
  
  const closeQrScanner = () => {
    setOpenQR(false);
  };

  const settings = {
    dots: false,
    infinite: false,
    speed: 500,
    swipeToSlide: true,
    slidesToShow: 1,
    slidesToScroll: 1,
    centerMode: false,
    focusOnSelect: true,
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
          <div className="card-content">
            <div className="profile-info">
              <p className="profile-name">
                {user?.user?.fullname}
              </p>
              <p className="profile-company">
                {user?.user?.company_name}
              </p>
            </div>

            <button className="checkin-button" onClick={openQRScanner}>
              <div className="checkin-center">
                <span className="scan-icon">
                  <Image
                    src="/icons/scan.svg"
                    alt="scan"
                    width={20}
                    height={20}
                  />
                </span>

                <span className="checkin-text">Check in</span>

                <Image
                    src="/icons/arrow-right.svg"
                    alt="scan"
                    width={18}
                    height={18}
                  />
              </div>
            </button>

          </div>
        </CardProfile>

      </Section>
      
      <ShowMoreButton 
        onClick={handleClick}
      >
        {buttonText}&nbsp;
        {showArrowDown ? (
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

      {/* Section 2: Program */}
      <Section id="section-2">
        <Gap height="1.3rem" />
        <ContentWrapper className="home-padding">
          <p className="body-02 title">Program</p>
          <p className="body-02 desctiption">{t("home.program-sub")}</p>
        </ContentWrapper>
        <Gap height="1rem" />
        <Carousel marginRight="-5.25%">
          {myProgramData?.map((val, index) => (
            <Card
              allowAccess={allowAccess}
              data={val}
              key={"program_" + index}
              indexData={index}
              maxWidth="300px"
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

      {/* Section 4: Accommodation (Conditional) */}
      {accommodationData && accommodationData.length > 0 && (
        <Section id="section-3" className="home-padding">
          <Gap height="1.3rem" />
          <ContentWrapper>
            <p className="body-02 title">{t("accommodation.accommodation")}</p>
            <p className="body-02 desctiption">{t("home.accommodation-sub")}</p>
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

      {/* Section 3: Survey/Souvenir */}
      <Section id="section-4" className="home-padding">
        <Gap height="1.3rem" />
        <ContentWrapper>
          <p className="body-02 title">
            {souvenirEligible ? "Souvenir" : "Survey"}
          </p>
          <p className="body-02 desctiption">
            {souvenirEligible ? t("home.souvenir-sub") : t("home.survey-sub")}{" "}
          </p>
        </ContentWrapper>
        <Gap height="1rem" />
        <CardTitleDate souvenirEligible={souvenirEligible} data={souvenir} />
      </Section>

      {/* Section 5: Others */}
      <Section id="section-5">
        <Gap height="1.3rem" />
        <ContentWrapper className="home-padding">
          <p className="body-02 title">{t("others")}</p>
          <p className="body-02 desctiption">{t("home.others-sub")}</p>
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

      {/* Section 6: Footer */}
      <Section id="section-6" $isFooter>
        <Gap height="1.3rem" />
        <ContentWrapper>
          <EndScrollMessage>{t("home.footer-text")}</EndScrollMessage>
        </ContentWrapper>
      </Section>

      <Gap height={isMobile ? "8rem" : "5rem"} />

      <Dialog
        open={showMobileDialog}
        onClose={handleCloseMobileDialog}
        maxWidth="xs"
        fullWidth
        PaperProps={{
          sx: {
            borderRadius: "14px",
            textAlign: "center",
            overflow: "hidden",
          },
        }}
      >
        <DialogContent sx={{ padding: '32px 24px 28px' }}>
          <h2
            style={{
              marginBottom: '16px',
              fontWeight: 700,
              fontSize: '22px',
              color: '#000',
            }}
          >
            {t("mobile-dialog.title")}
          </h2>
          <div
            style={{
              fontSize: '15px',
              lineHeight: '1.5',
              color: '#4F4F4F',
            }}
          >
            <p style={{ marginBottom: '16px' }}>
              {t("mobile-dialog.description1")}
            </p>

            <p style={{ margin: 0 }}>
              {t("mobile-dialog.description2")}
            </p>
          </div>
        </DialogContent>
        <div
          style={{
            width: '100%',
            height: '1px',
            backgroundColor: '#E5E5E5',
          }}
        />
      <div
        style={{
          padding: "18px",
          cursor: "pointer",
          fontSize: "18px",
          fontWeight: 400,
          color: "#7F7F7F",
          backgroundColor: "#fff",
        }}
        onClick={handleCloseMobileDialog}
      >
        {t("mobile-dialog.confirm")}
      </div>
    </Dialog>

    </Wrapper>
  );
};

export default HomeComponent;