import { colors } from "@/utils/colors";
import styled from "styled-components";

export const Wrapper = styled.div`
  display: flex;
  flex-direction: row;
  justify-content: space-between;
  align-items: center;
  padding: 5% 5%;

  .left-section {
    display: flex;
    flex-direction: row;
    align-items: center;
    gap: 1rem;
  }

  .right-section {
    display: flex;
    gap: 1rem;
    flex-direction: row;
  }
`;
