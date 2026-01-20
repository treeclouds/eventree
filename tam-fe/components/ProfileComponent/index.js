import React, { useState, useEffect } from "react";
import {
  Wrapper,
  Section,
  HeaderFaq,
  PaperCard,
  Avatar,
  ProfileCardWrapper,
  ProfileSettingItem,
  StyledDrawer,
  InputLayout,
  RadioLanguage,
  DrawerFooter,
  MealIcons,
} from "./element";
import Gap from "../Gap";
import Radio from '@mui/material/Radio';
import { useTranslation } from "next-i18next";
import { useRouter } from "next/router";
import Button from "@/components/Button";
import { fetchUserProfile } from "@/services/api";
import Cookies from "universal-cookie";
import { WarningLogout } from "..";
import Skeleton from "@mui/material/Skeleton";
import Image from "next/image";
const NeedHelpComponent = () => {
  const cookies = new Cookies();
  const [activeDrawer, setActiveDrawer] = useState(null);
  const [profileData, setProfileData] = useState(null);
  const [error, setError] = useState(null);
  const [loading, setLoading] = useState(true);
  const { t } = useTranslation("common");
  const [logoutWarning, setLogoutWarning] = useState(false);
  const router = useRouter();
  const { locale, pathname, asPath, query } = router;
  const [selectedValue, setSelectedValue] = useState(
    cookies.get("NEXT_LOCALE") || locale || "id"
  );
  useEffect(() => {
    const getProfileData = async () => {
      try {
        const result = await fetchUserProfile();
        if (result) {
          setProfileData(result);
          setError(null);
          setLoading(false);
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

    getProfileData();
  }, []);
  
  /* =========================
  * SRC Icon Meal Preference
  ========================= */
  const items = [
  {
    id: 1,
    type: "NON-VEGAN",
    icons: ["/icons/cornet.svg", "/icons/fish.svg", "/icons/egg.svg"],
  },
  {
    id: 2,
    type: "VEGAN",
    icons: [
      "/icons/leaf.svg",
      "/icons/cornet-dark.svg",
      "/icons/fish-dark.svg",
      "/icons/egg-dark.svg",
    ],
  },
  ];

  const displayValue = (value) => value || "";

  const handleLanguageChange = () => {
    const selectedLocale = selectedValue;
    cookies.set("NEXT_LOCALE", selectedLocale, { path: "/" });

    router.push({ pathname, query }, asPath, { locale: selectedLocale });
    toggleDrawer("drawer3");
  };

  const handleChange = (event) => {
    setSelectedValue(event.target.value);
  };

  const toggleDrawer = (drawerId) => {
    setActiveDrawer((prevDrawer) =>
      prevDrawer === drawerId ? null : drawerId
    );
  };
  const handleCancelLogout = () => {
    setLogoutWarning(false);
  };
  return (
    <>
      {logoutWarning && <WarningLogout handleCancel={handleCancelLogout} />}

      <Wrapper>
        <Gap height="1rem" />
        <Section id="section-1">
          <HeaderFaq href="home">
            <img src="/icons/right-arrow.svg" alt="Logo" />
            <p className="body-01 mx-auto">{t("profile.settings")}</p>
          </HeaderFaq>
          <p className="title-main py-3">{t("profile.personalize")}</p>

          <ProfileCardWrapper className="my-3">
            <PaperCard
              className="item-1 grid-col-3 justify-content-between align-items-center flex-direction-row gap-1 p-3"
              onClick={() => toggleDrawer("drawer1")}
            >
              <Avatar>
                {profileData?.user?.fullname?.substring(0, 2) || "NA"}
              </Avatar>
              {loading ? (
                <div>
                  <Skeleton animation="wave" />
                  <Skeleton animation="wave" />
                  <Skeleton animation="wave" />
                  <Skeleton animation="wave" />
                </div>
              ) : (
                <>
                  <div>
                    <p className="body-01 semibold color-textSubtle pb-2">
                      {displayValue(profileData?.user?.fullname)}
                    </p>
                    <p className="body-02 dim pb-1">
                      {displayValue(profileData?.user?.email)}
                    </p>
                    <p className="body-02 dim pb-1">
                      {displayValue(profileData?.user?.phone)}
                    </p>
                    <p className="body-02 dim">
                      {displayValue(profileData?.user?.company_name)}
                    </p>
                  </div>
                  <img
                    className="mx-auto"
                    src="/icons/chevron-right.svg"
                    alt="Logo"
                  />
                </>
              )}
            </PaperCard>
            {/* {profileData?.spouse && ( */}
              <PaperCard
                className="item-2 p-3"
                onClick={profileData?.user?.is_eligible_spouse ? () => toggleDrawer("drawer2") : undefined}
              >
                <div className="d-flex justify-content-between mb-3">
                  <img src="/icons/heel.svg" alt="heel" />
                  <img src="/icons/chevron-right.svg" alt="heel" />
                </div>
                <p className="color-textSubtle mb-1">{t("profile.spouse")}</p>
                <p className="metadata-01 color-brandPrimaryBold">
                  {loading ? (
                    <Skeleton animation="wave" />
                  ) : profileData?.spouse ? (
                    displayValue(profileData.spouse.fullname)
                  ) : (
                    t("profile.noSpouse")
                  )}
                </p>

              </PaperCard>
            {/* )} */}

          
            <PaperCard className="item-3 p-3">
              <MealIcons className="d-flex mb-3">
                {items
                  .find((item) => item.type === profileData?.user?.meal_preferences)
                  ?.icons.map((icon, index) => (
                    <img
                      src={icon}
                      alt="meal-icon"
                      style={{marginRight : '8px'}}
                    />
                  ))}
              </MealIcons>
              <p className="color-textSubtle mb-1">
                {t("profile.mealpreference")}
              </p>
              <p className="metadata-01 color-brandPrimaryBold">
                {loading ? (
                  <Skeleton animation="wave" />
                ) : (
                  displayValue(profileData?.user?.meal_preferences)
                )}
              </p>
            </PaperCard>
          </ProfileCardWrapper>
          <div>
            <ProfileSettingItem
              className="d-flex justify-content-between"
              onClick={() => toggleDrawer("drawer3")}
            >
              <p className="color-textSubtle">{t("profile.language")}</p>
              <div className="d-flex">
                <p className="color-textSubtle semibold mr-3">
                  {cookies.get("NEXT_LOCALE") === "id"
                    ? "Indonesia"
                    : "English"}
                </p>
                <img src="/icons/chevron-right.svg" alt="chevron-right" />
              </div>
            </ProfileSettingItem>
            <ProfileSettingItem
              className="d-flex justify-content-between"
              onClick={() => setLogoutWarning(true)}
            >
              <p className="color-alert">{t("profile.logout")}</p>
              <img src="/icons/chevron-right.svg" alt="chevron-right" />
            </ProfileSettingItem>
          </div>
        </Section>

        <StyledDrawer
          anchor="bottom"
          open={activeDrawer === "drawer1"}
          onClose={() => toggleDrawer("drawer1")}
        >
          <div style={{ padding: "20px" }}>
            <p className="body-01" style={{ textAlign: "center" }}>
              {t("profile.personalinfo")}
            </p>
            <Gap height="1rem" />
            <p
              className="heading-01"
              style={{ textAlign: "left", fontWeight: 300 }}
            >
              {t("profile.personaldetail")}
            </p>
            <Gap height="1.5rem" />
            <InputLayout>
              <label>{t("profile.name")}</label>
              <input
                type="text"
                id="fname"
                name="fname"
                placeholder={displayValue(profileData?.user?.fullname)}
              />
            </InputLayout>
            <Gap height="1.5rem" />
            <InputLayout>
              <label>{t("profile.email")}</label>
              <input
                type="text"
                id="fname"
                name="email"
                placeholder={displayValue(profileData?.user?.email)}
              />
            </InputLayout>
            <Gap height="1.5rem" />
            <InputLayout>
              <label>{t("profile.phone")}</label>
              <input
                type="text"
                id="fname"
                name="phone"
                placeholder={displayValue(profileData?.user?.phone)}
              />
            </InputLayout>
            <Gap height="1.5rem" />
            <InputLayout>
              <label>{t("profile.company")}</label>
              <input
                type="text"
                id="fname"
                name="fname"
                placeholder={displayValue(profileData?.user?.company_name)}
              />
            </InputLayout>
            <Gap height="1.5rem" />
          </div>
        </StyledDrawer>

        <StyledDrawer
          anchor="bottom"
          open={activeDrawer === "drawer2"}
          onClose={() => toggleDrawer("drawer2")}
        >
          <div style={{ padding: "20px" }}>
            <p className="body-01" style={{ textAlign: "center" }}>
              {t("profile.spouse")}
            </p>
            <Gap height="1rem" />
            <p
              className="heading-01"
              style={{ textAlign: "left", fontWeight: 300 }}
            >
              {t("profile.spousedetail")}
            </p>
            <Gap height="1.5rem" />
            <InputLayout>
              <label>{t("profile.name")}</label>
              <input
                type="text"
                id="fname"
                readOnly
                name="fname"
                placeholder={displayValue(profileData?.spouse?.fullname)}
              />
            </InputLayout>
            <Gap height="1.5rem" />
            <InputLayout>
              <label>{t("profile.email")}</label>
              <input
                type="text"
                id="fname"
                readOnly
                name="email"
                placeholder={displayValue(profileData?.spouse?.email)}
              />
            </InputLayout>
            <Gap height="1.5rem" />
            <InputLayout>
              <label>{t("profile.phone")}</label>
              <input
                type="text"
                id="fname"
                name="phone"
                readOnly
                placeholder={displayValue(profileData?.spouse?.phone)}
              />
            </InputLayout>
            <Gap height="1.5rem" />
          </div>
        </StyledDrawer>

        <StyledDrawer
          anchor="bottom"
          open={activeDrawer === "drawer3"}
          onClose={() => toggleDrawer("drawer3")}
        >
          <div style={{ padding: "20px" }}>
            <p className="body-01" style={{ textAlign: "center" }}>
              {t("profile.selectlang")}
            </p>
            <Gap height="1.5rem" />
            <RadioLanguage onClick={() => setSelectedValue("id")}>
              <p>Bahasa Indonesia</p>
              <Radio
                checked={selectedValue === "id"}
                onChange={handleChange}
                value="id"
                name="radio-buttons"
                inputProps={{ "aria-label": "B" }}
              />
            </RadioLanguage>
            <RadioLanguage onClick={() => setSelectedValue("en")}>
              <p>English</p>
              <Radio
                checked={selectedValue === "en"}
                onChange={handleChange}
                value="en"
                name="radio-buttons"
                inputProps={{ "aria-label": "A" }}
              />
            </RadioLanguage>

          </div>
          <DrawerFooter>
            <Button
              className="button-primary-brandPrimaryBold"
              onClick={handleLanguageChange}
            >
              {t("profile.confirm")}
            </Button>
          </DrawerFooter>
        </StyledDrawer>
        {error && <p style={{ color: "red" }}>{error}</p>}
      </Wrapper>
    </>
  );
};

export default NeedHelpComponent;
