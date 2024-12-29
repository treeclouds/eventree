import { colors } from "@/utils/colors";
import styled from "styled-components";
import { Drawer } from "@mui/material";

export const HeaderFaq = styled.div`
  display: flex;
  align-items: center;
  padding: .5rem 0;
`;

export const ProfileCardWrapper = styled.div`
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: .625rem;

  .item-1 { grid-column: 1/3; }
  .item-2 { grid-column: 1/2; }
  .item-3 { grid-column: 2/3; }
`;

export const ProfileSettingItem = styled.div`
  padding: 1rem 0;
  margin-bottom: 1rem;
  border-bottom: 1px solid ${colors.outlineSoft};
`;

export const PaperCard = styled.div`
  display: flex;
  flex-direction: column;

  border-radius: 16px;
  background-color: ${colors.white};

  &.grid-col-2 {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
  }

  &.grid-col-3 {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
  }

  &.flex-direction-row { flex-direction: row; }
  &.margin-top { margin-top: 2.5rem; }
  &.p-3 { padding: 1rem; }

  div.grid-col-2 {
    display: grid;
    column-gap: 1rem;
    grid-template-columns: auto 1fr;
  }

  &.spouse-footer {
    position: fixed;
    bottom: 0;
    left: 0;
    width: 100%;

    border-radius: 0;
    padding: 1.5rem 1rem;
    box-shadow: 0px -5px 10px -2px #10182814;
  }
`;

export const Divider = styled.div`
  border-bottom: 1px solid ${colors.naturalSoftest};
`;

export const Wrapper = styled.div`
  padding: 0 5%;
  min-height: 100vh; /* Full viewport height */
  overflow-y: auto; /* Enable vertical scrolling */
  scroll-snap-type: y mandatory; /* Add scroll snapping */
  scroll-behavior: smooth;
  overflow-x: hidden;
`;

export const Section = styled.div`
  scroll-snap-align: start; /* Each section will snap to the start */
  display: flex;
  flex-direction: column;
  justify-content: flex-start; /* Ensure content is aligned at the top */
  margin-bottom: 2rem; /* Add space between sections for smooth transition */
`;

export const ButtonWrapper = styled.div`
  display: flex;
  column-gap: .75rem;
  
  padding: 0 1rem;
  padding-bottom: 1rem;
`;

export const ButtonFullW = styled.button`
  display: flex;
  align-items: center;
  justify-content: center;
  width: 100%;

  padding: .75rem 0;
  border-radius: 20px;

  &.button-primary-brandPrimaryBold {
    border: 1px solid ${colors.brandPrimaryBold};
    background-color: ${colors.brandPrimaryBold};
    color: ${colors.white};
  }
`;

export const AddressWrapper = styled.div`
  display: flex;
  flex-direction: column;
  row-gap: 1rem;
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

export const InputLayout = styled.div`
  display: flex;
  flex-direction: column;
  row-gap: .375rem;

  label {
    font-size: .875rem;
    font-weight: 500;
    line-height: 20px;
    color: ${colors.brandPrimaryBold};;
  }

  input {
    padding: .625rem .875rem;
    padding-left: 0;
    border: none;
    border-bottom: 1px solid ${colors.outlineBold};

    &::placeholder {
      color: ${colors.outlineBold};
    }

    &:focus-visible, &:focus {
      outline: none;
      border: none;
      border-bottom: 1px solid ${colors.outlineBold};
    }
  }
`;

export const RadioLanguage = styled.div`
  display: flex;
  justify-content: space-between;
  align-items: center;

  padding: .5rem 0;
`;

export const RadioSpouse = styled.div`
  display: flex;
  justify-content: space-between;
  align-items: center;

  p.active {
    color: ${colors.brandPrimaryBold};
  }
`;