import React, { useState, useEffect } from "react";
import { Card, Carousel, Gap, HeaderBack } from "..";
import { ImageListWrapper, Wrapper, SeeAllWrapper } from "./element";
import { useRouter } from "next/router";
import { fetchGalleryDetail, IMAGE_URL_BASE } from "@/services/api";
const GalleryComponent = () => {
  const router = useRouter();
  const idGallery = router.query.slug;
  const [results, setResults] = useState(null);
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
            <div>
              <img src={`${IMAGE_URL_BASE}${val}`} key={index} alt="example" />
            </div>
          );
        })}
      </ImageListWrapper>

      <Gap height="5rem" />
    </Wrapper>
  );
};

export default GalleryComponent;
