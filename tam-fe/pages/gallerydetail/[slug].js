import { GalleryDetailComponent } from "@/components";
import { useRouter } from "next/router";

const DetailGallery = () => {
  const router = useRouter();
  const { slug } = router.query;
  return (
    <div>
      <GalleryDetailComponent />
    </div>
  );
};

export default DetailGallery;
