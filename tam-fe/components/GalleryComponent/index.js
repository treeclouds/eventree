import React from "react";
import { Card, Carousel, Gap, HeaderBack } from "..";
import { ImageListWrapper, Wrapper, SeeAllWrapper } from "./element";
import { useRouter } from "next/router";
const GalleryComponent = () => {
  const router = useRouter();
  const imageList = [
    "https://images.unsplash.com/photo-1506748686214-e9df14d4d9d0", // Photo by eberhard grossgasteiger on Unsplash

    "https://images.pexels.com/photos/34950/pexels-photo.jpg", // Photo by Pixabay on Pexels
  ];

  const handleClick = () => {
    router.push("/gallerydetail/1"); // Navigate to the desired route
  };

  return (
    <Wrapper>
      <HeaderBack title="News & Gallery" type="dark" disableHelp={true} />
      <Gap height="1rem" />
      <p className="heading-01 subtle">Dealer People Award</p>

      <Gap height="1rem" />
      <ImageListWrapper>
        <Carousel>
          {imageList.map((val, index) => {
            return (
              <>
                <img src={val} key={index} alt="example" />
              </>
            );
          })}
          <SeeAllWrapper onClick={handleClick}>
            <span>See All</span>
          </SeeAllWrapper>
        </Carousel>
      </ImageListWrapper>

      <Gap height="1rem" />
      <p className="heading-01 subtle">Service Manager Dinner</p>
      <Gap height="1rem" />
      <ImageListWrapper>
        <Carousel>
          {imageList.map((val, index) => {
            return (
              <>
                <img src={val} key={index} alt="example" />
              </>
            );
          })}
          <SeeAllWrapper onClick={handleClick}>
            <span>See All</span>
          </SeeAllWrapper>
        </Carousel>
      </ImageListWrapper>

      <Gap height="1rem" />
      <p className="heading-01 subtle">Toyota Dealer Convention</p>
      <Gap height="1rem" />
      <ImageListWrapper>
        <Carousel>
          {imageList.map((val, index) => {
            return (
              <>
                <img src={val} key={index} alt="example" />
              </>
            );
          })}
          <SeeAllWrapper onClick={handleClick}>
            <span>See All</span>
          </SeeAllWrapper>
        </Carousel>
      </ImageListWrapper>

      <Gap height="3rem" />
    </Wrapper>
  );
};

export default GalleryComponent;
