import { colors } from "@/utils/colors";
import styled from "styled-components";
import { Drawer } from "@mui/material";

export const HeaderWrapper = styled.div`
  filter: ${({ isFinished }) =>
    isFinished?.toLowerCase() === "finished" ? "grayscale(100%)" : "none"};
  display: grid;
  padding: 5%;
  background: ${({ backgroundimage }) =>
    `linear-gradient(180deg, rgba(0, 0, 0, 0.0) 0%, rgba(0, 0, 0, 0.8) 68.44%), 
    url(${backgroundimage}) lightgray 50% / cover no-repeat`};
  background-position: top;

  height: 250px; /* Adjust as needed */
  color: ${colors.white};

  /* Ensure children are spaced properly and align the title section at the bottom */
  grid-template-rows: auto 1fr auto; /* Top content, spacer, and bottom content */
  align-items: end; /* Align items to the bottom of the container */

  .title-section {
    align-self: end; /* Push this element to the bottom */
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

export const ContentWrapper = styled.div`
  flex: 1; /* Allows the content to take up remaining space in the layout */
  overflow-y: auto; /* Adds vertical scrolling if content overflows */
  height: 
  ${({ title }) =>
    title?.toLowerCase() === "star award dinner" ? "100vh" : "90vh"};
  .content-section {
    padding: 5%;
    /* padding-bottom: calc(5% + 86px);

    @media not all and (min-resolution: 0.001dpcm) {
      padding-bottom: calc(5% + 87px);
    } */
  }
  .rundown-wrapper {
    display: flex; /* Align elements in a row */
    justify-content: space-between; /* Space between p and img */
    align-items: center; /* Align items vertically in the center */
    width: 100%; /* Ensure it spans the full width of the container */
    border-bottom: 1px solid ${colors.outlineSoft};
    padding: 5% 0;
  }
  padding-bottom: 100px;
`;

export const ButtonWrapper = styled.div`
  position: fixed;
  width: 100%;
  bottom: 0px;
  z-index: 999; /* Ensures the button stays on top of content */
  background-color: #fff; /* Matches the app's background */
  box-shadow: 0 -2px 5px rgba(0, 0, 0, 0.1); /* Adds a subtle shadow above the button */
  text-align: center; /* Center the button if needed */
  padding: 5%;
`;

export const SuccessCheckinWrapper = styled.div`
  position: sticky;
  bottom: 100px; /* Adjust this value to create a gap above ButtonWrapper */
  z-index: 1000; /* Ensure it is above ButtonWrapper */
  background-color: ${colors.brandPrimaryBold}; /* Matches the app's background */
  text-align: center; /* Center the button if needed */
  padding: 5%;
  display: flex;
  flex-direction: row;
  justify-content: space-evenly;
  align-items: center;
  border-radius: 10px;
  color: white;
  margin: 0 5%;
`;

export const LocationWrapper = styled.div`
  display: grid;
  background-color: ${colors.white};
  padding: 0 24px 0 0;
  border-radius: 14px;
  .top-location,
  .bottom-location {
    padding: 5%;
    display: flex;
    flex-direction: row;
    gap: 1rem;
    align-items: center;
  }
`;

export const WarningWrapper = styled.div`
  background-color: #ebfaff;
  border: 1.5px solid #0a3d71;
  border-radius: 12px;
  padding: 20px 24px;
  min-height: 56px;
  display: flex; 
  align-items: center;
  justify-content: center;

  .warning-info {
    display: flex;
    align-items: flex-start;
    gap: 1rem;
    text-align: left;
  }

  .title {
    color: #0a3d71;
    margin: 0;
  }

  /* Perbaikan Utama untuk Kondisi 3 */
  .checkin-result-container {
    display: flex;
    flex-direction: row;
    justify-content: space-between;
    align-items: center;
    width: 100%;

    p {
      margin: 0;
      line-height: 1;
    }

    .gate-text {
      color: #333333;
      font-size: 1.3rem;
      font-weight: 500;
    }

    .seat-text {
      color: #1a467b;
      font-size: 1.5rem;
      font-weight: 800;
    }

    /* Centered when gate is empty */
    &.centered {
      justify-content: center;
    }
  }
