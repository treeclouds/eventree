import styled from "styled-components";
import { screensize } from "@/utils/screen";
import { colors } from "@/utils/colors";

export const Wrapper = styled.div`
  display: grid;
  padding: 0 5%;

  @media ${screensize.desktopUp} {
    /* Any desktop-specific styles can go here */
  }
`;

export const SelectionWrapper = styled.div`
  display: grid;
  grid-template-columns: 1fr 1fr;
  column-gap: 1rem;
  img {
    width: 23px;
    height: 23px;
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
