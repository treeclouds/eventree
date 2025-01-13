import React, { useState } from "react";
import { Form, Input, StyledSelect } from "./element";
import Button from "../Button";
import Gap from "../Gap";

const EditProfile = () => {
  const [formData, setFormData] = useState({
    name: "",
    email: "",
    phone: "",
    dealer: "",
    city: "",
    mealPreference: "",
  });

  const handleInputChange = (e) => {
    const { name, value } = e.target;
    setFormData((prevState) => ({
      ...prevState,
      [name]: value, // Update the value of the corresponding field
    }));
  };
  const handleSubmit = (e) => {
    e.preventDefault();
    // Logic for form submission
    console.log("formData:", formData);
  };
  const handleBack = () => {};
  return (
    <div>
      <Form onSubmit={handleSubmit}>
        <img
          className="cursor-pointer"
          src={"/icons/back-arrow.svg"}
          alt="arrow-back"
          onClick={handleBack}
        />
        <Gap height="1rem" />

        <h2 className="heading-06">Your Profile</h2>
        <Gap height="1rem" />
        <p className="body-02">Name</p>
        <Input
          type="text"
          name="name"
          placeholder="Enter your name"
          value={formData.name}
          onChange={handleInputChange}
        />

        <p>Email address</p>
        <Input
          type="email"
          name="email"
          placeholder="Email Address"
          value={formData.email}
          onChange={handleInputChange}
        />

        <p>Phone number</p>
        <Input
          type="tel"
          name="phone"
          placeholder="Phone Number"
          value={formData.phone}
          onChange={handleInputChange}
        />

        <p>Dealer</p>
        <Input
          type="text"
          name="dealer"
          placeholder="Dealer"
          value={formData.dealer}
          onChange={handleInputChange}
        />

        <p>City</p>
        <StyledSelect
          name="city"
          value={formData.city}
          onChange={handleInputChange}
        >
          <option value="">Select a city</option>
          <option value="New York">New York</option>
          <option value="Tokyo">Tokyo</option>
        </StyledSelect>

        <p>Meal Preference</p>
        <StyledSelect
          name="mealPreference"
          value={formData.mealPreference}
          onChange={handleInputChange}
        >
          <option value="">Select a preference</option>
          <option value="Vegan">Vegan</option>
          <option value="Non-Vegan">Non-Vegan</option>
        </StyledSelect>

        <Gap height="1rem" />
        <Button type="submit" disabled={false}>
          Save
        </Button>
      </Form>
    </div>
  );
};

export default EditProfile;
