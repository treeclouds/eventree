import { colors } from "@/utils/colors";
import styled from "styled-components";

export const Wrapper = styled.div`
  display: flex;
  flex-direction: column; /* Ensures content stacks vertically */
  min-height: 90dvh; /* Makes the wrapper fill the full viewport height */
  padding: 5%;

  .cancel-section {
    float: right !important;
  }
`;

export const TitleWrapper = styled.div`
  display: grid;
  row-gap: 5%;

  .item {
    display: grid;
    grid-template-columns: 10% auto 10%;
    column-gap: 1rem;
    align-items: center;
    border-radius: 14px;
    background-color: ${colors.white};
    padding: 3% 3%;
  }
  .thumbnail {
    object-fit: cover;
    width: 100%;
    border-radius: 5px;
  }
`;

export const QuestionWrapper = styled.div`
  display: grid;
  border-radius: 14px;
  background-color: ${colors.white};
  padding: 5%;

  p {
    color: ${colors.brandPrimaryBold};
  }
`;

export const ButtonWrapper = styled.div`
  position: fixed;
  width: 100%;
  bottom: 0;
  z-index: 989; /* Ensures the button stays on top of content */
  background-color: #fff; /* Matches the app's background */
  box-shadow: 0 -2px 5px rgba(0, 0, 0, 0.1); /* Adds a subtle shadow above the button */
  text-align: center; /* Center the button if needed */
  padding: 5%;
`;

export const RadioSection = styled.label`
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 5%;
  border-bottom: 1px solid ${colors.naturalSoftest};

  cursor: pointer;

  .body-01 {
    color: ${(props) =>
      props.isSelected
        ? `${colors.brandPrimaryBold}`
        : `${colors.grayDark}`}; /* Dynamically change color */
    transition: color 0.2s ease-in-out;
  }

  input {
    accent-color: ${(props) =>
      props.isSelected
        ? `${colors.brandPrimaryBold}`
        : `${colors.grayDark}`}; /* Dynamically change radio button color */
    width: 20px;
    height: 20px;
    margin-left: 10px;
    cursor: pointer;
  }
`;
