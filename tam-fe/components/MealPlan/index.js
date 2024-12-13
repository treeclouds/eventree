import React, { useState } from "react";
import { CustomButton, Gap, Header2, LanguageSwitcher } from "..";
import { Wrapper, SelectionWrapper } from "./element";

const MealPlan = () => {
  const [selected, setSelected] = useState(null);
  const [loading, setLoading] = useState(false);
  const items = [
    {
      id: 1,
      defaultIcon: "/icons/eco.svg",
      selectedIcon: "/icons/eco-blue.svg",
      label: "Vegan",
    },
    {
      id: 2,
      defaultIcon: "/icons/non-eco.svg",
      selectedIcon: "/icons/non-eco-blue.svg",
      label: "Non-Vegan",
    },
  ];

  const handleClick = () => {
    setLoading(true);
    alert(selected);
    setLoading(false);
  };
  return (
    <Wrapper>
      <LanguageSwitcher />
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
              src={selected === item.id ? item.selectedIcon : item.defaultIcon}
              alt={item.label}
            />
            <Gap height="1rem" />
            <p className="body-02-regular semibold">{item.label}</p>
          </div>
        ))}
      </SelectionWrapper>
      <Gap height="1rem" />
      <CustomButton
        onClick={handleClick}
        disabled={selected === null || loading}
      >
        {loading ? "Please wait..." : "Confirm"}
      </CustomButton>
    </Wrapper>
  );
};

export default MealPlan;
