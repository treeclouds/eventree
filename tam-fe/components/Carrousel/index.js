import React from "react";
import Slider from "react-slick";
import styled from "styled-components";

const CarouselWrapper = styled.div`
  /* Ensure that slick-slide has enough width */
  .slick-slide {
    transition: transform 0.5s ease;
    margin: 0 8px 0 0; /* Horizontal gap between slides */
  }

  /* Adjust slick-track for flex layout */
  .slick-track {
    display: flex;
  }

  .slick-slide {
    //transform: translateX(-75px); /* Move the slides */
  }
`;

const Carousel = ({ children, marginRight=0 }) => {
  const settings = {
    dots: false,
    infinite: false,
    speed: 500,
    swipeToSlide: true,
    slidesToShow: 1, // Show one main slide at a time
    slidesToScroll: 1,
    centerMode: false, // Enables the centered slide effect
    focusOnSelect: true, // Allows clicking to select a slide
    // centerPadding: "-256px", // Control the amount of space on either side of the centered slide
    variableWidth: true,
  };

  return (
    <CarouselWrapper style={{ marginRight: marginRight }}>
      <Slider {...settings}>{children}</Slider>
    </CarouselWrapper>
  );
};

export default Carousel;
