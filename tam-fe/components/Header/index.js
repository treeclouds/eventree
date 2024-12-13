import React from "react";
import { Wrapper } from "./element";

const Header = () => {
  return (
    <Wrapper>
      <div className="left-section">
        <div>
          <img src="/icons/logo-toyota.svg" alt="Logo" />
        </div>
        <div className="title-header">
          <img src="/icons/logo-text.svg" alt="Logo" />
        </div>
      </div>
      <div className="right-section">
        <div>
          <img src="/icons/help-circle.svg" alt="help-circle" />
        </div>
        <div>
          <img src="/icons/hamburger-icon.svg" alt="hamburger" />
        </div>
      </div>
    </Wrapper>
  );
};

export default Header;
