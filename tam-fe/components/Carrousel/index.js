import React, { useState } from "react";
import Slider from "react-slick";
import styled from "styled-components";

const CarouselWrapper = styled.div`
  .slick-slide {
    transition: transform 0.5s ease;
    margin: 0 10px 0 0; /* Horizontal gap between slides */
  }

  /* Adjust slick-track for flex layout */
  .slick-track {
    display: flex;
  }

  .slick-list {
    padding-left: 5%;
  }
`;

const Carousel = ({ children, marginRight = 0 }) => {
  const [activeSlide, setActiveSlide] = useState(0);

  const settings = {
    dots: false,
    infinite: false,
    speed: 500,
    swipeToSlide: true,
    slidesToShow: 1, // Show one main slide at a time
    slidesToScroll: 1,
    centerMode: false, // Enables the centered slide effect
    focusOnSelect: true, // Allows clicking to select a slide
    variableWidth: true,
  };

  return (
    <CarouselWrapper style={{ marginRight: marginRight }}>
      <Slider {...settings}>{children}</Slider>
    </CarouselWrapper>
  );
};

export default Carousel;
