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
              <p className="body-01 semibold">081212344321</p>
            </div>
            <ButtonContact href="tel:081212344321" className="button-mw-100px button-mh-30px button-tertiary-brandPrimaryBold px-3">
              <span className="metadata-01">{t("call")}</span>
              <img src="/icons/call-blue.svg" alt="Logo" />
            </ButtonContact>
          </div>
          <Divider className="my-3" />
          <div className="d-flex justify-content-between align-items-center">
            <div>
              <p className="body-02 dim">{t("emergency.committee")} 2</p>
              <Gap height=".5rem" />
              <p className="body-01 semibold">081212344321</p>
            </div>
            <ButtonContact href="tel:081212344321" className="button-mw-100px button-mh-30px button-tertiary-brandPrimaryBold px-3">
              <span className="metadata-01">{t("call")}</span>
              <img src="/icons/call-blue.svg" alt="Logo" />
            </ButtonContact>
          </div>
          <Divider className="my-3" />
          <div className="d-flex justify-content-between align-items-center">
            <div>
              <p className="body-02 dim">{t("emergency.committee")} 3</p>
              <Gap height=".5rem" />
              <p className="body-01 semibold">081212344321</p>
            </div>
            <ButtonContact href="tel:081212344321" className="button-mw-100px button-mh-30px button-tertiary-brandPrimaryBold px-3">
              <span className="metadata-01">{t("call")}</span>
              <img src="/icons/call-blue.svg" alt="Logo" />
            </ButtonContact>
          </div>
          <Divider className="my-3" />
          <div className="d-flex justify-content-between align-items-center">
            <div>
              <p className="body-02 dim">{t("emergency.committee")} 4</p>
              <Gap height=".5rem" />
              <p className="body-01 semibold">081212344321</p>
            </div>
            <ButtonContact href="tel:081212344321" className="button-mw-100px button-mh-30px button-tertiary-brandPrimaryBold px-3">
              <span className="metadata-01">{t("call")}</span>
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
              <ButtonContact href="https://www.google.com/maps/place/Rumah+Sakit+Umum+Surya+Husadha+Nusa+Dua/@-8.8041532,115.2148016,17z/data=!3m1!4b1!4m6!3m5!1s0x2dd24336df126231:0x55766728d5edf451!8m2!3d-8.8041585!4d115.2173765!16s%2Fg%2F1pzrrhmdq?entry=ttu&g_ep=EgoyMDI1MDExNS4wIKXMDSoASAFQAw%3D%3D" target="_blank" className="button-tertiary-brandPrimaryBold">
                <span className="metadata-01">{t("get-direction")}</span>
                <img src="/icons/map-pin.svg" alt="Logo" />
              </ButtonContact>
              <ButtonContact href="tel:0361775827" className="button-alert">
                <span className="metadata-01">(0361) 775827</span>
                <img src="/icons/call-white.svg" alt="Logo" />
              </ButtonContact>
            </ButtonWrapper>
          </PaperCard>
          <PaperCard>
            <p className="body-01 bold p-3">
              BMC Hospital Nusa Dua
            </p>
            <p className="body-02 px-3 pb-3">
              Kawasan ITDC Blok D, Jl. Nusa Dua, Benoa, Kecamatan Kuta Selatan, Kabupaten Badung, Bali 80363
            </p>
            <ButtonWrapper>
              <ButtonContact href="https://www.google.com/maps/place/BIMC+Hospital+Nusa+Dua/@-8.7991538,115.2257202,17z/data=!4m6!3m5!1s0x2dd24325b8592b69:0xde6d432ae4d18887!8m2!3d-8.7991591!4d115.2282951!16s%2Fg%2F119tbrn9_?entry=ttu&g_ep=EgoyMDI1MDExNS4wIKXMDSoASAFQAw%3D%3D" target="_blank" className="button-tertiary-brandPrimaryBold">
                <span className="metadata-01">{t("get-direction")}</span>
                <img src="/icons/map-pin.svg" alt="Logo" />
              </ButtonContact>
              <ButtonContact href="tel:03613000911" className="button-alert">
                <span className="metadata-01">(0361) 3000911</span>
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
              <ButtonContact href="https://www.google.com/maps/place/South+Kuta+Police+Station/@-8.7947402,115.2141562,17z/data=!3m1!4b1!4m6!3m5!1s0x2dd2433ef0984d5f:0x1ee653b810b3e11e!8m2!3d-8.7947455!4d115.2167311!16s%2Fg%2F1hm4xqmn_?entry=ttu&g_ep=EgoyMDI1MDExNS4wIKXMDSoASAFQAw%3D%3D" target="_blank" className="button-tertiary-brandPrimaryBold">
                <span className="metadata-01">{t("get-direction")}</span>
                <img src="/icons/map-pin.svg" alt="Logo" />
              </ButtonContact>
              <ButtonContact href="tel:0361772110" className="button-alert">
                <span className="metadata-01">(0361) 772110</span>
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
              <ButtonContact href="https://www.google.com/maps/place/Pos+Pemadam+Kebakaran+ITDC/@-8.800147,115.225549,17z/data=!3m1!4b1!4m6!3m5!1s0x2dd2438ebca41275:0x4fbd11e21a4ae6e8!8m2!3d-8.8001523!4d115.2281239!16s%2Fg%2F11gvs5nspl?entry=ttu&g_ep=EgoyMDI1MDExNS4wIKXMDSoASAFQAw%3D%3D" target="_blank" className="button-tertiary-brandPrimaryBold">
                <span className="metadata-01">{t("get-direction")}</span>
                <img src="/icons/map-pin.svg" alt="Logo" />
              </ButtonContact>
              <ButtonContact href="tel:0361777600" className="button-alert">
                <span className="metadata-01">(0361) 777600</span>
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
