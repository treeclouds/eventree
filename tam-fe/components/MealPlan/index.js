import React, { useState } from "react";
import { CustomButton, Footer, Gap, Header2, LanguageSwitcher } from "..";
import {
  Wrapper,
  SelectionWrapper,
  ButtonWrapper,
  PageContainer,
} from "./element";
const MealPlan = () => {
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

  const handleClick = () => {
    setLoading(true);
    alert(selected);
    setLoading(false);
  };
  return (
    <PageContainer>
      <LanguageSwitcher />
      <Wrapper>
        <Header2 />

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
        <Gap height="22rem" />
      </Wrapper>
      <ButtonWrapper>
        <CustomButton
          onClick={handleClick}
          disabled={selected === null || loading}
        >
          {loading ? "Please wait..." : "Confirm"}
        </CustomButton>
      </ButtonWrapper>
      <Footer />
    </PageContainer>
  );
};

export default MealPlan;
