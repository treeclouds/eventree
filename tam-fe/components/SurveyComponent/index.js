import React, { useState } from "react";
import {
  TitleWrapper,
  Wrapper,
  QuestionWrapper,
  ButtonWrapper,
  RadioSection,
} from "./element";
import Gap from "../Gap";
import CloseIcon from "@mui/icons-material/Close";
import Button from "../Button";
import Warning from "../Warning";

const Survey = () => {
  const surveyData = [
    {
      type: "essay",
      question: "What is your opinion on sustainable energy?",
      answer: "",
    },
    {
      type: "multiple",
      question: "How satisfied are you with our service?",
      options: [
        "Very Satisfied",
        "Satisfied",
        "Neutral",
        "Dissatisfied",
        "Very Dissatisfied",
      ],
      answer: "",
    },

    {
      type: "multiple",
      question: "Which of these environmental issues concern you the most?",
      options: [
        "Climate Change",
        "Pollution",
        "Deforestation",
        "Overpopulation",
        "Other",
      ],
      answer: "",
    },
  ];

  const [currentIndex, setCurrentIndex] = useState(0); // Keep track of the current question index
  const [answers, setAnswers] = useState(surveyData); // Store all answers
  const [cancelMessage, setCancelMessage] = useState(false);
  const handleInputChange = (index, value) => {
    const updatedAnswers = [...answers];
    updatedAnswers[index].answer = value;
    setAnswers(updatedAnswers);
  };

  const handleNext = () => {
    if (currentIndex < surveyData.length - 1) {
      setCurrentIndex(currentIndex + 1);
    }
  };

  const handleSubmit = (e) => {
    e.preventDefault();
    console.log("Survey Submitted", answers);
    // Handle form submission logic here
  };

  const activeSurveyData = [
    {
      thumbnail: "/images/background-survey.png",
      title: "Gala Dinner",
      description: "Required to claim souvenir",
    },
  ];

  const handleClose = () => {
    setCancelMessage(true);
  };
  const handleCancel = () => {
    setCancelMessage(false);
  };

  return (
    <>
      {cancelMessage && (
        <Warning
          handleCancel={handleCancel}
          message="Are you sure want to cancel the survey?"
        />
      )}
      <Wrapper>
        <div className="cancel-section">
          <CloseIcon sx={{ float: "right" }} onClick={handleClose} />
        </div>

        <Gap height="1rem" />
        <TitleWrapper>
          {activeSurveyData.map((item, index) => (
            <div className="item" key={index}>
              <div>
                <img
                  className="thumbnail"
                  src={item.thumbnail}
                  alt="background"
                />
              </div>
              <div>
                <p className="body-01 semibold">
                  {item.title || "Gala Dinner"}
                </p>
              </div>
            </div>
          ))}
        </TitleWrapper>

        <Gap height="1rem" />
        <QuestionWrapper>
          <div>
            <p className="heading-03">{surveyData[currentIndex].question}</p>
            <Gap height="1rem" />
            <hr />
            <Gap height="1rem" />
            {surveyData[currentIndex].type === "essay" ? (
              <textarea
                className="body-01"
                value={answers[currentIndex].answer}
                onChange={(e) =>
                  handleInputChange(currentIndex, e.target.value)
                }
                placeholder="(Optional) Type your review here...."
                rows="5"
                style={{
                  border: "none",
                  outline: "none", // Removes focus border when clicking on the textarea
                  width: "100%", // Optional, ensures it takes full width of parent
                  resize: "none", // Prevents resizing
                }}
              />
            ) : surveyData[currentIndex].type === "multiple" ? (
              <div>
                {surveyData[currentIndex].options.map((option, optionIndex) => (
                  <RadioSection
                    key={optionIndex}
                    isSelected={answers[currentIndex].answer === option} // Pass isSelected prop to style
                  >
                    <span className="body-01">{option}</span>
                    <input
                      type="radio"
                      name={`question-${currentIndex}`}
                      value={option}
                      checked={answers[currentIndex].answer === option}
                      onChange={() => handleInputChange(currentIndex, option)}
                    />
                  </RadioSection>
                ))}
              </div>
            ) : null}
          </div>
        </QuestionWrapper>
      </Wrapper>
      <ButtonWrapper>
        {currentIndex < surveyData.length - 1 ? (
          <Button disabled={false} onClick={handleNext}>
            Continue
          </Button>
        ) : (
          <Button disabled={false} onClick={handleSubmit}>
            Submit Survey
          </Button>
        )}
      </ButtonWrapper>
    </>
  );
};

export default Survey;
