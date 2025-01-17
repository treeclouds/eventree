import React, { useState, useEffect } from "react";
import { Card, Carousel, Gap, HeaderBack } from "..";
import {
  ImageListWrapper,
  Wrapper,
  StyledArrow,
  ImageContainer,
} from "./element";
import { useRouter } from "next/router";
import { fetchGalleryDetail, IMAGE_URL_BASE } from "@/services/api";
import Slider from "react-slick";
import "slick-carousel/slick/slick.css";
import "slick-carousel/slick/slick-theme.css";
import Modal from "@mui/material/Modal";
import Box from "@mui/material/Box";
const GalleryComponent = () => {
  const router = useRouter();
  const idGallery = router.query.slug;
  const [results, setResults] = useState(null);
  const [currentSlide, setCurrentSlide] = useState(0);
  useEffect(() => {
    const getGalleryDetail = async () => {
      try {
        const result = await fetchGalleryDetail(idGallery);
        if (result) {
          setResults(result);
        }
      } catch (error) {
        console.error("Error fetching accommodation:", error);
      }
    };

    getGalleryDetail();
  }, [idGallery]);

  const [open, setOpen] = useState(false);
  const handleOpen = () => setOpen(true);
  const handleClose = () => {
    setOpen(false);
    setCurrentSlide(0);
  };
  const settings = {
    dots: false,
    infinite: true,
    speed: 500,
    slidesToShow: 1,
    slidesToScroll: 1,
    beforeChange: (current, next) => setCurrentSlide(next),
    nextArrow: <StyledArrow className="slick-next" />,
    prevArrow: <StyledArrow className="slick-prev" />,
  };

  const style = {
    position: "absolute",
    top: "50%",
    left: "50%",
    transform: "translate(-50%, -50%)",
    width: "100%",
    p: 4,
  };

  const downloadImage = (url, name) => {
    // Creating a temporary anchor tag for downloading the image
    const link = document.createElement("a");
    link.href = url; // URL of the image
    link.download = name; // Set a name for the image file
    link.click(); // Trigger the download
  };
  return (
    <Wrapper>
      <HeaderBack title="News & Gallery" type="dark" disableHelp={true} />
      <Gap height="1rem" />
      <p className="heading-01 subtle">{results?.title}</p>
      <Gap height="2rem" />
      <p className="body-02">{results?.total_image} Total images</p>

      <Gap height="1rem" />
      <ImageListWrapper>
        {results?.images?.map((val, index) => {
          return (
            <div onClick={handleOpen}>
              <img src={`${IMAGE_URL_BASE}${val}`} key={index} alt="example" />
            </div>
          );
        })}
      </ImageListWrapper>

      <Gap height="5rem" />
      <Modal open={open} onClose={handleClose}>
        <Box sx={style}>
          <div style={{ position: "relative" }}>
            <Slider {...settings}>
              {results?.images?.map((val, index) => {
                const imageUrl = `${IMAGE_URL_BASE}${val}`;
                const imageName = `image-${index}.jpg`; // Image name format, you can customize this
                return (
                  <ImageContainer
                    key={index}
                    onClick={() => downloadImage(imageUrl, imageName)}
                  >
                    <img
                      src={`${IMAGE_URL_BASE}${val}`}
                      alt={`Image ${index}`}
                    />
                  </ImageContainer>
                );
              })}
            </Slider>
            <div
              style={{
                textAlign: "center",
                color: "white",
                paddingTop: "1.6rem",
              }}
              className="body-01"
            >
              Photo {currentSlide + 1} of {results?.total_image}
            </div>
          </div>
        </Box>
      </Modal>
    </Wrapper>
  );
};

export default GalleryComponent;
