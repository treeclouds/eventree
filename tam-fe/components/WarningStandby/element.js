import { colors } from "@/utils/colors";
import styled from "styled-components";

export const Overlay = styled.div`
  position: fixed;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background-color: rgba(0, 0, 0, 0.5); /* Black background with transparency */
  z-index: 999; /* Ensure it's above other content */
`;

export const AlertBox = styled.div`
  position: fixed;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  background-color: white;
  border-radius: 10px;
  box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
  z-index: 1000; /* Make sure it's above the overlay */
  width: 300px; /* Set the width of the alert box */
  text-align: center;
  .section-button {
    display: flex;
    flex-direction: row;
    justify-content: space-between;
    width: 100%;
    margin: 5% 0;
    text-align: center;
  }
  .no {
    color: ${colors.brandPrimaryBold};
  }
`;

export const Divider = styled.div`
  border-bottom: 1px solid ${colors.outlineSoft};
`;
