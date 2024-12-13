import styled from "styled-components";
import { screensize } from "@/utils/screen";

export const Container = styled.div`
  display: grid;
  justify-content: center;
  align-items: center;
  height: 100vh;

  @media ${screensize.desktopUp} {
    /* Any desktop-specific styles can go here */
  }
`;

export const Form = styled.form`
  background-color: #fff;
  padding: 2rem;
  border-radius: 8px;
  width: 100%;
  height: 100vh;
  p {
    font-family: "Inter", sans-serif;
    font-size: 0.875rem; /* 14px / 16px = 0.875rem */
    font-weight: 600;
    line-height: 1.25rem; /* 20px / 16px = 1.25rem */
    text-align: left;
  }
`;

export const Title = styled.h1`
  text-align: center;
  margin-bottom: 1.5rem;
  font-size: 24px;
  color: #333;

  @media ${screensize.tabletUp} {
    font-size: 22px;
  }

  @media ${screensize.mobile} {
    font-size: 20px;
    margin-bottom: 1rem;
  }
`;

export const Input = styled.input`
  width: 100%;
  padding: 12px;
  margin: 8px 0;
  border: 1px solid #ddd;
  border-radius: 4px;
  font-size: 16px;
  color: #333;

  &:focus {
    outline: none;
    border-color: #5c9fff;
  }

  &::placeholder {
    color: #888;
  }

  /* Adjust padding and font size for smaller screens */
  @media ${screensize.tabletUp} {
    font-size: 14px;
    padding: 10px;
  }

  @media ${screensize.mobile} {
    font-size: 14px;
    padding: 8px;
  }
`;
export const StyledSelect = styled.select`
  width: 100%;
  padding: 12px;
  margin: 8px 0;
  border: 1px solid #ddd;
  border-radius: 4px;
  font-size: 16px;
  color: #333;
  background-color: #fff; /* Optional: to give a clear background color */

  &:focus {
    outline: none;
    border-color: #5c9fff;
  }

  /* Adjust padding and font size for smaller screens */
  @media ${screensize.tabletUp} {
    font-size: 14px;
    padding: 10px;
  }

  @media ${screensize.mobile} {
    font-size: 14px;
    padding: 8px;
  }
`;

export const Button = styled.button`
  width: 100%;
  padding: 12px;
  margin-top: 1rem;
  background-color: #5c9fff;
  color: #fff;
  border: none;
  border-radius: 4px;
  font-size: 16px;
  cursor: pointer;

  &:hover {
    background-color: #4a8dd1;
  }

  &:focus {
    outline: none;
  }

  /* Adjust button styles for tablet and mobile */
  @media ${screensize.tabletUp} {
    font-size: 14px;
    padding: 10px;
  }

  @media ${screensize.mobile} {
    font-size: 14px;
    padding: 8px;
  }
`;
