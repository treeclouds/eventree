import styled from "styled-components";
import { screensize } from "@/utils/screen";

export const Container = styled.div`
  display: flex;
  justify-content: center;
  align-items: center;
  height: 100vh;
  background-color: #f7f7f7;

  @media ${screensize.desktopUp} {
    /* Any desktop-specific styles can go here */
  }
`;

export const Form = styled.form`
  background-color: #fff;
  padding: 2rem;
  border-radius: 8px;
  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
  width: 100%;
  max-width: 400px;

  /* Tablet and mobile responsiveness */
  @media ${screensize.tabletUp} {
    max-width: 350px;
    padding: 1.5rem;
  }

  @media ${screensize.mobile} {
    max-width: 320px;
    padding: 1rem;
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
