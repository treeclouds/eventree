import React from "react";
import { Container, Form, Logo, LoadingText, MessageText, EmailButton } from "./element";
import { useRouter } from "next/router";
import LoadingComponent from "../LoadingComponent";
import { useState } from "react";
import Image from "next/image";
import LogoSvg from "@/assets/logo.svg";

const LoginForm = () => {
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const router = useRouter();
  const { username, passwords } = router.query;
  const isMagicLogin = router.pathname.startsWith('/login/magic');

  const handleSubmit = (e) => {
    e.preventDefault();
    console.log("Email:", email);
    console.log("Password:", password);
  };

  const openEmailApp = () => {
    // For iOS
    if (navigator.userAgent.match(/iPhone|iPad|iPod/i)) {
      window.location.href = 'shortcuts://run-shortcut?name=Mail';
      
      // Fallback after a short delay if Shortcuts doesn't open
      setTimeout(() => {
        if (document.hasFocus()) {
          window.location.href = 'https://mail.google.com';
        }
      }, 500);
      return;
    }
    
    // For Android
    if (navigator.userAgent.match(/Android/i)) {
      window.location.href = 'intent://inbox/#Intent;scheme=mailto;package=com.google.android.gm;end';
      
      // Fallback after a short delay
      setTimeout(() => {
        if (document.hasFocus()) {
          window.location.href = 'https://mail.google.com';
        }
      }, 500);
      return;
    }
    
    // Default fallback for other devices
    window.location.href = 'https://mail.google.com';
  };

  return (
    <Container>
      <Logo>
        <Image src={LogoSvg} alt="Company Logo" width={120} height={120} priority />
      </Logo>
      <Form onSubmit={handleSubmit}>
        {isMagicLogin ? (
          <>
            <LoadingComponent type="hashloader" size={50} color="#ff5733" />
            <LoadingText>
              <h2>One moment please,</h2>
              <p>We're logging you in</p>
            </LoadingText>
          </>
        ) : (
          <>
            <MessageText>
              <h2>Welcome!</h2>
              <p>Please check your invitation email to continue.</p>
            </MessageText>
            <EmailButton onClick={openEmailApp} as="button" type="button">
              Open Email App
            </EmailButton>
          </>
        )}
      </Form>
    </Container>
  );
};

export default LoginForm;