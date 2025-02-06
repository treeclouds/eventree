import React, { useState, useEffect, useCallback } from "react";
import Image from "next/image";
import { Card, Carousel, Gap, HeaderBack, LoadingComponent } from "..";
import {
  ImageListWrapper,
  Wrapper,
  StyledArrow,
  ImageContainer,
  CategoryWrapper,
} from "./element";
import { useRouter } from "next/router";
import { fetchGalleryDetail, IMAGE_URL_BASE } from "@/services/api";
import Slider from "react-slick";
import Skeleton from "@mui/material/Skeleton";
import "slick-carousel/slick/slick.css";
import "slick-carousel/slick/slick-theme.css";
import Modal from "@mui/material/Modal";
import Box from "@mui/material/Box";
import { Button } from "../LoginForm/element";
const GalleryComponent = () => {
  const router = useRouter();
  const idGallery = router.query.slug;
  const [results, setResults] = useState({ images: [] }); // Initialize as an empty array for images
  const [page, setPage] = useState(1); // Track the current page
  const [loading, setLoading] = useState(false); // For loading state
  const [hasMore, setHasMore] = useState(true); // To know if there's more data
  const [currentSlide, setCurrentSlide] = useState(0);
  const [selectCategory, setSelectCategory] = useState("");
  const [categoryList, setCategoryList] = useState([]);
  const [selectImagetoZoom, setSelectImagetoZoom] = useState("");
  const [firstLoading, setFirstLoading] = useState(true);
  const [totalImage, setTotalImage] = useState(0);
  const skeletonLoop = 8;

  useEffect(() => {
    if (!idGallery) return; // Ensure idGallery exists before making the API call
    setHasMore(true);
    const initializeGallery = async () => {
      const initialResult = await fetchGalleryDetail(
        idGallery,
        1,
        selectCategory
      ); // Start from page 1
      if (initialResult) {
        setFirstLoading(false);
        setResults(initialResult.result);
        setTotalImage(initialResult?.pagination?.totalImages);
        setCategoryList(initialResult.category);
        setPage(2); // Prepare for the next page
      }
    };

    initializeGallery();
  }, [idGallery, selectCategory]);
  // Scroll event listener
  const loadMore = useCallback(async () => {
    if (!hasMore || loading) return;

    setLoading(true);
    try {
      const results = await fetchGalleryDetail(idGallery, page, selectCategory);
      if (results?.result?.images?.length) {
        setResults((prev) => ({
          ...prev,
          images: [
            ...prev.images,
            ...results?.result?.images?.filter(
              (image) => !prev.images.find((prevImage) => prevImage === image)
            ),
          ],
        }));
        setPage((prevPage) => prevPage + 1);
      } else {
        setHasMore(false);
      }
    } catch (error) {
      console.error("Error loading more images:", error);
    } finally {
      setLoading(false);
    }
  }, [idGallery, page, hasMore, loading]);

  useEffect(() => {
    const handleScroll = () => {
      if (
        window.innerHeight + window.scrollY >=
          document.body.offsetHeight - 500 &&
        !loading
      ) {
        loadMore();
      }
    };

    window.addEventListener("scroll", handleScroll);
    return () => {
      window.removeEventListener("scroll", handleScroll);
    };
  }, [loadMore, loading]);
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
      <CategoryWrapper>
        <div
          className={selectCategory === "" ? "active" : "item"}
          onClick={() => setSelectCategory("")}
        >
          All
        </div>
        {categoryList
          ?.filter((val) => val !== null) // Remove null values
          .map((val, index) => {
            return (
              <div
                key={index} // You should provide a unique key for each element in a list
                className={selectCategory === val ? "active" : "item"}
                onClick={() => {
                  setPage(1);
                  setSelectCategory(val); // Set the selected category
                  setHasMore(true); // Trigger setHasMore when a category is selected
                }}
              >
                {val}
              </div>
            );
          })}
      </CategoryWrapper>

      <Gap height="2rem" />
      <p className="body-02">{totalImage || 0} Photos</p>

      <Gap height="1rem" />
      {firstLoading ? (
        <ImageListWrapper>
          {Array.from({ length: skeletonLoop }).map((_, index) => (
            <div key={index}>
              <Skeleton
                animation="wave"
                variant="rectangular"
                width={"auto"}
                height={200}
                sx={{ borderRadius: "12px" }}
              />
            </div>
          ))}
        </ImageListWrapper>
      ) : (
        <ImageListWrapper>
          {results?.images?.map((val, index) => (
            <div onClick={handleOpen} key={index}>
              <Image
                src={`${IMAGE_URL_BASE}${val}`} // Optimized image URL
                alt={`Image ${index}`}
                width={300} // Adjust dimensions based on your layout
                height={200} // Adjust dimensions based on your layout
                placeholder="blur" // Optional: Blur effect while loading
                blurDataURL={`${IMAGE_URL_BASE}${val}?w=10&q=10`} // Low-quality preview
                quality={75} // Set quality to balance performance and clarity
                unoptimized
                onClick={() => setSelectImagetoZoom(`${IMAGE_URL_BASE}${val}`)}
              />
            </div>
          ))}
          {loading && <p>Loading more...</p>}
          {!hasMore && <p>No more data to load.</p>}
        </ImageListWrapper>
      )}

      <Gap height="5rem" />
      <Modal open={open} onClose={handleClose}>
        <Box sx={style}>
          <div style={{ position: "relative" }}>
            <ImageContainer>
              <img src={selectImagetoZoom} alt={`Image ${currentSlide}`} />
            </ImageContainer>

            <Button
              onClick={() => downloadImage(selectImagetoZoom, "Event Image")}
            >
              Download
            </Button>
          </div>
        </Box>
      </Modal>
    </Wrapper>
  );
};

export default GalleryComponent;