`;

export const SeatingLayoutWrapper = styled.div`
  display: grid;
  background-color: ${colors.white};
  border-radius: 14px;
  .top-location,
  .bottom-location {
    padding: 5%;
    display: flex;
    flex-direction: row;
    gap: 1rem;
    align-items: center;
  }
  img {
    width: 100%;
  }
`;

export const DressCodeWrapper = styled.div`
  background-color: ${colors.white};
  border-radius: 14px;
  overflow: hidden; /* Ensure content like the image is clipped within the border */
  position: relative; /* Positioning for absolute children if necessary */

  img {
    width: 100%; /* Make the image fit the width of the div */
    height: auto; /* Maintain aspect ratio */
    border-radius: 14px 14px 0 0; /* Apply the same border-radius to the image */
  }
  .listing {
    padding: 5%;
  }
  .dress-code-section {
    padding: 5% 5% 0 5%; /* Add padding to the section */
  }

  .dress-code-section li {
    margin-bottom: 10px; /* Add spacing between the list items */
  }
`;

// export const RulesWrapper = styled.div`
//   background-color: ${colors.white};
//   border-radius: 14px;
//   overflow: hidden; /* Ensure content like the image is clipped within the border */
//   position: relative; /* Positioning for absolute children if necessary */
//   .section-rundown {
//     padding: 5%;
//   }
//   .title {
//     padding: 5%;
//     font-size: 24px;
//     font-style: normal;
//     font-weight: 300;
//     line-height: 35px;
//   }
//   .listing {
//     padding: 5%;
//   }
//   .accordion {
//     cursor: pointer;
//     display: flex;
//     flex-direction: row;
//     justify-content: space-between;
//     padding: 5%;
//     background-color: ${colors.lightGrey};
//     transition: background-color 0.3s;

//     &:hover {
//       background-color: ${colors.grey};
//     }
//   }
// `;

export const RulesWrapper = styled.div`
  background-color: ${colors.white};
  border-radius: 14px;
  padding: 5%;

  .title {
    font-size: 24px;
    font-style: normal;
    font-weight: 300;
    line-height: 35px;
    margin-bottom: 16px;
  }

  .rules-list {
    padding-left: 20px;
    margin: 0;
  }

  .rules-list li {
    line-height: 1.6;
    font-family: Avenir;
    margin-bottom: 12px;
  }
`;


export const StyledDrawer = styled(Drawer)`
  .MuiDrawer-paper {
    border-radius: 20px 20px 0 0;
    height: ${(props) => (props.type === "drawer2" ? "45%" : "30%")};
    width: 100%;
    position: fixed;
    display: flex;
    align-items: center;
    justify-content: center;
    
    img {
      max-width: 100%;
      max-height: 100%;
      object-fit: contain;
    }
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
`;

export const ScheduleWrapper = styled.div`
  text-align: left;
  display: grid;
  .item-schedule {
    display: flex;
    flex-direction: row;
    justify-content: space-between;

    border-bottom: 1px solid ${colors.backgroundAlt};
    padding-bottom: 14px;
    margin-bottom: 1rem;

    &:last-child {
      border-bottom: none;
      padding-bottom: 0;
    }
  }
  .align-right {
    text-align: right;
  }
  overflow-y: auto;
`;

export const StyledDrawerTab = styled(StyledDrawer)`
  .MuiDrawer-paper {
    height: 80vh;
  }
  .tab-buttons {
    display: flex;
    flex-direction: row;
  }
  .tab-div {
    width: 100%;
    padding: 5%;
  }
  .active {
    border-bottom: 1px solid ${colors.blue700};
    color: ${colors.blue700};
  }
  /* Fullscreen scanner container */
  .fullscreen-scanner {
    height: calc(100% - 120px); /* Full height of the viewport */
    position: relative; /* For overlay controls */
    display: flex;
    justify-content: center;
    align-items: center;
    background-color: black; /* Good for QR contrast */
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