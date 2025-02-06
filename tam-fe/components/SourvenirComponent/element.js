import { colors } from "@/utils/colors";
import styled from "styled-components";
import { Drawer } from "@mui/material";

export const Wrapper = styled.div`
  padding: 0 5%;
  height: 90dvh;

  p {
    color: ${colors.grey1};
  }
`;

export const InfoSignWrapper = styled.div`
  display: grid;
  grid-template-columns: 10% 1fr;
  border: 1px solid ${colors.brandPrimaryBold};
  color: ${colors.brandPrimaryBold};
  background-color: ${colors.brandPrimarySoftest};

  border-radius: 14px;
  padding: 5%;
`;

export const TabSection = styled.div`
  text-align: center;
  .tab-buttons {
    display: flex;
    flex-direction: row;
    margin: 0 -5.25%;
  }
  .tab-div {
    width: 100%;
    padding: 5%;
    border-bottom: 1px solid ${colors.outlineSoft};

    color: ${colors.textSubtle};
  }
  .active {
    border-bottom: 1px solid ${colors.blue700};
    color: ${colors.blue700};
    font-weight: 500;
  }
  /* Fullscreen scanner container */
  .fullscreen-scanner {
    height: 45vh; /* Full height of the viewport */
    position: relative; /* For overlay controls */
    display: flex;
    justify-content: center;
    align-items: center;
    background-color: black; /* Good for QR contrast */
    border-radius: 20px;
  }

  /* Camera feed */
  .camera-preview {
    border-radius: 20px;

    width: 100%; /* Full width */
    height: 100%; /* Full height */
    object-fit: cover; /* Ensures the camera feed covers the area */
  }

  /* Overlay buttons (e.g., camera switch) */
  .overlay-buttons {
    position: absolute;
    top: 20px;
    right: 20px;
    display: flex;
    gap: 10px;
    z-index: 10;
  }
`;

export const ActiveSurveyWrapper = styled.div`
  display: grid;
  row-gap: 5%;

  .survey-done {
    color: ${colors.brandPrimaryBold};
  }
  .item {
    display: grid;
    grid-template-columns: 10% auto 10%;
    column-gap: 1rem;
    align-items: center;
    border-radius: 14px;
    background-color: ${colors.white};
    padding: 3% 3%;

    &.completed {
      pointer-events: none; /* Prevent clicks */
      opacity: 0.8; /* Keep the opacity normal for completed */
      background-color: ${colors.white}; /* Highlight as completed */
      p {
        color: ${colors.grey1}; /* Adjust text color for contrast */
      }
    }
  }
  .thumbnail {
    object-fit: cover;
    width: 100%;
    border-radius: 5px;
  }
`;

export const PendingSurveyWrapper = styled(ActiveSurveyWrapper)`
  .item {
    grid-template-columns: 10% auto;

    opacity: 0.5; /* Makes the item appear lighter */
    color: ${colors.grey1}; /* Change text color to a lighter shade */
  }
`;

export const ButtonWrapper = styled.div`
  position: fixed;
  width: 100%;
  bottom: 0;
  z-index: 989; /* Ensures the button stays on top of content */
  background-color: #fff; /* Matches the app's background */
  box-shadow: 0 -2px 5px rgba(0, 0, 0, 0.1); /* Adds a subtle shadow above the button */
  text-align: center; /* Center the button if needed */
  padding: 5%;
`;

export const StyledDrawer = styled(Drawer)`
  .MuiDrawer-paper {
    border-radius: 20px 20px 0 0; /* Apply border radius to the top corners */
    height: max-content;
    width: 100%; /* Full width */
    position: fixed;
    bottom: 0;
    box-shadow: 0px -2px 10px rgba(0, 0, 0, 0.2); /* Optional shadow for the drawer */
  }
  .content-pic {
    display: flex;
    flex-direction: row;
    justify-content: space-between; /* Space between first and last element */
    align-items: center; /* Vertically center-align all items */
    background-color: ${colors.backgroundAlt};
    border-radius: 14px;
    padding: 5%;
  }

  .ticket-number {
    display: grid;
    padding: 5%;
    text-align: center;
    border: 1px solid ${colors.brandPrimaryBold};
    background-color: ${colors.brandPrimarySoftest};
    border-radius: 14px;
  }
  .personal-info {
    border-radius: 14px;
    background-color: ${colors.backgroundAlt};
    display: grid;
    grid-template-columns: 25% auto;
    align-items: center;
    padding: 5%;
    img {
      width: 70px; /* You can adjust the size as needed */
      aspect-ratio: 1; /* Ensures the height is equal to the width */
      border-radius: 50%; /* Makes the image round */
      object-fit: cover; /* Ensures the image covers the area without distortion */
    }
  }
`;

export const Avatar = styled.div`
  display: flex;
  justify-content: center;
  align-items: center;
  width: 60px;
  height: 60px;

  border-radius: 50%;
  color: ${colors.white};
  background-color: ${colors.grey1};
`;

export const ThankYouWrapper = styled.div`

  position: fixed;
  width: 100%;
  bottom: 0;
  z-index: 989; /* Ensures the button stays on top of content */
  text-align: center; /* Center the button if needed */
  padding: 5%;
`

export const ThankYouInfo =styled(InfoSignWrapper)`

  background-color: ${colors.brandPrimaryBold};
  color: #fff;
  align-items:center;
`

export const WrapperInformationSouvenir = styled.div`
  display: grid;
  grid-template-columns: 50% auto;
  align-items: center;

  text-align: left;

`