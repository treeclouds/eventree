import { colors } from "@/utils/colors";
import styled from "styled-components";

export const Wrapper = styled.div`
  padding: 0 5%;

  p {
    color: ${colors.textSubtle};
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

  .item {
    display: grid;
    grid-template-columns: 10% auto 10%;
    column-gap: 1rem;
    align-items: center;
    border-radius: 14px;
    background-color: ${colors.white};
    padding: 3% 3%;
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
