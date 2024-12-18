import React from "react";
import { Card, Carousel, Gap, HeaderBack } from "..";
import { ImageListWrapper, Wrapper, SeeAllWrapper } from "./element";
import { useRouter } from "next/router";
const GalleryComponent = () => {
  const router = useRouter();
  const imageList = [
    "https://images.unsplash.com/photo-1506748686214-e9df14d4d9d0", // Photo by eberhard grossgasteiger on Unsplash
    "https://images.pexels.com/photos/414612/pexels-photo-414612.jpeg", // Photo by Pixabay on Pexels
    "https://cdn.pixabay.com/photo/2015/04/23/22/00/tree-736885_960_720.jpg", // Photo by Free-Photos on Pixabay
    "https://images.unsplash.com/photo-1518837695005-2083093ee35b", // Photo by chuttersnap on Unsplash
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
    </Wrapper>
  );
};

export default GalleryComponent;
