import styled from "styled-components";
import { screensize } from "@/utils/screen";

export const Container = styled.div`
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
  min-height: 100vh;
  background-size: cover;
  background-image: url("/images/loading-bg.png"); /* Use the image from public/images */
  padding: 20px;
`;

export const Logo = styled.div`
  margin-bottom: 1.5rem;
  text-align: center;
  
  img, svg {
    width: 120px;
    height: auto;
    object-fit: contain;
  }
`;

export const LoadingText = styled.div`
  text-align: center;
  
  h2 {
    font-size: 24px;
    color: #333;
    font-weight: 400;
    margin-bottom: 0.5rem;
  }
  
  p {
    color: #666;
    margin: 0;
  }
`;

export const MessageText = styled.div`
  text-align: center;
  margin-top: 2rem;
  
  h2 {
    font-size: 24px;
    color: #333;
    font-weight: 400;
    margin-bottom: 1rem;
  }
  
  p {
    font-size: 18px;
    color: #666;
    margin: 0;
    line-height: 1.5;
  }
`;

export const Form = styled.form`
  display: flex;
  flex-direction: column;
  align-items: center;
  width: 100%;
  max-width: 400px;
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

export const EmailButton = styled.a`
  display: inline-block;
  margin-top: 1.5rem;
  padding: 12px 24px;
  background-color: #ff5733;
  color: white;
  border-radius: 8px;
  text-decoration: none;
  font-size: 16px;
  font-weight: 500;
  transition: background-color 0.2s;
  
  &:hover {
    background-color: #e64a2e;
  }
  
  &:active {
    background-color: #cc4229;
  }
`;
