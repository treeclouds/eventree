import React from "react";
import { Overlay, AlertBox, Divider } from "./element"; // Assuming the styles are in a separate file

const WarningSpouse = ({ cancelWarning }) => {
  return (
    <div>
      <Overlay />
      <AlertBox>
        <div className="p-3">
          <>
            <p className="body-01 bold pt-2">You’re logged out</p>
            <p className="body-02 pt-3">
              To log in again, please check your email inbox and use the log in
              button/link
            </p>
          </>
        </div>
        <Divider />
        <div className="body-01 py-3 dim" onClick={cancelWarning}>
          Ok, understand
        </div>
      </AlertBox>
    </div>
  );
};

export default WarningSpouse;
