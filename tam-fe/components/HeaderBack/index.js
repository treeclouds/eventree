import { colors } from "@/utils/colors";
import React from "react";
import styled from "styled-components";
import { useRouter } from "next/router";
const Header = ({ title = "Program", toggleDrawer }) => {
  const router = useRouter();

  const handleBackClick = () => {
    router.back(); // Navigate to the previous page
  };
  return (
    <HeaderContainer>
      <Icon src="/icons/arrow-left.svg" alt="Back" onClick={handleBackClick} />
      <Title>{title}</Title>
      <Icon src="/icons/help-circle.svg" alt="Help" onClick={toggleDrawer} />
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
  color: ${colors.white};
  text-align: center;

  flex: 1; /* Fills available space to ensure title stays centered */
`;

export default Header;
