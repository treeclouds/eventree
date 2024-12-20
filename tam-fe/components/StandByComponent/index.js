import React, { useState } from "react";
import { Container } from "./element";
import Gap from "../Gap";
import PhoneInTalkIcon from "@mui/icons-material/PhoneInTalk";
import { WarningStandby } from "..";
const StandBy = () => {
  const [warning, setWarning] = useState(true);
  const cancelWarning = () => {
    setWarning(false);
  };
  return (
    <>
      <Container>
        <Gap height="15rem" />

        <img src="/icons/logo-toyota-white.svg" alt="logo" />
        <Gap height="1rem" />

        <div style={{ padding: "0 15%" }}>
          <p className="title-standby">Please check your email to log-in</p>
        </div>
        <Gap height="15rem" />
        <div>
          <p className="help-text dim">Need help?</p>
          <div className="contact">
            <PhoneInTalkIcon fontSize="small" />
            contact us
          </div>
        </div>
      </Container>

      {warning && <WarningStandby cancelWarning={cancelWarning} />}
    </>
  );
};

export default StandBy;
