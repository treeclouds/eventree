import React from "react";
import {
  Wrapper,
  Section,
  HeaderFaq,
  PaperCard,
  Divider,
  AddressWrapper,
  ButtonWrapper,
  ButtonContact,
} from "./element";
import Gap from "../Gap";
import { useTranslation } from "next-i18next";
const NeedHelpComponent = () => {
  const { t } = useTranslation("common");
  return (
    <Wrapper>
      <Section id="section-1">
        <Gap height="1rem" />
        <HeaderFaq href="home">
          <img src="/icons/right-arrow.svg" alt="Logo" />
          <p className="body-01 mx-auto">{t("emergency.title")}</p>
        </HeaderFaq>
        <p className="title-main py-3">{t("needhelp.needhelp")}</p>
        <p className="color-brandPrimaryBold heading-06 pt-3 pb-4">
          {t("emergency.committee-contacts")}
        </p>
        <PaperCard className="mb-3 p-3">
          <div className="d-flex justify-content-between align-items-center">
            <div>
              <p className="body-02 dim">{t("emergency.committee")} 1</p>
              <Gap height=".5rem" />
              <p className="body-01">081212344321</p>
            </div>
            <ButtonContact className="button-mw-100px button-mh-30px button-tertiary-brandPrimaryBold px-3">
              <span>{t("call")}</span>
              <img src="/icons/call-blue.svg" alt="Logo" />
            </ButtonContact>
          </div>
          <Divider className="my-3" />
          <div className="d-flex justify-content-between align-items-center">
            <div>
              <p className="body-02 dim">{t("emergency.committee")} 2</p>
              <Gap height=".5rem" />
              <p className="body-01">081212344321</p>
            </div>
            <ButtonContact className="button-mw-100px button-mh-30px button-tertiary-brandPrimaryBold px-3">
              <span>{t("call")}</span>
              <img src="/icons/call-blue.svg" alt="Logo" />
            </ButtonContact>
          </div>
          <Divider className="my-3" />
          <div className="d-flex justify-content-between align-items-center">
            <div>
              <p className="body-02 dim">{t("emergency.committee")} 3</p>
              <Gap height=".5rem" />
              <p className="body-01">081212344321</p>
            </div>
            <ButtonContact className="button-mw-100px button-mh-30px button-tertiary-brandPrimaryBold px-3">
              <span>{t("call")}</span>
              <img src="/icons/call-blue.svg" alt="Logo" />
            </ButtonContact>
          </div>
          <Divider className="my-3" />
          <div className="d-flex justify-content-between align-items-center">
            <div>
              <p className="body-02 dim">{t("emergency.committee")} 4</p>
              <Gap height=".5rem" />
              <p className="body-01">081212344321</p>
            </div>
            <ButtonContact className="button-mw-100px button-mh-30px button-tertiary-brandPrimaryBold px-3">
              <span>{t("call")}</span>
              <img src="/icons/call-blue.svg" alt="Logo" />
            </ButtonContact>
          </div>
        </PaperCard>

        <p className="color-brandPrimaryBold heading-06 pt-3 pb-4">
          {t("emergency.hospital")}
        </p>
        <AddressWrapper className="mb-3">
          <PaperCard>
            <p className="body-01 bold p-3">
              Rumah Sakit Umum Surya Husadha Nusa Dua
            </p>
            <p className="body-02 px-3 pb-3">
              Jalan Siligita, Jalan Nusa Dua No.14, Benoa, Kecamatan Kuta
              Selatan, Kabupaten Badung, Bali 80363
            </p>
            <ButtonWrapper>
              <ButtonContact className="button-tertiary-brandPrimaryBold">
                <span>{t("get-direction")}</span>
                <img src="/icons/map-pin.svg" alt="Logo" />
              </ButtonContact>
              <ButtonContact className="button-alert">
                <span>(0361) 775827</span>
                <img src="/icons/call-white.svg" alt="Logo" />
              </ButtonContact>
            </ButtonWrapper>
          </PaperCard>
          <PaperCard>
            <p className="body-01 bold p-3">
              Rumah Sakit Umum Surya Husadha Nusa Dua
            </p>
            <p className="body-02 px-3 pb-3">
              Jalan Siligita, Jalan Nusa Dua No.14, Benoa, Kecamatan Kuta
              Selatan, Kabupaten Badung, Bali 80363
            </p>
            <ButtonWrapper>
              <ButtonContact className="button-tertiary-brandPrimaryBold">
                <span>{t("get-direction")}</span>
                <img src="/icons/map-pin.svg" alt="Logo" />
              </ButtonContact>
              <ButtonContact className="button-alert">
                <span>(0361) 3000911</span>
                <img src="/icons/call-white.svg" alt="Logo" />
              </ButtonContact>
            </ButtonWrapper>
          </PaperCard>
        </AddressWrapper>

        <p className="color-brandPrimaryBold heading-06 pt-3 pb-4">{t("emergency.police")}</p>
        <AddressWrapper className="mb-3">
          <PaperCard>
            <p className="body-01 bold p-3">Polsek Kuta Selatan</p>
            <p className="body-02 px-3 pb-3">
              Jl. Bypass Ngurah Rai, Benoa, Kec. Kuta Sel., Kabupaten Badung,
              Bali 80361
            </p>
            <ButtonWrapper>
              <ButtonContact className="button-tertiary-brandPrimaryBold">
                <span>{t("get-direction")}</span>
                <img src="/icons/map-pin.svg" alt="Logo" />
              </ButtonContact>
              <ButtonContact className="button-alert">
                <span>(0361) 772110</span>
                <img src="/icons/call-white.svg" alt="Logo" />
              </ButtonContact>
            </ButtonWrapper>
          </PaperCard>
        </AddressWrapper>

        <p className="color-brandPrimaryBold heading-06 pt-3 pb-4">
          {t("emergency.fire-department")}
        </p>
        <AddressWrapper>
          <PaperCard>
            <p className="body-01 bold p-3">Pos Pemadam Kebakaran ITDC</p>
            <p className="body-02 px-3 pb-3">
              Unnamed Road, Benoa, Kec. Kuta Sel., Kabupaten Badung, Bali 80361
            </p>
            <ButtonWrapper>
              <ButtonContact className="button-tertiary-brandPrimaryBold">
                <span>{t("get-direction")}</span>
                <img src="/icons/map-pin.svg" alt="Logo" />
              </ButtonContact>
              <ButtonContact className="button-alert">
                <span>(0361) 777600</span>
                <img src="/icons/call-white.svg" alt="Logo" />
              </ButtonContact>
            </ButtonWrapper>
          </PaperCard>
        </AddressWrapper>
      </Section>
    </Wrapper>
  );
};

export default NeedHelpComponent;
