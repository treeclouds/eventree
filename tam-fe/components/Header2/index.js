import React from "react";
import { Wrapper } from "./element";
import Gap from "../Gap";

const Header = () => {
  return (
    <Wrapper>
      <div className="left-section">
        <div>
          <img src="/icons/logo-toyota.svg" alt="Logo" />
        </div>
        <div className="title-header">
          <p>TOYOTA</p>
          <label>DEALER CONVENTION</label>
          <label>2025</label>
        </div>
      </div>
      <div className="right-section"></div>
    </Wrapper>
  );
};

export default Header;
