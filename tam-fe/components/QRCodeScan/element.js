import { colors } from "@/utils/colors";
import styled from "styled-components";
import { Drawer } from "@mui/material";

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
