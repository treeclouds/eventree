import styled from "styled-components";
import { screensize } from "@/utils/screen";
import { colors } from "@/utils/colors";
import { Drawer } from "@mui/material";

export const Wrapper = styled.div`
  padding: 0 5%;

  flex: 1; /* Fills available vertical space */
  padding: 1rem; /* Add spacing */
  overflow-y: auto; /* Enable scrolling if content overflows */

  @media ${screensize.desktopUp} {
    /* Any desktop-specific styles can go here */
  }
`;

export const SelectionWrapper = styled.div`
  display: flex;
  flex-direction: column;
  gap: 1rem;
  width: 100%;

  .item {
    width: 100%;
    max-width: none;
    border: 1px solid ${colors.grey200 || '#eee'};
    border-radius: 16px;
    padding: 1.5rem;
    background-color: ${colors.white};
    cursor: pointer;
    transition: all 0.2s ease-in-out;
    position: relative;

    &.selected {
      border-color: ${colors.blue700};
    }

    /* Container untuk icon-icon di bagian atas */
    .icon-container {
      display: flex;
      flex-direction: row;
      gap: 12px;
      margin-bottom: 1.5rem;
      
      img {
        width: 40px;
        height: 40px;
        object-fit: contain;
      }
    }

    /* Styling teks label */
    .label-text {
      font-size: 1.25rem;
      margin-bottom: 0.5rem;
    }

    /* Styling teks deskripsi */
    .description-text {
      color: #666;
      line-height: 1.5;
      
      strong {
        color: #333;
        font-weight: 600;
      }
    }

    /* Radio button indicator (bulatan di pojok kanan atas) */
    .radio-indicator {
      position: absolute;
      top: 1.5rem;
      right: 1.5rem;
      width: 24px;
      height: 24px;
      border: 2px solid #ccc;
      border-radius: 50%;
      
      &.active {
        border-color: ${colors.blue700};
        border-width: 7px; /* Simulasi radio terpilih */
      }
    }
  }
`;

export const HeaderRow = styled.div`
  display: flex;
  justify-content: space-between;
  align-items: center;
  width: 100%;
`;

export const ButtonWrapper = styled.div`
  position: fixed;
  bottom: 0;
  left: 0;
  right: 0;
  z-index: 999;
  background-color: #fff;
  box-shadow: 0 -2px 5px rgba(0, 0, 0, 0.1);
  text-align: center;
  padding: 1rem 5%;
`;

export const PageContainer = styled.div`
  display: flex;
  flex-direction: column;
  min-height: 80vh;
  position: relative;
`;

export const LoadingText = styled.div`
  text-align: center;
  margin-top: 1rem;

  h2 {
    font-size: 1.5rem;
    margin-bottom: 0.5rem;
  }

  p {
    color: #666;
  }
`;

export const Logo = styled.div`
  display: flex;
  justify-content: center;
  margin-bottom: 2rem;
`;

export const HeaderMealPlan = styled.div`
  display: flex;
  align-items: center;
  padding: 0.5rem 0;
`;

export const StyledDrawer = styled(Drawer)`
  .MuiDrawer-paper {
    border-radius: 20px 20px 0 0; /* Apply border radius to the top corners */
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
export const DrawerFooter = styled.div`
  padding: 1.5rem 1rem;
  box-shadow: 0px -5px 10px -2px #10182814;
`;
export const RadioLanguage = styled.div`
  display: flex;
  justify-content: space-between;
  align-items: center;

  padding: 0.5rem 0;
`;

