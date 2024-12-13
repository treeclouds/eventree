import React from "react";
import Slider from "react-slick";
import styled from "styled-components"; // Import styled-components

const CarouselWrapper = styled.div`
  .slick-slide {
    padding: 0 0.1%; /* Add padding for spacing between slides */
  }
`;

const Carousel = ({ children }) => {
  const settings = {
    dots: true,
    infinite: true,
    speed: 500,
    swipeToSlide: true,
    slidesToShow: 1, // Show 1 slide, but it will be styled to appear fractional
    slidesToScroll: 1, // Scroll 1 slide at a time
    centerMode: true, // Keep centered slides for a better effect
    focusOnSelect: true, // Optional, allows slide selection
  };

  return (
    <CarouselWrapper>
      <Slider {...settings}>{children}</Slider>
    </CarouselWrapper>
  );
};

export default Carousel;
