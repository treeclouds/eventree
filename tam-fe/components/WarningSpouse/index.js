import React, { useState } from "react";
import { Overlay, AlertBox, Divider } from "./element"; // Assuming the styles are in a separate file
import Gap from "../Gap";
import { useRouter } from "next/router";

const WarningSpouse = ({ attend, handleCancel }) => {
  const router = useRouter();

  const handleContinue = () => {
    router.push("/mealplan"); // Navigate to the previous page
  };

  const handleContinue = () => {
    handleCancel();
    router.push('/meal');
  };

  return (
    <div>
      <Overlay />
      <AlertBox>
        <div className="p-3">
          {attend && (
            <>
              <p className="body-01 bold pt-2">The invitation has been sent.</p>
              <p className="body-02 pt-3">Please check the inbox of:</p>
              <p className="body-01 color-brandPrimaryBold bold pt-3">
                dellanatalia@gmail.com
              </p>
              <p className="body-02 pt-3">to login using the attached link</p>
            </>
          )}
          {!attend && (
            <p className="body-01 bold pt-2">
              We will not send invitation to your spouse.
            </p>
          )}
        </div>
        <Divider />
        <div className="body-01 py-3" onClick={handleContinue}>
          Continue
        </div>
      </AlertBox>
    </div>
  );
};

export default WarningSpouse;
