import React, { useState } from "react";
import { useRouter } from "next/router";
import Image from "next/image";
import { useTranslation } from "next-i18next";
import Cookies from "universal-cookie";

// Assets
import LogoSvg from "@/assets/logo.svg";
import CloseIcon from "@/public/icons/close";

// Components
import {
  CustomButton,
  Footer,
  Gap,
  Header2,
  LanguageSwitcher,
} from "..";
import Button from "../Button";
import LoadingComponent from "../LoadingComponent";

// Styles
import {
  Wrapper,
  SelectionWrapper,
  ButtonWrapper,
  PageContainer,
  RadioLanguage,
  StyledDrawer,
  LoadingText,
  Logo,
  HeaderMealPlan,
  DrawerFooter,
} from "./element";

// UI Libs
import Radio from "@mui/material/Radio";

// Utils & Services
import { colors } from "@/utils/colors";
import { updateMealPreference } from "../../services/api";

const MealPlan = () => {
  const { t } = useTranslation("common");
  const router = useRouter();
  const cookie = new Cookies();

  /* =========================
   * STATE
   ========================= */
  const [activeDrawer, setActiveDrawer] = useState(null);
  const [selected, setSelected] = useState(null);
  const [loading, setLoading] = useState(false);

  const currentLanguage = cookie.get("NEXT_LOCALE");
  const [selectedValue, setSelectedValue] = useState(currentLanguage);


  /* =========================
   * DATA
   ========================= */
  const items = [
    {
      id: 1,
      type: "non-vegan",
      icons: ["/icons/cornet.svg", "/icons/fish.svg", "/icons/egg.svg"],
      label: t("meal.nonVegan.label"),
      description: t("meal.description"),
    },
    {
      id: 2,
      type: "vegan",
      icons: [
        "/icons/leaf.svg",
        "/icons/cornet-dark.svg",
        "/icons/fish-dark.svg",
        "/icons/egg-dark.svg",
      ],
      label: t("meal.vegan.label"),
      description: t("meal.description"),
    },
  ];

  const selectedItem = items.find((item) => item.id === selected);

  /* =========================
   * HANDLERS
   ========================= */
  const toggleDrawer = (drawerId) => {
    setActiveDrawer((prev) => (prev === drawerId ? null : drawerId));
  };

  const handleClick = async () => {
    toggleDrawer("drawerConfirm");
  };

  const handleConfirmInPopup =  async() => {
    toggleDrawer("drawerConfirm");
    setLoading(true);
    /**
     * On Click Confirmation
     */
    try {
      const selectedItem = items.find(item => item.id === selected);
      if (selectedItem) {
        await updateMealPreference(selectedItem.label.toUpperCase());
      }
      await router.push("/home");
    } catch (error) {
      // Stay on the page: the preference was not saved.
      console.error("Error:", error);
      alert(error?.message || "Failed to save your meal preference. Please try again.");
    } finally {
      setLoading(false);
    }
  };

  const handleLanguageChange = () => {
    cookie.set("NEXT_LOCALE", selectedValue, { path: "/" });
    router.push(
      { pathname: router.pathname, query: router.query },
      router.asPath,
      { locale: selectedValue }
    );
    toggleDrawer("drawerLanguage");
  };

  /* =========================
   * RENDER
   ========================= */
  if (loading) {
    return (
      <PageContainer>
        <Wrapper
          style={{
            display: "flex",
            flexDirection: "column",
            alignItems: "center",
            justifyContent: "center",
          }}
        >
          <Logo>
            <Image
              src={LogoSvg}
              alt="Company Logo"
              width={120}
              height={120}
              priority
            />
          </Logo>

          <LoadingComponent type="hashloader" size={50} color="#ff5733" />

          <LoadingText>
            <h2>One moment please,</h2>
            <p>Saving your preferences</p>
          </LoadingText>
        </Wrapper>
      </PageContainer>
    );
  }

  return (
    <>
      <PageContainer>
        <Wrapper>
          {/* HEADER */}
          <HeaderMealPlan>
            <p className="body-01 mx-auto">{t("mealplan.header")}</p>

            <div className="d-flex">
              <p className="mr-1">
                {currentLanguage === "id" ? "ID" : "EN"}
              </p>
              <img
                src="/icons/chevron-down.svg"
                alt="Language"
                onClick={() => toggleDrawer("drawerLanguage")}
              />
            </div>
          </HeaderMealPlan>

          <Gap height="1rem" />

          <p className="title-main">{t("mealplan.description")}</p>

          <Gap height="1.5rem" />

          {/* SELECTION */}
          <SelectionWrapper>
            {items.map((item) => (
              <div
                key={item.id}
                className={`item ${selected === item.id ? "selected" : ""}`}
                onClick={() => setSelected(item.id)}
                style={{
                  position: "relative",
                  padding: "20px",
                  borderRadius: "16px",
                  border:
                    selected === item.id
                      ? "2px solid #007bff"
                      : "1px solid #eee",
                  cursor: "pointer",
                }}
              >
                {/* Icons */}
                <div style={{ display: "flex", gap: "10px", marginBottom: "16px" }}>
                  {item.icons.map((icon, index) => (
                    <img
                      key={index}
                      src={icon}
                      alt="icon"
                      style={{ width: "40px", height: "40px" }}
                    />
                  ))}
                </div>

                {/* Radio */}
                <div style={{ position: "absolute", top: 20, right: 20 }}>
                  <Radio checked={selected === item.id} />
                </div>

                <p
                  className={`body-01-regular ${
                    selected === item.id ? "bold" : "dim semibold"
                  }`}
                  style={{ fontSize: "18px" }}
                >
                  {item.label}
                </p>

                <Gap height=".25rem" />

                <p className="body-02-regular dim">
                  <strong>
                    {item.type === "vegan"
                      ? currentLanguage === "id"
                        ? "Tidak mengandung: "
                        : "Does not contain: "
                      : currentLanguage === "id"
                      ? "Mengandung: "
                      : "Contains: "}
                  </strong>
                  {item.description}
                </p>
              </div>
            ))}
          </SelectionWrapper>

          <Gap height="17rem" />
        </Wrapper>

        {/* BUTTON */}
        <ButtonWrapper>
          <CustomButton onClick={handleClick} disabled={!selected || loading}>
            {t("spouse.confirm")}
          </CustomButton>
        </ButtonWrapper>
      </PageContainer>

      {/* DRAWER LANGUAGE */}
      <StyledDrawer
        anchor="bottom"
        open={activeDrawer === "drawerLanguage"}
        onClose={() => toggleDrawer("drawerLanguage")}
      >
        <div style={{ padding: 20 }}>
          <p className="body-01 text-center">{t("profile.selectlang")}</p>

          <Gap height="1.5rem" />

          {["id", "en"].map((lang) => (
            <RadioLanguage
              key={lang}
              className="p-0"
              onClick={() => setSelectedValue(lang)}
            >
              <p>{lang === "id" ? "Bahasa Indonesia" : "English"}</p>
              <Radio checked={selectedValue === lang} />
            </RadioLanguage>
          ))}
        </div>

        <DrawerFooter>
          <Button onClick={handleLanguageChange}>
            {t("profile.confirm")}
          </Button>
        </DrawerFooter>
      </StyledDrawer>

      {/* DRAWER CONFIRM */}
      <StyledDrawer
        anchor="bottom"
        open={activeDrawer === "drawerConfirm"}
        onClose={() => toggleDrawer("drawerConfirm")}
      >
        <div style={{ padding: 20, position: "relative" }}>
          <div
            onClick={() => toggleDrawer("drawerConfirm")}
            style={{ position: "absolute", top: 20, right: 20, cursor: "pointer" }}
          >
            <CloseIcon color="#666" />
          </div>

          <p className="body-01-regular text-center">
            {t("meal.confirm.title")}
          </p>

          <Gap height="2rem" />

          <p style={{ fontSize: 28, fontWeight: 300 }}>
            {t("meal.confirm.subtitle")}
          </p>

          <p style={{ fontSize: 32, fontWeight: "bold" }}>
            {selectedItem?.label}
          </p>

          <div style={{ display: "flex", gap: 15, margin: "25px 0" }}>
            {selectedItem?.icons.map((icon, idx) => (
              <img key={idx} src={icon} width={45} height={45} />
            ))}
          </div>

          <p className="body-02-regular dim">
            {t("meal.confirm.description")}
          </p>

          <Gap height="2rem" />

          <div style={{ display: "flex", flexDirection: "column", gap: 12 }}>
            <CustomButton onClick={handleConfirmInPopup}>
              {t("meal.confirm.yes")} {selectedItem?.label}
            </CustomButton>

            <button
              onClick={() => toggleDrawer("drawerConfirm")}
              style={{
                height: 48,
                borderRadius: 50,
                border: `1.5px solid ${colors.blue700}`,
                background: "transparent",
                color: colors.blue700,
                fontWeight: 600,
                cursor: "pointer",
              }}
            >
              {t("meal.confirm.back")}
            </button>
          </div>
        </div>
      </StyledDrawer>
    </>
  );
};

export default MealPlan;
