import { colors } from "@/utils/colors";
import styled from "styled-components";

export const WrapperCard = styled.div`
  display: grid;
  grid-template-rows: 1fr 1fr; /* Divide the parent into two equal rows */
  height: 313px; /* Adjust height as needed */
  border: 1px solid;
  border-radius: 15px;
  padding: 5%;

  color: white;
  /* background-image: ${({ backgroundImage }) => `url(${backgroundImage})`}; */
  background-image: url("/images/program-bg.png"); /* Use the image from public/images */
  background-size: cover;
  background-position: center;
  background-repeat: no-repeat;
  .item1 {
    grid-row-start: 1;
  }

  .item2 {
    grid-row-start: -1; /* places the item at the bottom of the grid */
  }

  .info-data {
    border-radius: 100px;
    display: flex;
    height: 32px;
    padding: 6px 12px;
    justify-content: center;
    align-items: center;
    gap: 6px;
    width: max-content;
    background: rgba(26, 26, 26, 0.6);
  }
`;
