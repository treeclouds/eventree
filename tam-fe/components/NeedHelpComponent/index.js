import React, { useEffect, useState } from "react";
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
const NeedHelpComponent = () => {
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
      <Section id="section-1">
        <HeaderFaq href="home">
          <img src="/icons/right-arrow.svg" alt="Logo" />
          <p className="body-01 mx-auto">Emergency & Assistance</p>
        </HeaderFaq>
        <p className="title-main py-3">Need help?</p>
        <p className="color-brandPrimaryBold heading-06 pt-3 pb-4">Committee contacts</p>
        <PaperCard className="mb-3 p-3">
          <div className="d-flex justify-content-between align-items-center">
            <div>
              <p className="body-02 dim">Committee 1</p>
              <Gap height=".5rem" />
              <p className="body-01">081212344321</p>
            </div>
            <ButtonContact className="button-mw-80px button-mh-30px button-tertiary-brandPrimaryBold px-3">
              <span>Call</span>
              <img src="/icons/call-blue.svg" alt="Logo" />
            </ButtonContact>
          </div>
          <Divider className="my-3"/>
          <div className="d-flex justify-content-between align-items-center">
            <div>
              <p className="body-02 dim">Committee 1</p>
              <Gap height=".5rem" />
              <p className="body-01">081212344321</p>
            </div>
            <ButtonContact className="button-mw-80px button-mh-30px button-tertiary-brandPrimaryBold px-3">
              <span>Call</span>
              <img src="/icons/call-blue.svg" alt="Logo" />
            </ButtonContact>
          </div>
          <Divider className="my-3" />
          <div className="d-flex justify-content-between align-items-center">
            <div>
              <p className="body-02 dim">Committee 1</p>
              <Gap height=".5rem" />
              <p className="body-01">081212344321</p>
            </div>
            <ButtonContact className="button-mw-80px button-mh-30px button-tertiary-brandPrimaryBold px-3">
              <span>Call</span>
              <img src="/icons/call-blue.svg" alt="Logo" />
            </ButtonContact>
          </div>
          <Divider className="my-3" />
          <div className="d-flex justify-content-between align-items-center">
            <div>
              <p className="body-02 dim">Committee 1</p>
              <Gap height=".5rem" />
              <p className="body-01">081212344321</p>
            </div>
            <ButtonContact className="button-mw-80px button-mh-30px button-tertiary-brandPrimaryBold px-3">
              <span>Call</span>
              <img src="/icons/call-blue.svg" alt="Logo" />
            </ButtonContact>
          </div>
        </PaperCard>

        <p className="color-brandPrimaryBold heading-06 pt-3 pb-4">Hospital & Authorities</p>
        <AddressWrapper className="mb-3">
          <PaperCard>
            <p className="body-01 bold p-3">Rumah Sakit Umum Surya Husadha Nusa Dua</p>
            <p className="body-02 px-3 pb-3">Jalan Siligita, Jalan Nusa Dua No.14, Benoa, Kecamatan Kuta Selatan, Kabupaten Badung, Bali 80363</p>
            <ButtonWrapper>
              <ButtonContact className="button-tertiary-brandPrimaryBold">
                <span>Get Direction</span>
                <img src="/icons/map-pin.svg" alt="Logo" />
              </ButtonContact>
              <ButtonContact className="button-alert">
                <span>(0361) 775827</span>
                <img src="/icons/call-white.svg" alt="Logo" />
              </ButtonContact>
            </ButtonWrapper>
          </PaperCard>
          <PaperCard>
            <p className="body-01 bold p-3">Rumah Sakit Umum Surya Husadha Nusa Dua</p>
            <p className="body-02 px-3 pb-3">Jalan Siligita, Jalan Nusa Dua No.14, Benoa, Kecamatan Kuta Selatan, Kabupaten Badung, Bali 80363</p>
            <ButtonWrapper>
              <ButtonContact className="button-tertiary-brandPrimaryBold">
                <span>Get Direction</span>
                <img src="/icons/map-pin.svg" alt="Logo" />
              </ButtonContact>
              <ButtonContact className="button-alert">
                <span>(0361) 775827</span>
                <img src="/icons/call-white.svg" alt="Logo" />
              </ButtonContact>
            </ButtonWrapper>
          </PaperCard>
        </AddressWrapper>

        <p className="color-brandPrimaryBold heading-06 pt-3 pb-4">Police</p>
        <AddressWrapper className="mb-3">
          <PaperCard>
            <p className="body-01 bold p-3">Polsek Kuta Selatan</p>
            <p className="body-02 px-3 pb-3">Jl. Bypass Ngurah Rai, Benoa, Kec. Kuta Sel., Kabupaten Badung, Bali 80361</p>
            <ButtonWrapper>
              <ButtonContact className="button-tertiary-brandPrimaryBold">
                <span>Get Direction</span>
                <img src="/icons/map-pin.svg" alt="Logo" />
              </ButtonContact>
              <ButtonContact className="button-alert">
                <span>(0361) 775827</span>
                <img src="/icons/call-white.svg" alt="Logo" />
              </ButtonContact>
            </ButtonWrapper>
          </PaperCard>
        </AddressWrapper>

        <p className="color-brandPrimaryBold heading-06 pt-3 pb-4">Fire department</p>
        <AddressWrapper>
          <PaperCard>
            <p className="body-01 bold p-3">Pos Pemadam Kebakaran ITDC</p>
            <p className="body-02 px-3 pb-3">Unnamed Road, Benoa, Kec. Kuta Sel., Kabupaten Badung, Bali 80361</p>
            <ButtonWrapper>
              <ButtonContact className="button-tertiary-brandPrimaryBold">
                <span>Get Direction</span>
                <img src="/icons/map-pin.svg" alt="Logo" />
              </ButtonContact>
              <ButtonContact className="button-alert">
                <span>(0361) 775827</span>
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
