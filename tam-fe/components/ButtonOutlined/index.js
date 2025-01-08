import { colors } from "@/utils/colors";
import React from "react";
import styled from "styled-components";

const StyledOutlinedButton = styled.button`
  background-color: white; /* White background for outlined button */
  color: ${colors.blue700}; /* Blue text color for outlined button */
  border: 1px solid ${colors.blue700}; /* Blue border for outlined button */
  border-radius: 22px; /* More rounded border radius */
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
    background-color: ${colors.blue100}; /* Light blue background on hover */
    color: ${colors.blue700}; /* Keep text color blue700 on hover */
  }

  img {
    width: 16px; /* Adjust icon size */
    height: 16px; /* Keep aspect ratio */
  }
`;

const ButtonOutlined = ({ onClick, disabled, children }) => {
  return (
    <StyledOutlinedButton onClick={onClick} disabled={disabled}>
      {children}
    </StyledOutlinedButton>
  );
};

export default ButtonOutlined;
