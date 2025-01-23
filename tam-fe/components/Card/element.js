import { colors } from "@/utils/colors";
import styled from "styled-components";

export const WrapperCard = styled.div`
  display: grid;
  grid-template-rows: 1fr 1fr; /* Divide the parent into two equal rows */
  max-width: ${({ maxWidth }) => (maxWidth ? maxWidth : "unset")};
  height: 313px; /* Adjust height as needed */
  border: 1px solid;
  border-radius: 15px;
  padding: 1rem;

  color: white;
  background: ${({ bgImage }) =>
    bgImage
      ? `linear-gradient(180deg, rgba(0, 0, 0, 0.00) 0%, rgba(0, 0, 0, 0.80) 68.44%), url(${bgImage}) lightgray 50% / cover no-repeat`
      : `linear-gradient(180deg, rgba(0, 0, 0, 0.00) 0%, rgba(0, 0, 0, 0.80) 68.44%), url("/images/program-bg.png") lightgray 50% / cover no-repeat`};
  background-size: cover;
  background-position: center;
  background-repeat: no-repeat;

  filter: ${({ isFinished }) =>
    isFinished?.toLowerCase() === "finished" ? "grayscale(100%)" : "none"};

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
  &.disabled {
    -webkit-filter: grayscale(100%); /* Safari 6.0 - 9.0 */
    filter: grayscale(100%);
  }
`;
