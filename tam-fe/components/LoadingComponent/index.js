import {
  BarLoader,
  BeatLoader,
  BounceLoader,
  CircleLoader,
  ClimbingBoxLoader,
  ClipLoader,
  ClockLoader,
  DotLoader,
  FadeLoader,
  GridLoader,
  HashLoader,
  MoonLoader,
  PacmanLoader,
  PropagateLoader,
  PuffLoader,
  PulseLoader,
  RingLoader,
  RiseLoader,
  RotateLoader,
  ScaleLoader,
  SkewLoader,
  SquareLoader,
  SyncLoader,
} from "react-spinners";

export default function LoadingComponent({
  type = "cliploader", // Default to cliploader
  color = "#123abc",
  size = 50,
  width = 100, // Some loaders require width
  height = 10, // Some loaders require height
  speedMultiplier = 1, // For animation speed
  customStyles = {}, // Custom CSS
}) {
  // Map of loader types to corresponding components with small capital keys
  const loaderMap = {
    barloader: (
      <BarLoader color={color} width={width} cssOverride={customStyles} />
    ),
    beatloader: (
      <BeatLoader color={color} size={size} cssOverride={customStyles} />
    ),
    bounceloader: (
      <BounceLoader color={color} size={size} cssOverride={customStyles} />
    ),
    circleloader: (
      <CircleLoader color={color} size={size} cssOverride={customStyles} />
    ),
    climbingboxloader: (
      <ClimbingBoxLoader color={color} size={size} cssOverride={customStyles} />
    ),
    cliploader: (
      <ClipLoader
        color={color}
        size={size}
        speedMultiplier={speedMultiplier}
        cssOverride={customStyles}
      />
    ),
    clockloader: (
      <ClockLoader color={color} size={size} cssOverride={customStyles} />
    ),
    dotloader: (
      <DotLoader color={color} size={size} cssOverride={customStyles} />
    ),
    fadeloader: (
      <FadeLoader
        color={color}
        height={height}
        width={width}
        cssOverride={customStyles}
      />
    ),
    gridloader: (
      <GridLoader color={color} size={size} cssOverride={customStyles} />
    ),
    hashloader: (
      <HashLoader color={color} size={size} cssOverride={customStyles} />
    ),
    moonloader: (
      <MoonLoader color={color} size={size} cssOverride={customStyles} />
    ),
    pacmanloader: (
      <PacmanLoader color={color} size={size} cssOverride={customStyles} />
    ),
    propagateloader: (
      <PropagateLoader color={color} size={size} cssOverride={customStyles} />
    ),
    puffloader: (
      <PuffLoader color={color} size={size} cssOverride={customStyles} />
    ),
    pulseloader: (
      <PulseLoader color={color} size={size} cssOverride={customStyles} />
    ),
    ringloader: (
      <RingLoader color={color} size={size} cssOverride={customStyles} />
    ),
    riseloader: (
      <RiseLoader color={color} size={size} cssOverride={customStyles} />
    ),
    rotateloader: (
      <RotateLoader color={color} size={size} cssOverride={customStyles} />
    ),
    scaleloader: (
      <ScaleLoader
        color={color}
        height={height}
        width={width}
        cssOverride={customStyles}
      />
    ),
    skewloader: (
      <SkewLoader color={color} size={size} cssOverride={customStyles} />
    ),
    squareloader: (
      <SquareLoader color={color} size={size} cssOverride={customStyles} />
    ),
    syncloader: (
      <SyncLoader color={color} size={size} cssOverride={customStyles} />
    ),
  };

  return (
    <div>
      {loaderMap[type] || <ClipLoader color={color} size={size} />}{" "}
      {/* Fallback to ClipLoader */}
    </div>
  );
}
