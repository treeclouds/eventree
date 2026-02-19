// element.js (styling tambahan)
import { colors } from "@/utils/colors";
import styled from "styled-components";
export const Wrapper = styled.div`
  padding: 0 5%;

  p {
    color: ${colors.textSubtle};
  }

  .category-container {
    display: flex;
    align-items: center;
    margin-right: 8px;
  }

  /* ===== CATEGORY BUTTON ===== */
  .item,
  .active {
    display: inline-flex;
    align-items: center;
    justify-content: center;

    height: 36px;
    padding: 8px 16px 5px 20px; 
    border-radius: 30px;
    border: 1px solid black;
    cursor: pointer;
    margin-right: 8px;

    white-space: nowrap;
    flex: 0 0 auto;
  }

  .slick-track {
   gap: 5px; /* INI JARAK KIRI KANAN */
  }

  .active {
    background-color: ${colors.brandPrimaryBold};
    color: white;
  }

  /* ===== SLICK FIX ===== */
  .slick-slider {
    width: 100%;
  }

  .slick-list {
    overflow: hidden;
  }

  .slick-track {
    display: flex !important;
    align-items: center;
  }

  .slick-slide {
    width: auto !important;
  }
`;

export const ImageListWrapper = styled.div`
  display: grid;
  grid-template-columns: 1fr 1fr; /* Two columns with equal width */
  row-gap: 1rem; /* Space between rows */
  column-gap: 1rem; /* Space between columns */
  border-radius: 15px;
  width: 100%;
  overflow-y: auto;

  div:nth-child(even) {
    margin-top: 10px; /* Add top margin to odd images */
  }

  img {
    width: 100%; /* Makes the image follow the width of the div */
    height: 200px; /* Fixed height for consistent size */
    object-fit: cover; /* Ensure images cover the container */
    border-radius: 15px; /* Ensures the image respects the border-radius */
    cursor: pointer;
  }
`;




export const StyledArrow = styled.div`
  background-color: rgba(0, 0, 0, 0.5);
  border-radius: 50%;
  color: white;
  position: absolute;
  z-index: 1000;

  /* For previous (left) arrow */
  &.slick-prev {
    left: 5%; /* Position left arrow at 10% from the left */
    margin-top: 60.3%;
  }

  /* For next (right) arrow */
  &.slick-next {
    right: 5%; /* Position right arrow at 10% from the right */
    margin-top: 60.3%;
  }
`;

export const ImageContainer = styled.div`
  width: 100%; /* or any specific width you want */
  height: 0;
  padding-bottom: 100%; /* This sets the height to be equal to the width (1:1 aspect ratio) */
  position: relative;

  img {
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    object-fit: cover; /* Maintain aspect ratio while fitting inside the container */
  }
`;

export const CategoryWrapper =styled.div`



`