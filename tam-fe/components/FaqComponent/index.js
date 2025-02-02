import React from "react";
import {
  Wrapper,
  Section,
  FaqItem,
  HeaderFaq,
} from "./element";
import Gap from "../Gap";
import { useTranslation } from "next-i18next";
const FaqComponent = () => {
  const { t } = useTranslation("common");
  return (
    <Wrapper>
      <Gap height="1rem" />
      <Section id="section-1">
        <Gap height="1rem" />
        <HeaderFaq href="home">
          <img src="/icons/right-arrow.svg" alt="Logo" />
          <p className="body-01 mx-auto">FAQ</p>
        </HeaderFaq>
        <p className="title-main py-3">{t("faq.question")}</p>
        <FaqItem href="faq/general">
          <p className="body-01 color-textSubtle">{t("faq.general")}</p>
          <img src="/icons/chevron-right.svg" alt="chevron" />
        </FaqItem>
        <FaqItem>
          <p className="body-01 color-textSubtle">Program</p>
          <img src="/icons/chevron-right.svg" alt="chevron" />
        </FaqItem>
        <FaqItem>
          <p className="body-01 color-textSubtle">{t("faq.others")}</p>
          <img src="/icons/chevron-right.svg" alt="chevron" />
        </FaqItem>
      </Section>
    </Wrapper>
  );
};

export default FaqComponent;
