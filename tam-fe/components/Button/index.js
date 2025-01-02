import { colors } from "@/utils/colors";
import React from "react";
import styled from "styled-components";

const StyledButton = styled.button`
  background-color: ${(props) =>
    props.disabled ? `${colors.blue100}` : `${colors.blue700}`};
  color: ${colors.white};
  border: none;
  border-radius: 20px;
  padding: 12px 16px;
  font-size: 1rem;
  font-family: "Inter";
  cursor: ${(props) => (props.disabled ? "not-allowed" : "pointer")};
  transition: background-color 0.3s ease;
  width: 100%; /* Full width */
  display: flex; /* Make the button content flexbox */
  align-items: center; /* Vertically align text and icon */
  justify-content: center; /* Center both text and icon horizontally */
  gap: 8px; /* Add space between text and icon */

  &:hover {
    background-color: ${(props) =>
      props.disabled ? `${colors.blue100}` : `${colors.blue700}`};
  }

  img {
    width: 16px; /* Adjust icon size */
    height: 16px; /* Keep aspect ratio */
  }
`;

const Button = ({ onClick, disabled, children }) => {
  return (
    <StyledButton onClick={onClick} disabled={disabled}>
      {children}
    </StyledButton>
  );
};

export default Button;
