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
  height: 400px; /* Fixed height for the container */
  overflow: hidden; /* Ensures the image doesn't overflow the container */

  img {
    max-width: 300px; /* Makes the image follow the width of the div */
    height: 400px; /* Fixed height for the container */
    object-fit: cover; /* Crops the image to fit the container properly */
    border-radius: 15px; /* Ensures the image respects the border-radius */
  }
`;

export const SeeAllWrapper = styled.div`
  position: relative;
  width: 300px; /* Fixed width */
  height: 400px; /* Fixed height */
  background-image: url("/images/background-survey.png"); /* Background image */
  background-size: cover; /* Ensures the image covers the entire div */
  background-position: center; /* Centers the image */
  cursor: pointer; /* Pointer cursor for interaction */
  overflow: hidden; /* Ensures rounded corners work properly */
  border-radius: 15px; /* Optional rounded corners */

  /* Apply grayscale effect */
  filter: grayscale(10%); /* Grayscale the background image */
  transition: filter 0.3s ease; /* Smooth transition for grayscale on hover */

  /* Add hover effect for interaction */
  &:hover {
    opacity: 0.9; /* Slightly dim on hover for feedback */
    filter: grayscale(0%); /* Remove grayscale on hover */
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

  /* Flexbox to center the text */
  display: flex;
  justify-content: center;
  align-items: center;

  /* Centered text */
  .text-section {
    color: white;
    font-size: 30px;
    font-weight: bold;
    z-index: 200; /* Places text above the overlay */
    text-align: center;
    margin-top: 45%;
    margin-right: 10%;
  }
`;
