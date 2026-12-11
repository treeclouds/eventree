import React, { useEffect, useState } from "react";
import {
  Wrapper,
  Section,
  HeaderFaq,
  PaperCard,
  Avatar,
  ProfileCardWrapper,
  StyledDrawer,
  InputLayout,
  RadioLanguage,
  DrawerFooter,
  Divider,
  RadioSpouse,
} from "./element";
import Gap from "../Gap";
import Radio from '@mui/material/Radio';
import { useTranslation } from "next-i18next";
import { useRouter } from "next/router";
import Button from "@/components/Button";
import WarningSpouse from "../WarningSpouse";
import Cookies from "universal-cookie";
import { fetchUserProfile, inviteSpouse, updateSpouseConfirmation } from "@/services/api";

const SpouseComponent = () => {
  const [activeDrawer, setActiveDrawer] = useState(null);
  const [selectedValue, setSelectedValue] = React.useState("id");
  const [selectedAttend, setSelectedAttend] = React.useState("attend");
  const [isLoading, setIsLoading] = useState(false);
  const [loading, setLoading] = useState(true);
  const { t } = useTranslation("common");
  const [attendMessage, setAttendMessage] = useState(false);

  const router = useRouter();
  const { locale, pathname, asPath, query } = router;
  const cookie = new Cookies();
  // localStorage may be empty (first visit, cleared storage): don't crash.
  const result = JSON.parse(localStorage.getItem("user") || "null");
  const spouseData = result?.spouse; //ga ku hapus karena terpakai buat display

  useEffect(() => {
    const handleUserRedirect = async () => {
      try {
        // Fetch user profile
        const userData = await fetchUserProfile();

        // Only update localStorage if we get valid user data
        if (userData && userData.user && !userData.error) {
          localStorage.setItem("user", JSON.stringify(userData));
          console.log("user", userData);
        }
        
        // Only proceed with redirection if we have valid user data
        if (userData?.user) {
          const { meal_preferences, is_eligible_spouse, confirmation_spouse } = userData.user;
          if (meal_preferences !== null && confirmation_spouse !== null) {
            router.push("/home");
          } else if (is_eligible_spouse) {
            setLoading(false);
          } else if (!is_eligible_spouse && meal_preferences === null) {
            router.push("/mealplan");
          }
        }
      } catch (error) {
        console.error("Error fetching user profile:", error);
        // Optional: Handle errors appropriately, such as redirecting to an error page or login
      }
    };

    handleUserRedirect();
  }, [spouseData, router]);

  const displayValue = (value) => value || "NA";

  const handleLanguageChange = () => {
    const selectedLocale = selectedValue;
    cookie.set("NEXT_LOCALE", selectedLocale, { path: "/" });
    router.push({ pathname, query }, asPath, { locale: selectedLocale });
    toggleDrawer("drawer3");
  };

  const handleChange = (event) => {
    setSelectedValue(event.target.value);
  };

  const handleChangeSpouse = (event) => {
    setSelectedValue(event.target.value);
  };

  const toggleDrawer = (drawerId) => {
    setActiveDrawer((prevDrawer) =>
      prevDrawer === drawerId ? null : drawerId
    );
  };

  const handleWarningOpen = () => {
    setAttendMessage(true);
  };
  const handleWarningClose = () => {
    setAttendMessage(false);
  };

  const handleSendInvitation = async () => {
    try {
      setIsLoading(true);
      const confirmationSpouse = selectedAttend === "attend" ? "Yes" : "No";
      await updateSpouseConfirmation(spouseData?.id, confirmationSpouse);
      if (selectedAttend === "attend") {
        await inviteSpouse(spouseData?.id);
        setAttendMessage(true);
      } else {
        router.push("/mealplan");
      }
    } catch (error) {
      console.error("Error processing spouse confirmation:", error);
      alert(error?.message || "Failed to save the spouse confirmation. Please try again.");
    } finally {
      setIsLoading(false);
    }
  };
  const handleWhatapp = () => {
    const phoneNumber = "+6281906601922"; // Replace with the target phone number
    const message = encodeURIComponent("Hello! I would like to chat with you.");
    const whatsappUrl = `https://wa.me/${phoneNumber}?text=${message}`;

    router.push(whatsappUrl);
  };

  let currentLanguage = cookie.get("NEXT_LOCALE");

  if (loading) {
    return <div>Loading...</div>;
  }
  return (
    <Wrapper>
      <Gap height="1rem" />
      <Section id="section-1">
        <HeaderFaq>
          <p className="body-01 mx-auto">{t("spouse.spouse-confirmation")}</p>
          <div className="d-flex">
            <p className="mr-1">{currentLanguage === "id" ? "ID" : "EN"}</p>
            <img
              src="/icons/chevron-down.svg"
              alt="Logo"
              onClick={() => toggleDrawer("drawerLanguage")}
            />
          </div>
        </HeaderFaq>
        <p className="title-main py-3">{t("spouse.spouse-invitation")}</p>
        <p className="body-01 mb-4">{t("spouse.attend")}</p>
        <ProfileCardWrapper className="my-3">
          <PaperCard
            className="item-1 gap-1 p-3"
            onClick={() => toggleDrawer("drawer1")}
          >
            <div className="d-flex justify-content-between align-items-center">
              <p className="body-01 mb-4">{t("spouse.registered-spouse")}</p>
              <img
                className="ml-auto"
                src="/icons/chevron-right.svg"
                alt="Logo"
              />
            </div>
            <div className="grid-col-2 justify-content-between align-items-center flex-direction-row">
              <Avatar>{spouseData?.fullname?.substring(0, 2) || "NA"}</Avatar>
              <div>
                <p className="body-01 bold pb-2">
                  {displayValue(spouseData?.fullname)}
                </p>
                <p className="body-02 pb-1">
                  {displayValue(spouseData?.email)}
                </p>
                <p className="body-02 pb-1">
                  {displayValue(spouseData?.phone)}
                </p>
              </div>
            </div>
          </PaperCard>
        </ProfileCardWrapper>
        <PaperCard className="gap-1 p-3">
          <RadioSpouse onClick={() => setSelectedAttend("attend")}>
            <p className={selectedAttend === "attend" ? "active" : ""}>
              {t("spouse.yes")}
            </p>
            <Radio
              checked={selectedAttend === "attend"}
              onChange={handleChangeSpouse}
              value="attend"
              name="radio-buttons"
              inputProps={{ "aria-label": "A" }}
            />
          </RadioSpouse>
          <Divider />
          <RadioSpouse onClick={() => setSelectedAttend("not_attend")}>
            <p className={selectedAttend === "attend" ? "" : "active"}>
              {t("spouse.no")}
            </p>
            <Radio
              checked={selectedAttend === "not_attend"}
              onChange={handleChangeSpouse}
              value="not_attend"
              name="radio-buttons"
              inputProps={{ "aria-label": "B" }}
            />
          </RadioSpouse>
        </PaperCard>
        <PaperCard className="spouse-footer">
          <Button
            className="button-primary-brandPrimaryBold"
            onClick={handleSendInvitation}
            disabled={isLoading}
          >
            {isLoading
              ? "Sending..."
              : selectedAttend === "attend"
              ? t("spouse.send-invitation")
              : t("spouse.continue")}
          </Button>
        </PaperCard>
      </Section>

      <StyledDrawer
        anchor="bottom"
        open={activeDrawer === "drawer1"}
        onClose={() => toggleDrawer("drawer1")}
      >
        <div style={{ padding: "20px" }}>
          <p className="body-01" style={{ textAlign: "center" }}>
            {t("spouse.personal")}
          </p>
          <Gap height="1rem" />
          <p
            className="heading-01"
            style={{ textAlign: "left", fontWeight: 300 }}
          >
            {t("spouse.review")}
          </p>
          <Gap height="1.5rem" />
          <InputLayout>
            <label>{t("spouse.fullname")}</label>
            <input
              type="text"
              id="fname"
              name="fname"
              placeholder="Place full name here"
              value={spouseData?.fullname}
              readOnly
            />
          </InputLayout>
          <Gap height="1.5rem" />
          <InputLayout>
            <label>{t("spouse.email")}</label>
            <input
              type="text"
              id="fname"
              name="email"
              placeholder="Place email here"
              value={spouseData?.email}
              readOnly
            />
          </InputLayout>
          <Gap height="1.5rem" />
          <InputLayout>
            <label>{t("spouse.phone")}</label>
            <input
              type="text"
              id="fname"
              name="phone"
              value={spouseData?.phone}
              placeholder="place phone number here"
              readOnly
            />
          </InputLayout>
          <Gap height="1.5rem" />
          <div className="d-flex flex-direction-column justify-content-center align-items-center">
            <p className="pb-2">{t("spouse.not-match")}</p>
            <div
              className="d-flex"
              onClick={() => toggleDrawer("drawerContact")}
            >
              <img className="mr-2" src="/icons/call-blue.svg" alt="Logo" />
              <p className="color-brandPrimaryBold">{t("spouse.contact-us")}</p>
            </div>
          </div>
        </div>
      </StyledDrawer>

      <StyledDrawer
        anchor="bottom"
        open={activeDrawer === "drawerLanguage"}
        onClose={() => toggleDrawer("drawerLanguage")}
      >
        <div style={{ padding: "20px" }}>
          <p className="body-01" style={{ textAlign: "center" }}>
            {t("spouse.select-language")}
          </p>
          <Gap height="1.5rem" />
          <RadioLanguage className="p-0" onClick={() => setSelectedValue("en")}>
            <p>English</p>
            <Radio
              checked={selectedValue === "en"}
              onChange={handleChange}
              value="en"
              name="radio-buttons"
              inputProps={{ "aria-label": "A" }}
            />
          </RadioLanguage>
          <RadioLanguage className="p-0" onClick={() => setSelectedValue("id")}>
            <p>Bahasa Indonesia</p>
            <Radio
              checked={selectedValue === "id"}
              onChange={handleChange}
              value="id"
              name="radio-buttons"
              inputProps={{ "aria-label": "B" }}
            />
          </RadioLanguage>
        </div>
        <DrawerFooter>
          <Button
            className="button-primary-brandPrimaryBold"
            onClick={handleLanguageChange}
          >
            {t("spouse.confirm")}
          </Button>
        </DrawerFooter>
      </StyledDrawer>

      <StyledDrawer
        anchor="bottom"
        open={activeDrawer === "drawerContact"}
        onClose={() => toggleDrawer("drawerContact")}
      >
        <div style={{ padding: "20px" }}>
          <p className="body-01" style={{ textAlign: "center" }}>
            {t("spouse.needhelp")}
          </p>
          <Gap height="1rem" />
          <p className="heading-01" style={{ textAlign: "left" }}>
            {t("spouse.callus")}
          </p>
          <Gap height="1rem" />
          <a href={`tel:+6281906601922`}>
            <div className="content-pic">
              <div className="flex-inline gap-1">
                <img src={"/icons/phone.svg"} alt="phone" />
                <p>{t("spouse.pic")}</p>
              </div>
              <img src={"/icons/chevron-right.svg"} alt="phone" />
            </div>
          </a>
          <Gap height="1rem" />

          <div className="content-pic" onClick={handleWhatapp}>
            <div className="flex-inline gap-1">
              <img src={"/icons/whatsapp.svg"} alt="phone" />
              <p>WhatsApp PIC</p>
            </div>
            <img src={"/icons/chevron-right.svg"} alt="phone" />
          </div>
        </div>
      </StyledDrawer>

      {attendMessage && (
        <WarningSpouse
          spouseEmail={spouseData?.email}
          spousePhone={spouseData?.phone}
          handleCancel={handleWarningClose}
          attend={selectedAttend == "attend" ? true : false}
        />
      )}
    </Wrapper>
  );
};

export default SpouseComponent;
