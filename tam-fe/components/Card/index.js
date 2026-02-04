import React from "react";
import { WrapperCard } from "./element";
import Gap from "../Gap";
import { useRouter } from "next/router";
import { IMAGE_URL_BASE } from "@/services/api";
const Card = ({ allowAccess, data, indexData, maxWidth = "unset" }) => {
  const router = useRouter();
  const handleClick = () => {
    router.push(`/programdetail/${data.program_id}`);
  };

  // Logika pengecekan apakah event sudah selesai
  const isFinished = data?.endDateTime
    ? new Date() > new Date(data.endDateTime)
    : false;

  const backgroundImg = `${IMAGE_URL_BASE}${data?.program_image}`;

  return (
      <WrapperCard
        bgImage={backgroundImg}
        onClick={allowAccess ? handleClick : undefined}
        maxWidth={maxWidth}
        className={`
          ${allowAccess ? "" : "disabled"}
          ${isFinished ? "finished" : ""}
          ${indexData === 0 || isFinished ? "no-clip" : ""}
        `}
      >


      {/* TAMPILKAN BADGE FINISHED JIKA SUDAH SELESAI */}
      {isFinished ? (
        <div className="badge-finished">Finished</div>
      ) : (
        /* UP NEXT BADGE HANYA TAMPIL JIKA TIDAK FINISHED */
        indexData === 0 && (
          <div className="badge-up-next">
            <span className="dot" />
            Up next
          </div>
        )
      )}

      {/* CONTENT */}
      <div className="content">
        <h2 className="title">{data?.program_name}</h2>
        <p className="location">{data?.location?.replace(/^[\s\-•]+/, "")}</p>
      </div>

      {/* FOOTER DATE TIME */}
      <div className="footer">
        <span style={{ whiteSpace: "pre-line", textAlign: "center" }}>
          {data?.date.replace(",", ",\n")}
        </span>
        <span className="divider" />
        <span>{data?.time}</span>
      </div>
    </WrapperCard>
  );
};


export default Card;
