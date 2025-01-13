import React from "react";
import {
  Wrapper,
  Section,
  FaqItem,
  HeaderFaq,
} from "./element";
import Gap from "../Gap";
const FaqComponent = () => {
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
