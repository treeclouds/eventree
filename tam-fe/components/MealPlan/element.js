import styled from "styled-components";
import { screensize } from "@/utils/screen";
import { colors } from "@/utils/colors";

export const Wrapper = styled.div`
  display: grid;
  padding: 0 5%;

  flex: 1; /* Fills available vertical space */
  padding: 1rem; /* Add spacing */
  overflow-y: auto; /* Enable scrolling if content overflows */

  @media ${screensize.desktopUp} {
    /* Any desktop-specific styles can go here */
  }
`;

export const SelectionWrapper = styled.div`
  display: grid;
  grid-template-columns: 1fr 1fr;
  column-gap: 1rem;

  img {
    width: 160px;
    height: auto;
    object-fit: contain;
  }
  .item {
    border: 1px solid #dbdbdb;
    border-radius: 10px;
    padding: 6% 5%;
    background-color: transparent; /* Add default background color to prevent changes */

    &.selected {
      border-color: ${colors.blue500}; /* Only change the border color */
      color: ${colors.blue500};
      background-color: ${colors.blue50}; /* Add background without affecting layout */
    }
  }
`;

export const HeaderRow = styled.div`
  display: flex;
  justify-content: space-between;
  align-items: center;
  width: 100%;
`;

export const ButtonWrapper = styled.div`
  position: fixed;
  bottom: 0;
  left: 0;
  right: 0;
  z-index: 999;
  background-color: #fff;
  box-shadow: 0 -2px 5px rgba(0, 0, 0, 0.1);
  text-align: center;
  padding: 1rem 5%;
`;

export const PageContainer = styled.div`
  display: flex;
  flex-direction: column;
  min-height: 80vh;
  position: relative;
`;

export const LoadingText = styled.div`
  text-align: center;
  margin-top: 1rem;

  h2 {
    font-size: 1.5rem;
    margin-bottom: 0.5rem;
  }

  p {
    color: #666;
  }
`;

export const Logo = styled.div`
  display: flex;
  justify-content: center;
  margin-bottom: 2rem;
`;
