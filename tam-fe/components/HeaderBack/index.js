import { colors } from "@/utils/colors";
import React from "react";
import styled from "styled-components";
import { useRouter } from "next/router";
const Header = ({
  title = "Program",
  toggleDrawer,
  type = "light",
  disableHelp = false,
  goto,
}) => {
  const router = useRouter();

  const handleBackClick = () => {
    if (goto === "home") {
      router.push("/home");
    } else {
      router.back(); // Navigate to the previous page
    }
  };
  const iconArrow =
    type === "dark" ? "/icons/arrow-left-dark.svg" : "/icons/arrow-left.svg";
  const iconHelp =
    type === "dark" ? "/icons/help-circle-dark.svg" : "/icons/help-circle-white.svg";

  return (
    <HeaderContainer>
      <Icon src={iconArrow} alt="Back" onClick={handleBackClick} />
      <Title type={type}>{title}</Title>
      {disableHelp ? (
        <div></div>
      ) : (
        <Icon src={iconHelp} alt="Help" onClick={toggleDrawer} />
      )}
    </HeaderContainer>
  );
};

// Styled Components
const HeaderContainer = styled.header`
  display: flex;
  justify-content: space-between;
  align-items: center;
  height: 60px; /* Adjust as needed */
`;

const Icon = styled.img`
  width: 24px;
  height: 24px;
  cursor: pointer;
`;

const Title = styled.h1`
  margin: 0;

  font-size: 1rem;
  font-weight: 400;
  line-height: 22px;
  color: ${({ type }) => (type === "dark" ? colors.default : colors.white)};
  text-align: center;

  flex: 1; /* Fills available space to ensure title stays centered */
`;

export default Header;
