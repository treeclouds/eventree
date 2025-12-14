import React, { useEffect, useState } from "react";
import { Card, Carousel, Gap, HeaderBack } from "..";
import { ImageListWrapper, Wrapper, SeeAllWrapper } from "./element";
import { useRouter } from "next/router";
import { fetchGalleryNews, IMAGE_URL_BASE } from "@/services/api";
const GalleryComponent = () => {
  const router = useRouter();

  const [gallery, setGallery] = useState(null);

  useEffect(() => {
    const getGallery = async () => {
      try {
        const result = await fetchGalleryNews();
        if (result?.length > 0) {
          setGallery(result);
        }
      } catch (error) {
        console.error("Error fetching accommodation:", error);
      }
    };

    getGallery();
  }, []);

  const handleClick = (id) => {
    router.push(`/gallerydetail/${id || "1"}`); // Navigate to the desired route
  };

  return (
    <Wrapper>
      <HeaderBack title="News & Gallery" type="dark" disableHelp={true} />
      <Gap height="1rem" />

      {gallery?.map((val, index) => {
        return (
          <div key={index}>
            <div style={{ alignItems:"center",display: "flex", justifyContent: "space-between" }}>
              <p className="heading-01 subtle">{val?.title || "Empty title"}</p>
              <p onClick={() => handleClick(val.id)}>See all</p>
            </div>
            <Gap height="1rem" />
            <ImageListWrapper>
              <Carousel>
                {val?.images?.length > 0 ? (
                  val?.images?.slice(0, 3)?.map((val2, index2) => {
                    // Use thumbnail if available, otherwise use original image
                    const thumbnailUrl = val?.thumbnails?.[index2]
                      ? `${IMAGE_URL_BASE}${val.thumbnails[index2]}`
                      : `${IMAGE_URL_BASE}${val2}`;

                    return (
                      <img
                        src={thumbnailUrl}
                        key={index2}
                        alt="example"
                        onClick={() => handleClick(val.id)}
                        // Load full size image on click for quality
                        onMouseEnter={(e) => {
                          e.target.src = `${IMAGE_URL_BASE}${val2}`;
                        }}
                        onMouseLeave={(e) => {
                          e.target.src = thumbnailUrl;
                        }}
                      />
                    );
                  })
                ) : (
                  <div className="empty-list">
                    <img
                      src="/images/empty-gallery.svg"
                      alt="empty"
                      style={{
                        width: "100%",
                        objectFit: "cover",
                      }}
                    />
                  </div> // Placeholder for empty images
                )}
                {val?.images?.length > 0 && (
                  <SeeAllWrapper
                    style={{ width: "calc(100vw - 0px)" }}
                    onClick={() => handleClick(val.id)}
                  >
                    <div className="text-section">See All</div>
                  </SeeAllWrapper>
                )}
              </Carousel>
            </ImageListWrapper>
            <Gap height="4em" />
          </div>
        );
      })}

      <Gap height="3rem" />
    </Wrapper>
  );
};

export default GalleryComponent;
