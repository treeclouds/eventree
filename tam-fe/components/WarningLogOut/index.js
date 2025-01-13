import React, { useState } from "react";
import { Overlay, AlertBox } from "./element"; // Assuming the styles are in a separate file
import Gap from "../Gap";
import { useRouter } from "next/router";

const Warning = ({ message, handleCancel }) => {
  const router = useRouter();

  const handleBackClick = () => {
    router.push("/login"); // Navigate to the previous page
  };
  return (
    <div>
      <Overlay />
      <AlertBox>
        <p className="body-01 bold">Log out</p>
        <Gap height="1rem" />
        <p>Are you sure you want to log out?</p>
        <Gap height="1rem" />
        <hr />
        <div className="section-button">
          <div className="body-01 no" onClick={handleCancel}>
            No
          </div>
          <div className="body-01 yes" onClick={handleBackClick}>
            Yes
          </div>
        </div>
      </AlertBox>
    </div>
  );
};

export default Warning;
