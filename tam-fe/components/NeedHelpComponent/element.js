import { colors } from "@/utils/colors";
import styled from "styled-components";

export const HeaderFaq = styled.a`
  display: flex;
  align-items: center;
  padding: .5rem 0;
`;

export const PaperCard = styled.div`
  display: flex;
  flex-direction: column;

  border-radius: 16px;
  background-color: ${colors.white};

  &.margin-top {
    margin-top: 2.5rem;
  }

  &.p-3 {
    padding: 1rem;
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

export const ButtonContact = styled.button`
  display: flex;
  align-items: center;
  justify-content: center;
  column-gap: .5rem;
  width: 100%;

  padding: .5rem 0;
  border-radius: 20px;
  background-color: transparent;

  &.button-alert {
    border: 1px solid ${colors.alert};
    background-color: ${colors.alert};
    color: ${colors.white};
  }

  &.button-tertiary-brandPrimaryBold {
    border: 1px solid ${colors.brandPrimaryBold};
    color: ${colors.brandPrimaryBold};
  }

  &.button-mw-80px { max-width: 80px; }
  &.button-mw-100px { max-width: 100px; }
  &.button-mh-30px { max-height: 30px; }
`;

export const AddressWrapper = styled.div`
  display: flex;
  flex-direction: column;
  row-gap: 1rem;
`;