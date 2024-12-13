// components/Gap.js
import React from "react";

const Gap = ({ height = "1rem" }) => {
  return <div style={{ height: `${height}`, width: "100%" }} />;
};

export default Gap;
