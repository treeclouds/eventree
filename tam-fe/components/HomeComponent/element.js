import { colors } from "@/utils/colors";
import styled from "styled-components";

export const Wrapper = styled.div`
  height: 100vh;
  overflow-y: auto;
  scroll-behavior: smooth;
  overflow-x: hidden;
`;

export const PaddingHomeWrapper = styled.div`
  padding: 0 5%;
`;

export const Profile = styled.div`
  display: grid;
`;

export const CardProfile = styled.div`
  display: grid;
  grid-template-columns: 1fr max-content;

  height: 200px;
  border-radius: 15px 15px 50px 15px; /* Custom border-radius for corners */
  background-image: url("/images/background.png"); /* Use the image from public/images */
  background-size: cover; /* Ensures the image covers the div */
  background-position: center; /* Centers the image */
  background-repeat: no-repeat; /* Prevents the image from repeating */
  padding: 1rem;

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

export const EndScrollMessage = styled.p`
  color: var(--Content-Text-Dim, #707070);
  font-family: var(--typeface-Body, Avenir);
  font-size: 16px;
  font-style: normal;
  font-weight: var(--weight-Regular, 400);
  line-height: 22px;
  text-align: center;
  width: 100%;
`;

export const ContentWrapper = styled.div`
  display: grid;

  .title {
    color: ${colors.blue700};
  }

  .body-02 {
    ${EndScrollMessage}
  }
`;

export const Section = styled.div`
  display: flex;
  flex-direction: column;
  justify-content: flex-start;
  margin-bottom: 2rem;
  position: ${props => props.$isFooter ? 'static' : 'sticky'};
  top: 0;
  transition: all 0.3s ease-out;
  opacity: 1;
  visibility: visible;

  &.fade-out {
    opacity: 0;
    visibility: hidden;
  }

  &#section-1 { z-index: 1; }
  &#section-2 { z-index: 2; }
  &#section-3 { 
    z-index: 3; 

    .slick-arrow { opacity: 0; }
  }
  &#section-4 { z-index: 4; }
  &#section-5 { z-index: 5; }
  &#section-6 { z-index: 0; margin-bottom: 20rem; }
`;

export const ShowMoreButton = styled.div`
  position: fixed;
  bottom: 1rem; /* Adjust to control how far from the bottom */
  left: 50%;
  transform: translateX(-50%); /* Centers the button horizontally */
  background-color: #007bff;
  color: white;
  padding: .5rem .75rem;
  font-size: 1rem;
  border: none;
  cursor: pointer;
  width: auto; /* Let the width be based on content */
  text-align: center;
  z-index: 999;

  display: flex;
  align-items: center;
  gap: 6px;

  //styleName: Body/Body 02 - Bolder;
  font-size: 14px;
  font-weight: 800;
  line-height: 20px;
  text-align: center;
  color: ${colors.blue700};
  border-radius: 100px;

  background-color: #fff;
`;
