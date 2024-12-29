import { colors } from "@/utils/colors";
import styled from "styled-components";

export const Wrapper = styled.div`
  padding: 0 5%;

  p {
    color: ${colors.textSubtle};
  }
`;

export const ImageListWrapper = styled.div`
  border-radius: 15px;
  width: 100%;
  height: 265px; /* Fixed height for the container */
  overflow: hidden; /* Ensures the image doesn't overflow the container */

  img {
    width: 100%; /* Makes the image follow the width of the div */
    height: 265px; /* Fixed height for the container */
    object-fit: cover; /* Crops the image to fit the container properly */
    border-radius: 15px; /* Ensures the image respects the border-radius */
  }
`;

export const SeeAllWrapper = styled.div`
  position: relative;
  border-radius: 15px;
  height: 265px; /* Fixed height */
  background-image: url("https://images.pexels.com/photos/34950/pexels-photo.jpg"); /* Background image */
  background-size: cover; /* Ensures the image covers the entire div */
  background-position: center; /* Centers the image */
  cursor: pointer; /* Pointer cursor for interaction */
  overflow: hidden; /* Ensures rounded corners work properly */

  /* Add hover effect for interaction */
  &:hover {
    opacity: 0.9; /* Slightly dim on hover for feedback */
  }

  /* Dark overlay */
  &::before {
    content: "";
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background-color: rgba(0, 0, 0, 0.5); /* Semi-transparent dark layer */
    z-index: 1; /* Places the overlay below the text */
  }

  /* Centered text */
  span {
    position: absolute;
    top: 50%;
    left: 50%;
    transform: translate(-50%, -50%); /* Centers the text */
    color: white;
    font-size: 20px;
    font-weight: bold;
    z-index: 2; /* Places text above the overlay */
    text-align: center;
  }
`;
