import { LoadingComponent } from "@/components";
import { LoadingText, Logo, Container } from "@/components/LoginForm/element";
import Image from "next/image";
import LogoSvg from "@/assets/logo.svg";

export const AuthLoadingComponent = () => {
  return (
    <Container>
      <Logo>
        <Image src={LogoSvg} alt="Company Logo" width={120} height={120} priority />
      </Logo>
      <LoadingComponent type="hashloader" size={50} color="#ff5733" />
      <LoadingText>
        <h2>One moment please,</h2>
        <p>We're logging you in</p>
      </LoadingText>
    </Container>
  );
};
