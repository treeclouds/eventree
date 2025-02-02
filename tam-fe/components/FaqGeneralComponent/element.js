import { colors } from "@/utils/colors";
import styled from "styled-components";

export const HeaderFaq = styled.a`
  display: flex;
  align-items: center;
  padding: .5rem 0;
`;

export const FaqCard = styled.div`
  display: flex;
  flex-direction: column;

  border-radius: 16px;
  background-color: ${colors.white};

  &.margin-top {
    margin-top: 2.5rem;
  }
`;

export const FaqListNumber = styled.ol`
  padding: 1rem;
  padding-left: 2rem;

  line-height: 20px;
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
