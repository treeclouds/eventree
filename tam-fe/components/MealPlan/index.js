import React, { useState, useEffect } from "react";
import { useRouter } from "next/router";
import Image from "next/image";
import LogoSvg from "@/assets/logo.svg";
import { CustomButton, Footer, Gap, Header2, LanguageSwitcher } from "..";
import LoadingComponent from "../LoadingComponent";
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
import Radio from "@mui/material/Radio";

import { useTranslation } from "next-i18next";
import Button from "../Button";
import Cookies from "universal-cookie";

import { updateMealPreference } from "../../services/api";


const MealPlan = () => {
  const { t } = useTranslation("common");
  const [activeDrawer, setActiveDrawer] = useState(null);
  const [selectedValue, setSelectedValue] = React.useState("id");

  const router = useRouter();
  const [selected, setSelected] = useState(null);
  const [loading, setLoading] = useState(false);
  const items = [
    {
      id: 1,
      defaultIcon: "/icons/non-vegan-grey.svg",
      selectedIcon: "/icons/non-vegan-blue.svg",
      label: t("meal.nonVegan.label"),
      description: t("meal.nonVegan.description"),
    },
    {
      id: 2,
      defaultIcon: "/icons/vegan-grey.svg",
      selectedIcon: "/icons/vegan-blue.svg",
      label: t("meal.vegan.label"),
      description: t("meal.vegan.description"),
    },
  ];

  const handleChange = (event) => {
    setSelectedValue(event.target.value);
  };
  const handleClick = async () => {
    setLoading(true);
    try {
      // Get the selected meal preference from the items array
      const selectedItem = items.find(item => item.id === selected);
      if (selectedItem) {
        // Call the updateMealPreference API before navigation
        await updateMealPreference(selectedItem.label.toUpperCase());
      }
      await router.push("/home");
    } catch (error) {
      console.error("Error:", error);
    } finally {
      setLoading(false);
    }
  };

  const toggleDrawer = (drawerId) => {
    setActiveDrawer((prevDrawer) =>
      prevDrawer === drawerId ? null : drawerId
    );
  };

  const { locale, pathname, asPath, query } = router;
  const cookie = new Cookies();
  let currentLanguage = cookie.get("NEXT_LOCALE");

  const handleLanguageChange = () => {
    const selectedLocale = selectedValue;
    cookie.set("NEXT_LOCALE", selectedLocale, { path: "/" });
    router.push({ pathname, query }, asPath, { locale: selectedLocale });
    toggleDrawer("drawer3");
  };
  return (
    <>
      {loading ? (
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
      ) : (
        <PageContainer>
          <Wrapper>
            <HeaderMealPlan>
              <p className="body-01 mx-auto">{t("mealplan.header")}</p>
              <div className="d-flex">
                <p className="mr-1">{currentLanguage === "id" ? "ID" : "EN"}</p>
                <img
                  src="/icons/chevron-down.svg"
                  alt="Logo"
                  onClick={() => toggleDrawer("drawerLanguage")}
                />
              </div>
            </HeaderMealPlan>

            <Gap height="1rem" />

            <p className="title-main">
              {t("mealplan.description")}
            </p>

            <Gap height="1.5rem" />
            <SelectionWrapper>
              {items.map((item) => (
                <div
                  key={item.id}
                  className={`item ${selected === item.id ? "selected" : ""}`}
                  onClick={() => setSelected(item.id)}
                >
                  <img
                    src={
                      selected === item.id
                        ? item.selectedIcon
                        : item.defaultIcon
                    }
                    alt={item.label}
                  />
                  <Gap height="1rem" />
                  <p className={`body-01-regular ${selected === item.id ? "bold" : "dim semibold"}`}>{item.label}</p>
                  <Gap height=".5rem" />
                  <p className="body-02-regular dim">{item.description}</p>
                </div>
              ))}
            </SelectionWrapper>
            <Gap height="17rem" />
          </Wrapper>
          <ButtonWrapper>
            <CustomButton
              onClick={handleClick}
              disabled={selected === null || loading}
            >
              {t("spouse.confirm")}
            </CustomButton>
          </ButtonWrapper>
        </PageContainer>
      )}

      <StyledDrawer
        anchor="bottom"
        open={activeDrawer === "drawerLanguage"}
        onClose={() => toggleDrawer("drawerLanguage")}
      >
        <div style={{ padding: "20px" }}>
          <p className="body-01" style={{ textAlign: "center" }}>
            {t("profile.selectlang")}
          </p>
          <Gap height="1.5rem" />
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
        </div>
        <DrawerFooter>
          <Button onClick={handleLanguageChange}>{t("profile.confirm")}</Button>
        </DrawerFooter>
      </StyledDrawer>
    </>
  );
};

export default MealPlan;
