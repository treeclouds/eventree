import React, { useEffect, useState } from "react";
import {
  Wrapper,
  Section,
  HeaderFaq,
  PaperCard,
  Avatar,
  ProfileCardWrapper,
  ProfileSettingItem,
  StyledDrawer,
  InputLayout,
  RadioLanguage,
  DrawerFooter,
  ButtonFullW,
} from "./element";
import Gap from "../Gap";
import Radio from '@mui/material/Radio';
import { useTranslation } from "next-i18next";
import { useRouter } from "next/router";
import Button from "@/components/Button";
const NeedHelpComponent = () => {
  const [activeDrawer, setActiveDrawer] = useState(null);
  const [selectedValue, setSelectedValue] = React.useState('en');
  const { t } = useTranslation("common");

  const router = useRouter();
  const { locale, pathname, asPath, query } = router;

  const handleLanguageChange = () => {
    const selectedLocale = selectedValue;
    router.push({ pathname, query }, asPath, { locale: selectedLocale });
    toggleDrawer("drawer3");
  };

  const handleChange = (event) => {
    setSelectedValue(event.target.value);
  };

  const toggleDrawer = (drawerId) => {
    setActiveDrawer((prevDrawer) =>
      prevDrawer === drawerId ? null : drawerId
    );
  };

  return (
    <Wrapper>
      <Gap height="1rem" />
      <Section id="section-1">
        <HeaderFaq href="home">
          <img src="/icons/right-arrow.svg" alt="Logo" />
          <p className="body-01 mx-auto">{t("profile.settings")}</p>
        </HeaderFaq>
        <p className="title-main py-3">{t("profile.personalize")}</p>
        <ProfileCardWrapper className="my-3">
          <PaperCard className="item-1 grid-col-3 justify-content-between align-items-center flex-direction-row gap-1 p-3" onClick={() => toggleDrawer("drawer1")}>
            <Avatar>DF</Avatar>
            <div>
              <p className="body-01 bold pb-2">Denny Fadhel Akbar</p>
              <p className="body-02 pb-1">dennyfadhelakbar@toyota.co.id</p>
              <p className="body-02 pb-1">081212348765</p>
              <p className="body-02">Agung Toyota Batam</p>
            </div>
            <img className="mx-auto" src="/icons/chevron-right.svg" alt="Logo" />
          </PaperCard>
          <PaperCard className="item-2 p-3" onClick={() => toggleDrawer("drawer2")}>
            <div className="d-flex justify-content-between mb-3">
              <img src="/icons/heel.svg" alt="heel" />
              <img src="/icons/chevron-right.svg" alt="heel" />
            </div>
            <p className="mb-1">{t("profile.spouse")}</p>
            <p className="metadata-01 color-brandPrimaryBold">Della Natalia</p>
          </PaperCard>
          <PaperCard className="item-3 p-3">
            <div className="d-flex gap-1 mb-3">
              <img src="/icons/meat.svg" alt="meat" />
              <img src="/icons/fish.svg" alt="fish" />
            </div>
            <p className="mb-1">{t("profile.mealpreference")}</p>
            <p className="metadata-01 color-brandPrimaryBold">Non-vegan</p>
          </PaperCard>
        </ProfileCardWrapper>
        <div>
          <ProfileSettingItem className="d-flex justify-content-between" onClick={() => toggleDrawer("drawer3")}>
            <p>{t("profile.language")}</p>
            <div className="d-flex">
              <p className="mr-3">English</p>
              <img src="/icons/chevron-right.svg" alt="chevron-right" />
            </div>
          </ProfileSettingItem>
          <ProfileSettingItem className="d-flex justify-content-between" onClick={() => toggleDrawer("drawer1")}>
            <p className="color-alert">{t("profile.logout")}</p>
            <img src="/icons/chevron-right.svg" alt="chevron-right" />
          </ProfileSettingItem>
        </div>
      </Section>

      <StyledDrawer anchor="bottom" open={activeDrawer === "drawer1"} onClose={() => toggleDrawer("drawer1")}>
        <div style={{ padding: "20px" }}>
          <p className="body-01" style={{ textAlign: "center" }}>
            Personal Information
          </p>
          <Gap height="1rem" />
          <p className="heading-01" style={{ textAlign: "left", fontWeight: 300 }}>
            Your personal details
          </p>
          <Gap height="1.5rem" />
          <InputLayout>
            <label>Name</label>
            <input type="text" id="fname" name="fname" placeholder="Denny Fadhel Akbar" />
          </InputLayout>
          <Gap height="1.5rem" />
          <InputLayout>
            <label>Email address</label>
            <input type="text" id="fname" name="email" placeholder="dennyfadhelakbar@toyota.co.id" />
          </InputLayout>
          <Gap height="1.5rem" />
          <InputLayout>
            <label>Phone number</label>
            <input type="text" id="fname" name="phone" placeholder="081212348765" />
          </InputLayout>
          <Gap height="1.5rem" />
          <InputLayout>
            <label>Dealer</label>
            <input type="text" id="fname" name="fname" placeholder="Agung Toyota Batam" />
          </InputLayout>
          <Gap height="1.5rem" />
        </div>
      </StyledDrawer>

      <StyledDrawer anchor="bottom" open={activeDrawer === "drawer2"} onClose={() => toggleDrawer("drawer2")}>
        <div style={{ padding: "20px" }}>
          <p className="body-01" style={{ textAlign: "center" }}>Spouse</p>
          <Gap height="1rem" />
          <p className="heading-01" style={{ textAlign: "left", fontWeight: 300 }}>Spouse details</p>
          <Gap height="1.5rem" />
          <InputLayout>
            <label>Name</label>
            <input type="text" id="fname" name="fname" placeholder="Denny Fadhel Akbar" />
          </InputLayout>
          <Gap height="1.5rem" />
          <InputLayout>
            <label>Email address</label>
            <input type="text" id="fname" name="email" placeholder="dennyfadhelakbar@toyota.co.id" />
          </InputLayout>
          <Gap height="1.5rem" />
          <InputLayout>
            <label>Phone number</label>
            <input type="text" id="fname" name="phone" placeholder="081212348765" />
          </InputLayout>
          <Gap height="1.5rem" />
        </div>
      </StyledDrawer>

      <StyledDrawer anchor="bottom" open={activeDrawer === "drawer3"} onClose={() => toggleDrawer("drawer3")}>
        <div style={{ padding: "20px" }}>
          <p className="body-01" style={{ textAlign: "center" }}>Select language</p>
          <Gap height="1.5rem" />
          <RadioLanguage onClick={() => setSelectedValue("en")}>
            <p>English</p>
            <Radio
              checked={selectedValue === 'en'}
              onChange={handleChange}
              value="en"
              name="radio-buttons"
              inputProps={{ 'aria-label': 'A' }}
            />
          </RadioLanguage>
          <RadioLanguage onClick={() => setSelectedValue("id")}>
            <p>Bahasa Indonesia</p>
            <Radio
              checked={selectedValue === 'id'}
              onChange={handleChange}
              value="id"
              name="radio-buttons"
              inputProps={{ 'aria-label': 'B' }}
            />
          </RadioLanguage>
        </div>
        <DrawerFooter>
          <Button className="button-primary-brandPrimaryBold" onClick={handleLanguageChange}>Confirm</Button>
        </DrawerFooter>
      </StyledDrawer>
    </Wrapper>
  );
};

export default NeedHelpComponent;
