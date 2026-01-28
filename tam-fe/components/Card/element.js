import { colors } from "@/utils/colors";
import styled from "styled-components";

export const WrapperCard = styled.div`
  position: relative;
  height: 340px;
  width: ${({ maxWidth }) => maxWidth || "280px"};
  border-radius: 20px;
  padding: 20px;
  color: #fff;
  cursor: pointer;
  overflow: hidden;

  /* IMAGE */
  background-image: url(${({ bgImage }) => bgImage});
  background-size: cover;
  background-position: center;

  display: flex;
  flex-direction: column;
  justify-content: space-between;

  /* ===== FULL VIGNETTE (NO INSET, NO GAP) ===== */
  &::after {
    content: "";
    position: absolute;
    inset: 0;
    border-radius: inherit;
    pointer-events: none;
    z-index: 1;

    background:
      radial-gradient(
        circle at center,
        rgba(0, 0, 0, 0) 40%,
        rgba(0, 0, 0, 0.55) 100%
      ),
      linear-gradient(
        to bottom,
        rgba(0, 0, 0, 0.25) 0%,
        rgba(0, 0, 0, 0.45) 45%,
        rgba(0, 0, 0, 0.8) 100%
      );
  }



    &.finished {
    cursor: default;

    /* Abu-abuin image */
    filter: grayscale(100%) brightness(1);

    /* Badge finished tetap jelas */
    .badge-finished {
      background: rgba(0, 0, 0, 0.2);
    }
  }


  /* ===== TOP-LEFT CORNER SEPARATOR (SMOOTH BROKEN) ===== */
  &::before {
    content: "";
    position: absolute;
    inset: 0;
    border-radius: inherit;
    pointer-events: none;
    z-index: 2;

    background: linear-gradient(
      135deg,
      rgba(255,255,255,0.18) 0%,
      rgba(255,255,255,0.10) 5%,
      rgba(255,255,255,0.1) 70%,
      rgba(255,255,255,0.1) 100%
    );

    clip-path: polygon(
      29% 0,
      100% 0,
      100% 20%,
      100% 80%,
      100% 100%,
      0 100%,
      0% 80%,
      0 45%
    );

    filter: blur(6px);
    opacity: 0.8;
  }

  &.no-clip::before {
    clip-path: none;
    filter: none;      /* optional: biar clean */
    opacity: 0;        /* optional: ilang total */
  }



  /* CONTENT ABOVE EFFECT */
  > * {
    position: relative;
    z-index: 3;
  }

  &.disabled {
    filter: grayscale(100%);
    cursor: not-allowed;
  }

  /* UP NEXT BADGE */
  .badge-up-next {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    padding: 6px 14px;
    background: rgba(0, 0, 0, 0.2);
    backdrop-filter: blur(2px);
    border-radius: 999px;
    font-size: 14px;
    font-weight: 500;
    width: fit-content;

    .dot {
      width: 10px;
      height: 10px;
      background: #2cff9a;
      border-radius: 50%;
    }
  }

  /* CONTENT */
  .content {
    margin-top: auto;
    margin-bottom: 14px;
  }


  .title {
    font-size: 24px;
    font-weight: 300;
    line-height: 1.2;
    margin-bottom: 8px;
  }

  .location {
    font-size: 14px;
    opacity: 0.9;

    white-space: nowrap;
    overflow: hidden;
    text-overflow: ellipsis;

    width: 100%;
  }
    
.badge-finished {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    padding: 6px 14px;
    background: rgba(139, 116, 116, 0.1);
    backdrop-filter: blur(2px);
    border-radius: 999px;
    font-size: 14px;
    font-weight: 500;
    width: fit-content;

    .dot {
      width: 10px;
      height: 10px;
      background: #2cff9a;
      border-radius: 50%;
    }
  }


  /* FOOTER */
  .footer {
    font-family: Avenir;
    padding: 14px 8px;
    background: rgba(255, 255, 255, 0.25);
    color: #fff;
    backdrop-filter: blur(0.5px);
    border-radius: 8px;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 16px;
    font-size: 14px;
    font-weight: 400;
    .divider {
      width: 1px;
      height: 30px;
      background: rgba(255, 255, 255, 0.3);
    }
    .date {
      display: flex;
      flex-direction: column;
      align-items: center;
      line-height: 1.2;
    }

  }

`;
