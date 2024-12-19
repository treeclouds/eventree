import React, { useEffect, useState } from "react";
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
  const handleClick = () => {
    const sections = [
      document.getElementById("section-1"),
      document.getElementById("section-2"),
      document.getElementById("section-3"),
      document.getElementById("section-4"),
    ];

    // Find the current section based on scroll position
    let currentSectionIndex = -1;
    for (let i = 0; i < sections.length; i++) {
      if (
        sections[i] &&
        sections[i].getBoundingClientRect().top <= window.innerHeight / 2
      ) {
        currentSectionIndex = i;
      }
    }

    // Logic to scroll and toggle button text
    if (currentSectionIndex === 3) {
      // If user is at Section 4, scroll back to Section 1
      sections[0].scrollIntoView({ behavior: "smooth" });
      setButtonText("See More");
    } else if (currentSectionIndex >= 0 && currentSectionIndex < 3) {
      // Scroll to the next section
      sections[currentSectionIndex + 1].scrollIntoView({ behavior: "smooth" });
      setButtonText(currentSectionIndex + 1 === 3 ? "Go to Top" : "See More");
    }
  };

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
            How to login on Toyota Dealer Convention 2024 from email link?
          </p>
          <Divider></Divider>
          <FaqListNumber>
            <li>
              Open the email from the Toyota Dealer Convention 2024 and click on
              the link provided
            </li>
            <li>
              Your username has been automatically filled in and please log in
              using the password provided via your email
            </li>
            <li>
              If this is your first time, you will be need to confirm several
              things before you can login to the website
            </li>
            <li>
              If you already confirmed your meal preference you can pressed the
              finish button, then you will go to the main page of the Toyota
              dealer convention website
            </li>
            <li>
              Congratulations, you have entered the Toyota Dealer Convention
              2024 website
            </li>
          </FaqListNumber>
        </FaqCard>
        <FaqCard className="margin-top">
          <p className="color-brandPrimaryBold heading-06 p-3">
            How to login on Toyota Dealer Convention 2024 from browser
          </p>
          <Divider></Divider>
          <FaqListNumber>
            <li>
              Go to www.toyotadealerconvention.com You will be direct to login
              page
            </li>
            <li>
              Please enter your email address that you registered at the Toyota
              Dealer Convention then complete the password and press the enter
              button
            </li>
            <li>
              If this is your first time, you will be need to confirm several
              things before you can login to the website
            </li>
            <li>
              If you already confirmed your meal preference you can pressed the
              finish button, then you will go to the main page of the Toyota
              dealer convention website
            </li>
          </FaqListNumber>
        </FaqCard>
        <FaqCard className="margin-top">
          <p className="color-brandPrimaryBold heading-06 p-3">
            How to download your event pass
          </p>
          <Divider></Divider>
          <FaqListNumber>
            <li>Go to www.toyotadealerconvention.com</li>
            <li>Fill your Email and Password</li>
            <li>Enable [√] Remember Me to fasten your next login</li>
            <li>Click Login</li>
            <li>In the home page click Access Pass button</li>
            <li>
              "On your Access Pass button on your homepage, you will have your
              personalized QR Code, which we call an QR code Access Pass
            </li>
            <li>To download you have to click the download symbol</li>
            <li>Save it to your folder so it’s easy to access"</li>
          </FaqListNumber>
        </FaqCard>
      </Section>
    </Wrapper>
  );
};

export default FaqGeneralComponent;
