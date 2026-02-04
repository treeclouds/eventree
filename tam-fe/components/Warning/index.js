import React, { useState } from "react";
import { Overlay, AlertBox } from "./element"; // Assuming the styles are in a separate file
import Gap from "../Gap";
import { useRouter } from "next/router";

const Warning = ({
  header,
  body,
  cancelNo,
  cancelYes,
  handleCancel,
}) => {
  const router = useRouter();

  const handleBackClick = () => {
    router.back(); // Navigate to the previous page
  };
  return (
    <div>
      <Overlay />
      <AlertBox>
        <p className="body-01 bold">{header}</p>
        <p>{body}</p>
        <Gap height="1rem" />
        <hr />
        <div className="section-button">
          <div className="body-01 no" onClick={handleCancel}>
            {cancelNo}
          </div>
          <div className="body-01 yes" onClick={handleBackClick}>
            {cancelYes}
          </div>
        </div>
      </AlertBox>
    </div>
  );
};

export default Warning;
