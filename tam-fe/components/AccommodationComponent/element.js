import { colors } from "@/utils/colors";
import styled from "styled-components";
import { Drawer } from "@mui/material";

export const HeaderWrapper = styled.div`
  display: grid;
  padding: 5%;
  background-image: url("/images/program-bg.png");
  background-size: cover;
  background-position: center;
  background-repeat: no-repeat;
  height: 250px;
  color: ${colors.white};

  grid-template-rows: auto 1fr auto;
  align-items: end;

  .title-section {
    align-self: end;
  }

  .info-data {
    border-radius: 100px;
    display: flex;
    height: 32px;
    padding: 6px 12px;
    justify-content: center;
    align-items: center;
    gap: 6px;
    width: max-content;
    background: rgba(26, 26, 26, 0.6);
  }
`;

export const ContentWrapper = styled.div`
  flex: 1;
  overflow-y: auto;
  height: 98vh;
  padding: 5%;

  .img-section {
    height: 300px;

    img {
      height: 300px;
      width: 100%;
      border-radius: 14px;
      object-fit: fill;
    }
  }

  .rundown-wrapper {
    display: flex;
    justify-content: space-between;
    align-items: center;
    width: 100%;
    border-bottom: 1px solid ${colors.outlineSoft};
    padding: 5% 0;
  }
`;

export const ButtonWrapper = styled.div`
  position: sticky;
  bottom: 0;
  z-index: 999;
  background-color: #fff;
  box-shadow: 0 -2px 5px rgba(0, 0, 0, 0.1);
  text-align: center;
  padding: 5%;
`;

export const LocationWrapper = styled.div`
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 2px;
  .right-location {
    border-radius: 0 14px 14px 0;
    padding: 1rem;
    background-color: ${colors.white};
    text-align: right;
  }

  .left-location {
    border-radius: 14px 0 0 14px;
    padding: 1rem;
    background-color: ${colors.white};
    text-align: left;
  }
`;

export const InstructionsWrapper = styled.div`
  display: grid;
  background-color: ${colors.white};
  border-radius: 14px;
  padding: 5%;
  font-weight: 300;

  ul {
    list-style-type: disc;
    padding-left: 20px;
  }

  li {
    margin: 8px 0;
  }
`;

export const MapWrapper = styled.div`
  display: flex;
  flex-direction: column;
  background-color: ${colors.white};
  border-radius: 14px;
  overflow: hidden;
  padding: 0;
  width: 100%;
  height: 400px;

  .map-section {
    flex: 1;
    overflow: hidden;
  }

  .bottom-section {
    padding: 5%;
    text-align: left;
    display: flex;
    flex-direction: column;
    gap: 8px;
  }
`;

export const SeatingLayoutWrapper = styled.div`
  display: grid;
  background-color: ${colors.white};
  border-radius: 14px;
  .top-location,
  .bottom-location {
    padding: 5%;
    display: flex;
    flex-direction: row;
    gap: 1rem;
    align-items: center;
  }
`;

export const DressCodeWrapper = styled.div`
  background-color: ${colors.white};
  border-radius: 14px;
  overflow: hidden;
  position: relative;

  img {
    width: 100%;
    height: auto;
    border-radius: 14px 14px 0 0;
  }
  .listing {
    padding: 5%;
  }
  .dress-code-section {
    padding: 5% 5% 0 5%;
  }

  .dress-code-section li {
    margin-bottom: 10px;
  }
`;

export const RulesWrapper = styled.div`
  background-color: ${colors.white};
  border-radius: 14px;
  overflow: hidden;
  position: relative;

  padding: 5%;

  .listing {
    padding: 5%;
  }
`;

export const StyledDrawer = styled(Drawer)`
  .MuiDrawer-paper {
    border-radius: 20px 20px 0 0;
    height: ${(props) => (props.type === "drawer2" ? "45%" : "30%")};
    width: 100%;
    position: fixed;
    bottom: 0;
    box-shadow: 0px -2px 10px rgba(0, 0, 0, 0.2);
  }
  .content-pic {
    display: flex;
    flex-direction: row;
    justify-content: space-between;
    align-items: center;
    background-color: ${colors.backgroundAlt};
    border-radius: 14px;
    padding: 5%;
  }
`;

export const ScheduleWrapper = styled.div`
  background-color: ${colors.white};
  padding: 5%;
  border-radius: 16px;
  display: flex;
  flex-wrap: wrap;
  gap: 0.8rem;
  justify-content: flex-start;
  overflow-y: auto;

  .item-schedule {
    text-align: center;
    background-color: ${colors.naturalSoftest};
    border: 1px solid ${colors.outlineBold};
    padding: 0.8rem 1.2rem;
    border-radius: 12px;
    white-space: nowrap;
    flex: 0 0 auto;
  }
`;

// Styling baru untuk Coming Soon label
export const ComingSoonLabel = styled.span`
  display: inline-flex;
  align-items: center;
  padding: 6px 14px;
  border-radius: 20px;
  font-size: 12px;
  font-weight: 600;
  background: linear-gradient(135deg, #f0f9ff 0%, #e0f2fe 100%);
  color: #0369a1;
  border: 1.5px solid #bae6fd;
  box-shadow: 0 2px 4px rgba(2, 132, 199, 0.1);
  letter-spacing: 0.3px;
  text-transform: uppercase;
  white-space: nowrap;
  height: fit-content;
  margin-bottom: 12px;
  position: relative;
  overflow: hidden;

  &::before {
    content: '';
    position: absolute;
    top: 0;
    left: -100%;
    width: 100%;
    height: 100%;
    background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.3), transparent);
    animation: shimmer 2s infinite;
  }

  @keyframes shimmer {
    0% { left: -100%; }
    100% { left: 100%; }
  }
`;

export const TabSection = styled.div`
  text-align: center;
  .MuiDrawer-paper {
    height: 65%;
  }
  .tab-buttons {
    display: flex;
    flex-direction: row;
    overflow-x: hidden;
    scroll-behavior: smooth;
    width: 100%;
  }
  .tab-div {
    flex: 0 0 33.33%;
    padding: 5%;
    box-sizing: border-box;
    text-align: center;
    cursor: pointer;
  }
  .active {
    border-bottom: 1px solid ${colors.blue700};
    color: ${colors.blue700};
  }
`;

export const TabSectionWithNavigation = styled(TabSection)`
  position: relative;
  .nav-button {
    position: absolute;
    top: 50%;
    transform: translateY(-50%);
    background: rgba(255, 255, 255, 0.8);
    border: none;
    cursor: pointer;
    padding: 10px;
    z-index: 1;
  }
  .nav-button.left {
    left: 0;
  }
  .nav-button.right {
    right: 0;
  }

  .shuttle-info-header {
    display: flex;
    align-items: center;
    gap: 0.6rem;
    flex-wrap: wrap;
  }
`;