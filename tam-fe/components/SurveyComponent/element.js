import { colors } from "@/utils/colors";
import styled, { css, keyframes } from "styled-components";

const slideInFromLeft = keyframes`
  from {
    transform: translateX(-100%);
    opacity: 0;
  }
  to {
    transform: translateX(0);
    opacity: 1;
  }
`;

const slideInFromRight = keyframes`
  from {
    transform: translateX(100%);
    opacity: 0;
  }
  to {
    transform: translateX(0);
    opacity: 1;
  }
`;

const slideOutToLeft = keyframes`
  from {
    transform: translateX(0);
    opacity: 1;
  }
  to {
    transform: translateX(-100%);
    opacity: 0;
  }
`;

const slideOutToRight = keyframes`
  from {
    transform: translateX(0);
    opacity: 1;
  }
  to {
    transform: translateX(100%);
    opacity: 0;
  }
`;

export const Wrapper = styled.div`
  display: flex;
  flex-direction: column;
  min-height: 90dvh;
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
  overflow: hidden;
  position: relative;

  > div {
    width: 100%;
    ${props => {
      if (props.isExiting) {
        return css`
          animation: ${slideOutToLeft} 0.3s ease-out forwards;
        `;
      }
      return css`
          animation: ${slideInFromRight} 0.3s ease-out forwards;
      `;
    }}
  }

  p {
    color: ${colors.brandPrimaryBold};
  }
`;

export const ButtonWrapper = styled.div`
  position: fixed;
  bottom: 0;
  left: 0;
  right: 0;
  padding: 1rem;
  background: white;
  box-shadow: 0px -4px 10px rgba(0, 0, 0, 0.1);
  z-index: 1000;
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
        : `${colors.grayDark}`};
    transition: color 0.2s ease-in-out;
  }

  input {
    accent-color: ${(props) =>
      props.isSelected
        ? `${colors.brandPrimaryBold}`
        : `${colors.grayDark}`};
    width: 20px;
    height: 20px;
    margin-left: 10px;
    cursor: pointer;
  }
`;
