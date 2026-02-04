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

  /* IMAGE BASE */
  background-image: url(${({ bgImage }) => bgImage});
  background-size: cover;
  background-position: center;

  display: flex;
  flex-direction: column;
  justify-content: space-between;

  /* ===== LAYER 1: VIGNETTE DARK (BAWAH) ===== */
  &::after {
    content: "";
    position: absolute;
    inset: 0;
    border-radius: inherit;
    pointer-events: none;
    z-index: 1;
    background: linear-gradient(
      to bottom,
      rgba(0, 0, 0, 0) 30%,
      rgba(0, 0, 0, 0.4) 60%,
      rgba(0, 0, 0, 0.8) 100%
    );
  }

  /* ===== LAYER 2: WHITE OVERLAY (TOP-LEFT) - SESUAI FIGMA ===== */
  &::before {
    content: "";
    position: absolute;
    inset: 0;
    border-radius: inherit;
    pointer-events: none;
    z-index: 2;
    background: linear-gradient(
      135deg,
      rgba(255, 255, 255, 0.6) 0%,
      rgba(255, 255, 255, 0.2) 25%,
      rgba(255, 255, 255, 0) 60%
    );
    mix-blend-mode: overlay; 
  }

  &.no-clip::before {
    opacity: 0;
  }

  /* CONTENT ABOVE EFFECT */
  > * {
    position: relative;
    z-index: 3;
  }

  /* STATUS: FINISHED */
  &.finished {
    cursor: default;
    filter: grayscale(100%) brightness(1); /* Sesuai kode awal Anda */

    .badge-finished {
      background: rgba(0, 0, 0, 0.2); /* Sesuai kode awal Anda */
    }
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

  /* BADGE FINISHED (KODE AWAL ANDA - TIDAK DIRUBAH) */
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

  /* CONTENT AREA */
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

  /* FOOTER BOX (TANPA BLUR) */
  .footer {
    font-family: Avenir;
    padding: 14px 8px;
    background: rgba(255, 255, 255, 0.25);
    color: #fff;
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
    
    span {
      white-space: pre-line;
      text-align: center;
    }
  }
`;