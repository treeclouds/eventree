import { colors } from "@/utils/colors";
import styled from "styled-components";

export const Wrapper = styled.div`
  display: flex;
  flex-direction: row;
  justify-content: space-between;
  align-items: center;

  .left-section {
    display: flex;
    flex-direction: row;
    align-items: center;
    gap: 1rem;
  }
  .title-header {
    color: ${colors.red1};

    p {
      font-size: 1.5rem; /* 24px converted to rem (assuming root font size is 16px) */
      font-style: normal;
      font-weight: 900;
      line-height: 1.5rem; /* Matches font size for 100% line height */
      letter-spacing: -0.06rem; /* -0.96px converted to rem */
    }

    label {
      font-size: 0.875rem; /* 14px converted to rem */
      font-style: normal;
      font-weight: 900;
      line-height: 0.875rem; /* Matches font size for 116.667% line height */
      letter-spacing: -0.015rem; /* -0.24px converted to rem */
      display: block; /* Ensures each label starts on a new line */
      margin-bottom: 0.25rem; /* 4px converted to rem */
    }

    /* Add specific spacing for the last label (2025) */
    label:last-of-type {
      margin-top: -0.25rem; /* -2px converted to rem */
    }
  }

  .right-section {
    display: flex;
    gap: 1rem;
    flex-direction: row;
  }
`;
