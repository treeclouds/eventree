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
import { useTranslation } from "next-i18next";
const FaqGeneralComponent = () => {
  const { t } = useTranslation("common");
  return (
    <Wrapper>
      <Gap height="1rem" />
      <Section id="section-1">
        <Gap height="1rem" />
        <HeaderFaq href="/faq">
          <img src="/icons/right-arrow.svg" alt="Logo" />
          <p className="body-01 mx-auto">FAQ</p>
        </HeaderFaq>
        <p className="title-main py-3">{t("faq.general")}</p>
        <FaqCard>
          <p className="color-brandPrimaryBold heading-06 p-3">
            {t("faq.how-login-email-title")}
          </p>
          <Divider></Divider>
          <FaqListNumber>
            <li>{t("faq.how-login-email1")}</li>
            <li>{t("faq.how-login-email2")}</li>
            <li>{t("faq.how-login-email3")}</li>
            <li>{t("faq.how-login-email4")}</li>
            <li>{t("faq.how-login-email5")}</li>
          </FaqListNumber>
        </FaqCard>
        <FaqCard className="margin-top">
          <p className="color-brandPrimaryBold heading-06 p-3">
            {t("faq.how-login-browser-title")}
          </p>
          <Divider></Divider>
          <FaqListNumber>
            <li>{t("faq.how-login-browser1")}</li>
            <li>{t("faq.how-login-browser2")}</li>
            <li>{t("faq.how-login-browser3")}</li>
            <li>{t("faq.how-login-browser4")}</li>
          </FaqListNumber>
        </FaqCard>

        <FaqCard className="margin-top">
          <p className="color-brandPrimaryBold heading-06 p-3">
            {t("faq.how-download-title")}
          </p>
          <Divider></Divider>
          <FaqListNumber>
            <li>{t("faq.how-download1")}</li>
            <li>{t("faq.how-download2")}</li>
            <li>{t("faq.how-download3")}</li>
            <li>{t("faq.how-download4")}</li>
            <li>{t("faq.how-download5")}</li>
            <li>{t("faq.how-download6")}</li>
            <li>{t("faq.how-download7")}</li>
            <li>{t("faq.how-download8")}</li>
          </FaqListNumber>
        </FaqCard>
      </Section>
    </Wrapper>
  );
};

export default FaqGeneralComponent;
