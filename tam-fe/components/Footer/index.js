import React from "react";
import LockIcon from "@mui/icons-material/Lock";
import styled from "styled-components";
import { colors } from "@mui/material";

const WrapperFooter = styled.div`
  display: flex;
  flex-direction: row;
  align-items: center; /* Vertically center the items */
  justify-content: center; /* Horizontally center the items */
  margin: 0 auto;
  width: 100%;
  border-top: 1px solid #eaeaea;
  padding-bottom: 2rem;
`;

const Footer = () => {
  return (
    <WrapperFooter>
      <LockIcon fontSize="small" />
      <p>toyotadealerconvention.com</p>
    </WrapperFooter>
  );
};

export default Footer;
