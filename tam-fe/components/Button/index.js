import { colors } from "@/utils/colors";
import React from "react";
import styled from "styled-components";

const StyledButton = styled.button`
  background-color: ${(props) =>
    props.disabled ? `${colors.blue100}` : `${colors.blue500}`};
  color: ${colors.white};
  border: none;
  border-radius: 8px;
  padding: 12px 16px;
  font-size: 1rem;
  font-family: "Inter";
  cursor: ${(props) => (props.disabled ? "not-allowed" : "pointer")};
  transition: background-color 0.3s ease;
  width: 100%; /* Full width */

  &:hover {
    background-color: ${(props) =>
      props.disabled ? `${colors.blue100}` : `${colors.blue700}`};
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
