import React, { useState } from "react";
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
  HeaderRow,
  LoadingText,
  Logo,
} from "./element";

const MealPlan = () => {
  const router = useRouter();
  const [selected, setSelected] = useState(null);
  const [loading, setLoading] = useState(false);
  const items = [
    {
      id: 1,
      defaultIcon: "/icons/vegan-grey.svg",
      selectedIcon: "/icons/vegan-blue.svg",
      label: "Vegan",
      description: "Plant-based, no animal products",
    },
    {
      id: 2,
      defaultIcon: "/icons/non-vegan-grey.svg",
      selectedIcon: "/icons/non-vegan-blue.svg",
      label: "Non-Vegan",
      description: "Includes meat, dairy, and animal products",
    },
  ];

  const handleClick = async () => {
    setLoading(true);
    try {
      // Here you can add API call to save the meal preference if needed
      await router.push("/home");
    } catch (error) {
      console.error("Navigation error:", error);
    } finally {
      setLoading(false);
    }
  };
  return (
    <>
      {loading ? (
        <PageContainer>
          <Wrapper style={{ display: 'flex', flexDirection: 'column', alignItems: 'center', justifyContent: 'center' }}>
            <Logo>
              <Image src={LogoSvg} alt="Company Logo" width={120} height={120} priority />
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
            <HeaderRow>
              <Header2 />
              <LanguageSwitcher />
            </HeaderRow>

            <Gap height="1rem" />

            <h2 className="heading-06">Meal Preference</h2>
            <p className="body-02-regular">
              Please select your meal preference for your convenience
            </p>

            <Gap height="1rem" />
            <SelectionWrapper>
              {items.map((item) => (
                <div
                  key={item.id}
                  className={`item ${selected === item.id ? "selected" : ""}`}
                  onClick={() => setSelected(item.id)}
                >
                  <img
                    src={
                      selected === item.id ? item.selectedIcon : item.defaultIcon
                    }
                    alt={item.label}
                  />
                  <Gap height="1rem" />
                  <p className="body-02-regular semibold">{item.label}</p>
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
              Confirm
            </CustomButton>
          </ButtonWrapper>
        </PageContainer>
      )}
    </>
  );
};

export default MealPlan;
