import { colors } from "@/utils/colors";
import styled from "styled-components";
import { Drawer } from "@mui/material";

export const HeaderWrapper = styled.div`
  display: grid;
  padding: 5%;
  background-image: url("/images/program-bg.png"); /* Use the image from public/images */
  background-size: cover;
  background-position: center;
  background-repeat: no-repeat;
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
  height: 98vh;
  padding: 5%;

  .img-section {
    height: 300px;

    img {
      height: 300px;
      width: 100%;
      border-radius: 14px;
      object-fit: fill;
    }
  }

  .rundown-wrapper {
    display: flex; /* Align elements in a row */
    justify-content: space-between; /* Space between p and img */
    align-items: center; /* Align items vertically in the center */
    width: 100%; /* Ensure it spans the full width of the container */
    border-bottom: 1px solid ${colors.outlineSoft};
    padding: 5% 0;
  }
`;

export const ButtonWrapper = styled.div`
  position: sticky;
  bottom: 0;
  z-index: 999; /* Ensures the button stays on top of content */
  background-color: #fff; /* Matches the app's background */
  box-shadow: 0 -2px 5px rgba(0, 0, 0, 0.1); /* Adds a subtle shadow above the button */
  text-align: center; /* Center the button if needed */
  padding: 5%;
`;

export const LocationWrapper = styled.div`
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 2px;
  .right-location {
    border-radius: 0 14px 14px 0;
    padding: 1rem;
    background-color: ${colors.white};
    text-align: right;
  }

  .left-location {
    border-radius: 14px 0 0 14px;
    padding: 1rem;
    background-color: ${colors.white};
    text-align: left;
  }
`;

export const InstructionsWrapper = styled.div`
  display: grid;
  background-color: ${colors.white};
  border-radius: 14px;
  padding: 5%;
  font-weight: 300;

  ul {
    list-style-type: disc; /* Keeps bullets as small circles */
    padding-left: 20px; /* Adds space for bullets */
  }

  li {
    margin: 8px 0; /* Adds spacing between list items */
  }
`;

export const MapWrapper = styled.div`
  display: flex;
  flex-direction: column;
  background-color: ${colors.white};
  border-radius: 14px;
  overflow: hidden; /* Ensures the border-radius applies to the map */
  padding: 0;
  width: 100%;
  height: 400px; /* Adjust height as needed */

  .map-section {
    flex: 1; /* Occupies half of the container */
    overflow: hidden; /* Ensures the map respects the border radius */
  }

  .bottom-section {
    padding: 5%;
    text-align: left;
    display: flex;
    flex-direction: column;
    gap: 8px; /* Adds spacing between items */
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

export const RulesWrapper = styled.div`
  background-color: ${colors.white};
  border-radius: 14px;
  overflow: hidden; /* Ensure content like the image is clipped within the border */
  position: relative; /* Positioning for absolute children if necessary */

  padding: 5%;

  .listing {
    padding: 5%;
  }
`;

export const StyledDrawer = styled(Drawer)`
  .MuiDrawer-paper {
    border-radius: 20px 20px 0 0; /* Apply border radius to the top corners */
    height: ${(props) => (props.type === "drawer2" ? "45%" : "30%")};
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
`;

export const ScheduleWrapper = styled.div`
  background-color: ${colors.white};
  padding: 5%;
  border-radius: 16px;
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(80px, 1fr));
  gap: 1rem;
  justify-content: start;
  .item-schedule {
    text-align: center;
    background-color: ${colors.naturalSoftest};
    border: 1px solid ${colors.outlineBold};
    padding: 15%;
    border-radius: 15px;
    width: fit-content;
  }
  overflow-y: auto;
`;

export const TabSection = styled.div`
  text-align: center;
  .MuiDrawer-paper {
    height: 65%;
  }
  .tab-buttons {
    display: flex;
    flex-direction: row;
    overflow-x: hidden; /* Hide horizontal scrollbar */
    scroll-behavior: smooth; /* Enable smooth scrolling */
    width: 100%;
  }
  .tab-div {
    flex: 0 0 33.33%; /* Each tab takes 1/3 of the container width */
    padding: 5%;
    box-sizing: border-box; /* Ensure padding is included in the width */
    text-align: center;
    cursor: pointer;
  }
  .active {
    border-bottom: 1px solid ${colors.blue700};
    color: ${colors.blue700};
  }
`;

export const TabSectionWithNavigation = styled(TabSection)`
  position: relative;
  .nav-button {
    position: absolute;
    top: 50%;
    transform: translateY(-50%);
    background: rgba(255, 255, 255, 0.8);
    border: none;
    cursor: pointer;
    padding: 10px;
    z-index: 1;
  }
  .nav-button.left {
    left: 0;
  }
  .nav-button.right {
    right: 0;
  }
`;