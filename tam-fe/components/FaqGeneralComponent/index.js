import React from "react";
import {
  Wrapper,
  Section,
  HeaderFaq,
  FaqCard,
  Divider,
  FaqListNumber,
} from "./element";
import Gap from "../Gap";
const FaqGeneralComponent = () => {
  return (
    <Wrapper>
      <Gap height="1rem" />
      <Section id="section-1">
        <Gap height="1rem" />
        <HeaderFaq href="/faq">
          <img src="/icons/right-arrow.svg" alt="Logo" />
          <p className="body-01 mx-auto">FAQ</p>
        </HeaderFaq>
        <p className="title-main py-3">General</p>
        <FaqCard>
          <p className="color-brandPrimaryBold heading-06 p-3">
            How to login on Toyota Dealer Convention 2025 from email link?
          </p>
          <Divider></Divider>
          <FaqListNumber>
            <li>
              Open the email from the Toyota Dealer Convention 2025 and click on
              the link provided.
            </li>
            <li>
              Your username has been automatically filled in, and please log in
              using the password provided via your email.
            </li>
            <li>
              If this is your first time, you will need to confirm several
              things before you can log in to the website.
            </li>
            <li>
              If you have already confirmed your meal preference, you can press
              the finish button. Then, you will go to the main page of the
              Toyota Dealer Convention website.
            </li>
            <li>
              Congratulations, you have entered the Toyota Dealer Convention
              2025 website!
            </li>
          </FaqListNumber>
        </FaqCard>
        <FaqCard className="margin-top">
          <p className="color-brandPrimaryBold heading-06 p-3">
            How to login on Toyota Dealer Convention 2025 from browser?
          </p>
          <Divider></Divider>
          <FaqListNumber>
            <li>
              Go to www.toyotadealerconvention.com. You will be directed to the
              login page.
            </li>
            <li>
              Please enter the email address you registered at the Toyota Dealer
              Convention, complete the password, and press the enter button.
            </li>
            <li>
              If this is your first time, you will need to confirm several
              things before you can log in to the website.
            </li>
            <li>
              If you have already confirmed your meal preference, you can press
              the finish button. Then, you will go to the main page of the
              Toyota Dealer Convention website.
            </li>
          </FaqListNumber>
        </FaqCard>

        <FaqCard className="margin-top">
          <p className="color-brandPrimaryBold heading-06 p-3">
            How to download your event pass?
          </p>
          <Divider></Divider>
          <FaqListNumber>
            <li>Go to www.toyotadealerconvention.com</li>
            <li>Fill in your Email and Password</li>
            <li>Enable [√] Remember Me to make your next login faster</li>
            <li>Click Login</li>
            <li>On the homepage, click the Access Pass button</li>
            <li>
              On your Access Pass button on your homepage, you will have your
              personalized QR Code, which we call a QR Code Access Pass
            </li>
            <li>To download, click the download symbol</li>
            <li>Save it to your folder so it’s easy to access</li>
          </FaqListNumber>
        </FaqCard>
      </Section>
    </Wrapper>
  );
};

export default FaqGeneralComponent;
