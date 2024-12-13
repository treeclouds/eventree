// pages/login.js
import React, { useState } from "react";
import { Container, Form, Input, Button } from "./element";
import { useRouter } from "next/router";
import LoadingComponent from "../LoadingComponent";

const LoginForm = () => {
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const router = useRouter();
  const { username, passwords } = router.query;

  const handleSubmit = (e) => {
    e.preventDefault();
    // Logic for form submission
    console.log("Email:", email);
    console.log("Password:", password);
  };

  return (
    <>
      <Container>
        <Form onSubmit={handleSubmit}>
          <div style={{ textAlign: "center", width: "100%" }}>
            <LoadingComponent type="hashloader" size={20} color="#ff5733" />
          </div>
          <Input
            type="email"
            placeholder="Email Address"
            value={email}
            onChange={(e) => setEmail(e.target.value)}
          />
          <Input
            type="password"
            placeholder="Password"
            value={password}
            onChange={(e) => setPassword(e.target.value)}
          />
          <Button type="submit">Login</Button>
        </Form>
      </Container>
    </>
  );
};

export default LoginForm;
