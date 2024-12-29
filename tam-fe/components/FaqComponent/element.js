import { colors } from "@/utils/colors";
import styled from "styled-components";

export const HeaderFaq = styled.a`
  display: flex;
  align-items: center;
  padding: .5rem 0;
`;

export const FaqItem = styled.a`
  display: flex;
  justify-content: space-between;
  align-items: center;

  padding: 1rem 0;
  margin-bottom: 1rem;
  border-bottom: 1px solid ${colors.outlineSoft};

  &.disabled {
    background-color: ${colors.outlineSoft};
  }
`;

export const Wrapper = styled.div`
  padding: 0 5%;
  height: 100vh; /* Full viewport height */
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
