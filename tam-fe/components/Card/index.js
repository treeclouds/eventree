import React from "react";
import { WrapperCard } from "./element";
import Gap from "../Gap";

const Card = () => {
  return (
    <WrapperCard>
      <div className="item1">
        <div className="info-data">
          <img src={"/icons/circle-dot.svg"} alt="circle-dot" /> Up next
        </div>
      </div>
      <div className="item2">
        <p className="body-02">Tue, 6 Feb 2024</p>
        <p className="body-02">08:30 - 11:30</p>
        <p className="metadata dim">
          Pecatu Hall - Bali Nusa Dua Convention Centre 2
        </p>
        <Gap height="1rem" />
        <p className="heading-01 semibold">Dealer People Award</p>
      </div>
    </WrapperCard>
  );
};

export default Card;
