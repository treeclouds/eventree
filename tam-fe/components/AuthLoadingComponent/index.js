import { LoadingComponent } from "@/components";
import { LoadingText, Logo, Container } from "@/components/LoginForm/element";
import Image from "next/image";
import LogoSvg from "@/assets/logo.svg";

export const AuthLoadingComponent = () => {
  return (
    <Container>
      <Logo>
        <Image src={LogoSvg} alt="Company Logo" priority />
      </Logo>
      {/* <LoadingComponent type="hashloader" size={50} color="#ff5733" /> */}
      <LoadingText>
        <p className="heading-01">One moment please,</p>
        <p className="heading-01">We're logging you in</p>
      </LoadingText>
    </Container>
  );
};
