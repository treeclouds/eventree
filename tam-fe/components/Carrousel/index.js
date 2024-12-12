import React from "react";
import Slider from "react-slick";

const Carousel = ({ children }) => {
  const settings = {
    dots: true,
    infinite: false,
    speed: 500,
    slidesToShow: 1,
    slidesToScroll: 1,
    swipe: true, // Enables swipe on touch devices
    draggable: true, // Enables drag on desktop
  };

  return <Slider {...settings}>{children}</Slider>;
};

export default Carousel;
