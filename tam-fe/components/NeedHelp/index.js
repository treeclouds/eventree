import React from "react";
import { Gap } from "..";
import { StyledDrawer } from "./element";

const NeedHelp = ({ anchor = "bottom", drawerName, activeDrawer, setActiveDrawer }) => {
  const toggleDrawer = (drawerId) => {
    setActiveDrawer((prevDrawer) =>
      prevDrawer === drawerId ? null : drawerId
    );
  };
  
  return (
    <StyledDrawer
      anchor={anchor}
      open={activeDrawer === `${drawerName}`}
      onClose={() => toggleDrawer(`${drawerName}`)}
    >
      <div style={{ padding: "20px" }}>
        <p className="body-01" style={{ textAlign: "center" }}>
          Need Help?
        </p>
        <Gap height="1rem" />
        <p className="heading-01" style={{ textAlign: "left" }}>
          You can call or chat us
        </p>
        <Gap height="1rem" />
        <div className="content-pic">
          <div className="flex-inline gap-1">
            <img src={"/icons/phone.svg"} alt="phone" />
            <p>Call PIC</p>
          </div>
          <img src={"/icons/chevron-right.svg"} alt="phone" />
        </div>
        <Gap height="1rem" />

        <div className="content-pic">
          <div className="flex-inline gap-1">
            <img src={"/icons/whatsapp.svg"} alt="phone" />
            <p>WhatsApp PIC</p>
          </div>
          <img src={"/icons/chevron-right.svg"} alt="phone" />
        </div>
      </div>
    </StyledDrawer>
  );
};

export default NeedHelp;
