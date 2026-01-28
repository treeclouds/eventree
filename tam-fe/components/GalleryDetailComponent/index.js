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
  const totalCategories = categoryList?.filter(val => val !== null).length + 1;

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
          thumbnails: [
            ...(prev.thumbnails || []),
            ...(results?.result?.thumbnails || [])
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
    dots: false, // Enable dots for navigation
    infinite: false,
    speed: 500,
    slidesToShow: Math.min(3, totalCategories),
    slidesToScroll: Math.min(3, totalCategories),
    initialSlide: 0,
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

      <Gap height="1rem" />
      
      {/* Render kategori dengan kondisi */}
      {totalCategories <= 1 ? (
        // Jika hanya ada "All" kategori, render tanpa slider
        <div className="category-container">
          <div
            className={selectCategory === "" ? "active" : "item"}
            style={{padding : '3px 52px'}}
            onClick={() => setSelectCategory("")}
          >
            All
          </div>
        </div>
      ) : (
        // Jika ada lebih dari 1 kategori, gunakan slider
        <Slider {...settings}>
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
        </Slider>
      )}

      <Gap height="1rem" />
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
          {results?.images?.map((val, index) => {
            // Use thumbnail if available for the initial view
            const thumbnailUrl = results?.thumbnails?.[index]
              ? `${IMAGE_URL_BASE}${results.thumbnails[index]}`
              : `${IMAGE_URL_BASE}${val}`;

            return (
              <div onClick={handleOpen} key={index}>
                <Image
                  src={thumbnailUrl} // Use thumbnail for grid display
                  alt={`Image ${index}`}
                  width={300}
                  height={200}
                  placeholder="blur"
                  blurDataURL={`${thumbnailUrl}?w=10&q=10`} // Use thumbnail for blur placeholder
                  quality={75}
                  unoptimized
                  onClick={() => setSelectImagetoZoom(`${IMAGE_URL_BASE}${val}`)} // Full size for modal
                />
              </div>
            );
          })}
          {loading && <p>Loading more...</p>}
          {!hasMore && <p>No more data to load.</p>}
        </ImageListWrapper>
      )}

      <Gap height="5rem" />
      <Modal
        open={open}
        onClose={handleClose}
        sx={{
          '& .MuiModal-backdrop': {
            backgroundColor: 'rgba(0, 0, 0, 0.95)'
          }
        }}
      >
        <Box sx={{
          position: 'absolute',
          top: '50%',
          left: '50%',
          transform: 'translate(-50%, -50%)',
          width: '90%',
          height: '90%',
          maxWidth: '1200px',
          maxHeight: '800px',
          bgcolor: 'transparent',
          p: 0,
          outline: 'none'
        }}>
          <div style={{
            position: 'relative',
            width: '100%',
            height: '100%',
            display: 'flex',
            alignItems: 'center',
            justifyContent: 'center'
          }}>
            <img
              src={selectImagetoZoom}
              alt={`Image ${currentSlide}`}
              style={{
                maxWidth: '100%',
                maxHeight: '100%',
                objectFit: 'contain'
              }}
            />

            <button
              onClick={handleClose}
              style={{
                position: 'absolute',
                top: '-15px',
                right: '0',
                background: 'none',
                border: 'none',
                color: 'white',
                fontSize: '30px',
                cursor: 'pointer',
                padding: '0'
              }}
            >
              ×
            </button>

            <Button
              onClick={() => downloadImage(selectImagetoZoom, "Event Image")}
              style={{
                position: 'absolute',
                bottom: '-10px',
                right: '0',
                backgroundColor: 'rgba(255, 255, 255, 0.1)',
                color: 'white',
                border: '1px solid rgba(255, 255, 255, 0.3)'
              }}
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
