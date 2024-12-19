import React, { useEffect, useState } from "react";
import {
  Wrapper,
  Section,
  FaqItem,
  HeaderFaq,
} from "./element";
import Gap from "../Gap";
const FaqComponent = () => {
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
        <HeaderFaq href="home">
          <img src="/icons/right-arrow.svg" alt="Logo" />
          <p className="body-01 mx-auto">FAQ</p>
        </HeaderFaq>
        <Gap height="1rem" />
        <p className="title-main py-3">Have a question?</p>
        <Gap height="1.3rem" />
        <FaqItem href="faq/general">
          <p className="body-01">General</p>
          <img src="/icons/chevron-right.svg" alt="chevron" />
        </FaqItem>
        <FaqItem>
          <p className="body-01">Program</p>
          <img src="/icons/chevron-right.svg" alt="chevron" />
        </FaqItem>
        <FaqItem>
          <p className="body-01">Others</p>
          <img src="/icons/chevron-right.svg" alt="chevron" />
        </FaqItem>
      </Section>
    </Wrapper>
  );
};

export default FaqComponent;
