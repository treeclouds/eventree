import { colors } from "@/utils/colors";
import styled from "styled-components";

export const WrapperCard = styled.div`
  display: grid;
  grid-template-rows: 1fr 1fr; /* Divide the parent into two equal rows */
  width: ${({ width }) => (width ? width : "unset")};
  height: 313px; /* Adjust height as needed */
  border: 1px solid;
  border-radius: 15px;
  padding: 5%;
  color: white;

  background: ${({ backgroundimage }) =>
    `linear-gradient(180deg, rgba(0, 0, 0, 0.0) 0%, rgba(0, 0, 0, 0.8) 68.44%), 
    url(${backgroundimage}) lightgray 50% / cover no-repeat`};

  .item1 {
    grid-row-start: 1;
  }

  .item2 {
    grid-row-start: -1; /* Places the item at the bottom of the grid */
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
