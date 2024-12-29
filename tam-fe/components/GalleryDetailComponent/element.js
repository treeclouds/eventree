import { colors } from "@/utils/colors";
import styled from "styled-components";

export const Wrapper = styled.div`
  padding: 0 5%;

  p {
    color: ${colors.textSubtle};
  }
`;

export const ImageListWrapper = styled.div`
  display: grid;
  grid-template-columns: 1fr 1fr;
  row-gap: 1%;
  column-gap: 1rem;
  border-radius: 15px;
  width: 100%;
  overflow-y: auto;

  div:nth-child(even) {
    margin-top: 10%; /* Shift every odd child (first, third, etc.) downward */
  }

  img {
    width: 100%; /* Makes the image follow the width of the div */
    aspect-ratio: 1 / 1; /* Fixed height for the container */
    object-fit: cover; /* Crops the image to fit the container properly */
    border-radius: 15px; /* Ensures the image respects the border-radius */
  }
`;
