import { colors } from "@/utils/colors";
import styled from "styled-components";

export const Wrapper = styled.div`
  height: 100vh;
  overflow-y: auto;
  scroll-behavior: smooth;
  overflow-x: hidden;
  scroll-snap-type: y mandatory;
`;

export const PaddingHomeWrapper = styled.div`
  padding: 0 5%;
`;

export const Profile = styled.div`
  display: grid;
  font-family: 'M PLUS 2', sans-serif;
    color: #4b5563;

`;

export const CardProfile = styled.div`
  height: 200px;
  border-radius: 20px;
  background-image: url("/images/bg_card_home.svg");
  background-size: cover;
  background-position: center;
  padding: 1.25rem;

  .card-content {
    height: 100%;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
  }

  /* ===== Profile Info ===== */
  .profile-info {
    display: flex;
    flex-direction: column;
    gap: 4px;
  }

  .profile-name {
    font-family: Avenir;
    font-weight: 500;
    font-size: 1.125rem;
    color: #000;
    margin: 0;
  }

  .profile-company {
    font-family: Avenir;
    font-weight: 400;
    font-size: 0.875rem;
    color: #4b5563;
    margin: 0;
  }

  /* ===== Check-in Button ===== */
 .checkin-button {
    display: flex;
    align-items: center;
    justify-content: center;

    background-color: #ffffff;
    border-radius: 999px;
    padding: 14px 24px; /* Sedikit lebih lebar untuk menyesuaikan proporsi gambar */
    border: none;
    cursor: pointer;

    /* Multi-layered Shadow untuk efek Realistik */
    box-shadow: 
      /* 1. Inner highlight: Memberikan efek kilau putih tipis di tepi atas interior tombol */
      inset 0px 1.5px 1px rgba(255, 255, 255, 1), 
      
      /* 2. Stroke/Border halus: Agar tombol tidak "bocor" ke background yang terang */
      0px 0px 0px 1px rgba(0, 0, 0, 0.03), 
      
      /* 3. Drop Shadow Utama: Tipis dan menyebar (soft) */
      0px 4px 10px rgba(0, 0, 0, 0.08),
      
      /* 4. Ambient Shadow: Memberikan kesan berat di bagian bawah */
      0px 10px 25px rgba(0, 0, 0, 0.12);

    transition: all 0.2s ease-in-out;
  }


  /* Wrapper tengah */
  .checkin-center {
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 10px; /* jarak icon - text - arrow */
  }

  /* Icon scan */
  .scan-icon {
    display: flex;
    align-items: center;
    justify-content: center;
  }

  /* Text */
  .checkin-text {
    font-family: Avenir;
    font-weight: 700;
    font-size: 1rem;
    color: #111827;
    line-height: 1;
  }

  /* Arrow */
  .arrow {
    font-size: 1.25rem;
    font-weight: 600;
    color: #111827;
    line-height: 1;
  }

  .scan-icon {
    display: flex;
    align-items: center;
    justify-content: center;
  }

  .checkin-text {
    flex: 1;
    text-align: left;
    font-family: Avenir;
    font-weight: 700;
    font-size: 1rem;
    color: #111827;
  }

  .arrow {
    font-size: 1.25rem;
    font-weight: 600;
    color: #111827;
  }

  .checkin-button {
  transition: transform 0.15s ease, box-shadow 0.15s ease;

  &:active {
    transform: scale(0.97);
    box-shadow: 0px 4px 12px rgba(0, 0, 0, 0.15);
  }
}

`;


export const EndScrollMessage = styled.p`
  color: var(--Content-Text-Dim, #707070);
  font-family: var(--typeface-Body, Avenir);
  font-size: 16px;
  font-style: normal;
  font-weight: var(--weight-Regular, 400);
  line-height: 22px;
  text-align: center;
  width: 100%;
`;

export const ContentWrapper = styled.div`
  display: grid;

  .body-02 {
    ${EndScrollMessage}
  }

  .body-02.title {
    color: #111827;
    font-size: 20px;
  }

  .desctiption {
    font-family: Avenir;
    font-size: 16px;
    color: #707070;
  }
`;

export const Section = styled.div`
  display: flex;
  flex-direction: column;
  justify-content: flex-start;
  margin-bottom: 2rem;

  /* SAMAKAN TITLE & DESCRIPTION DI SEMUA SECTION */
  ${ContentWrapper} {
    display: grid;
    row-gap: 4px;

    .body-02 {
      ${EndScrollMessage}
    }

    .body-02.title {
      font-size: 20px;
      color: #111827;
    }

    .body-02.desctiption {
      font-family: Avenir;
      font-size: 16px;
      font-weight: 400;
      color: #707070;
    }
  }

  &#section-1, 
  &#section-2, 
  &#section-3, 
  &#section-4, 
  &#section-5 {
    scroll-snap-align: start;
  }

  &#section-1 { z-index: 1; }
  &#section-2 { z-index: 2; }
  &#section-3 {
    z-index: 3;
    .slick-arrow { opacity: 0; }
  }
  &#section-4 { z-index: 4; }
  &#section-5 { z-index: 5; }
  &#section-6 { z-index: 0; margin-bottom: 20rem; }
`;


export const ShowMoreButton = styled.div`
  position: fixed;
  bottom: 1rem; /* Adjust to control how far from the bottom */
  left: 50%;
  transform: translateX(-50%); /* Centers the button horizontally */
  background-color: #007bff;
  color: white;
  padding: .5rem .75rem;
  font-size: 1rem;
  border: none;
  cursor: pointer;
  width: auto; /* Let the width be based on content */
  text-align: center;
  z-index: 999;

  display: flex;
  align-items: center;
  gap: 6px;

  //styleName: Body/Body 02 - Bolder;
  font-size: 14px;
  font-weight: 800;
  line-height: 20px;
  text-align: center;
  color: ${colors.blue700};
  border-radius: 100px;

  background-color: #fff;
`;
