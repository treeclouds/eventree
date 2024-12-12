import { colors } from "@/utils/colors";
import styled from "styled-components";

export const Wrapper = styled.div`
  padding: 0 5%;
  height: 100vh; /* Full viewport height */
  overflow-y: auto; /* Enable vertical scrolling */
  scroll-snap-type: y mandatory; /* Add scroll snapping */
  scroll-behavior: smooth;
`;
export const Profile = styled.div`
  display: grid;
`;

export const CardProfile = styled.div`
  display: grid;
  grid-template-columns: 1fr 1fr;

  border-radius: 15px 15px 50px 15px; /* Custom border-radius for corners */
  background-image: url("/images/background.svg"); /* Use the image from public/images */
  background-size: cover; /* Ensures the image covers the div */
  background-position: center; /* Centers the image */
  background-repeat: no-repeat; /* Prevents the image from repeating */
  padding: 5%;

  .left-card {
    display: flex;
    flex-direction: column;
    gap: 3rem;
    justify-content: space-between;
  }

  .sub-title {
    font-family: "Avenir", sans-serif; /* Use Avenir font, fallback to sans-serif */
    font-weight: 400; /* Set font weight to 400 */
    font-size: 0.75rem; /* 12px = 0.75rem (based on the root font size of 16px) */
    line-height: 1rem; /* 16px = 1rem (16px line height for good readability) */
    margin: 0; /* Reset default margin */
    padding: 0; /* Reset default padding */
  }
  .status {
    font-family: "M PLUS 2", sans-serif; /* Use M PLUS 2 font, fallback to sans-serif */
    font-weight: 400; /* Set font weight to 400 */
    font-size: 1.375rem; /* 22px = 22 / 16 = 1.375rem */
    line-height: 1.625rem; /* 26px = 26 / 16 = 1.625rem */
    margin: 0; /* Reset default margin (optional) */
    padding: 0; /* Reset default padding (optional) */
  }
  .right-card {
    display: flex;
    justify-content: flex-end; /* Align content to the right horizontally */
    align-items: flex-end; /* Align content to the bottom vertically */
  }
  .profile-name {
    font-family: Avenir;
    font-weight: 800;
    font-size: 1rem; /* 16px */
    line-height: 1.367rem; /* 21.86px */
  }
`;

export const ContentWrapper = styled.div`
  display: grid;

  .title {
    color: ${colors.blue700};
  }
`;

export const Section = styled.div`
  scroll-snap-align: start; /* Each section will snap to the start */
  display: flex;
  flex-direction: column;
  justify-content: flex-start; /* Ensure content is aligned at the top */
  margin-bottom: 2rem; /* Add space between sections for smooth transition */
`;

export const FirstSection = styled(Section)`
  height: 40vh; /* Only take 40% of the viewport height */
  padding-bottom: 5vh; /* Add a bit of space at the bottom for smooth scrolling */
`;

export const SecondSection = styled(Section)`
  margin-top: -10vh; /* Overlap the second section onto the first */
  z-index: 1; /* Ensure the second section stacks properly */
`;