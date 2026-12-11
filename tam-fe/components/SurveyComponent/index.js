import React, { useEffect, useState } from "react";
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
import { useRouter } from "next/router";
import { fetchSurveyDetail, IMAGE_URL_BASE, postSurvey } from "@/services/api";
import i18n from "i18next";

const Survey = () => {
  const router = useRouter();
  const { slug } = router.query;
  const { t } = i18n;

  const [surveyData, setSurveyData] = useState(null);
  const [headerData, setHeaderData] = useState(null);

  const [currentIndex, setCurrentIndex] = useState(0); // Keep track of the current question index
  const [answers, setAnswers] = useState([]); // Store all answers
  const [cancelMessage, setCancelMessage] = useState(false);
  const [isExiting, setIsExiting] = useState(false);
  const [isSubmitting, setIsSubmitting] = useState(false);

  useEffect(() => {
    const getDetail = async () => {
      try {
        const result = await fetchSurveyDetail(slug);
        if (result?.data) {
          // A completed survey cannot be filled in again.
          if (result.data.status === "COMPLETED") {
            router.replace("/souvenir");
            return;
          }
          setSurveyData(result?.data?.question);
          setHeaderData(result?.data?.survey);

          const initialAnswers = result.data.question.map((q) => ({
            id: q.id,
            value: null, // Start with null values
          }));
          setAnswers(initialAnswers);
        } else {
          alert("Survey data is missing.");
        }
      } catch (error) {
        console.error("Error fetching survey details:", error);
        alert("Failed to load survey data.");
      }
    };

    if (slug) {
      getDetail();
    }
  }, [slug, router]);

  const handleInputChange = (index, value) => {
    const updatedAnswers = [...answers];
    updatedAnswers[index] = { ...updatedAnswers[index], value };
    setAnswers(updatedAnswers);
  };

  const handleNext = () => {
    if (currentIndex < surveyData?.length - 1) {
      setIsExiting(true);
      setTimeout(() => {
        setCurrentIndex(currentIndex + 1);
        setIsExiting(false);
      }, 300); // Match this with animation duration
    }
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    // Ignore repeated taps while the first submit is in flight.
    if (isSubmitting) return;
    setIsSubmitting(true);

    const payload = {
      answer: answers,
    };

    try {
      const result = await postSurvey(slug, payload);
      if (result?.status === true) {
        router.push("/souvenir"); // Redirect on success
        return;
      }
      alert("Failed to submit the survey. Please try again.");
    } catch (error) {
      console.error("Error submitting survey:", error);
      if (error?.status === 409) {
        // Already submitted (e.g. from another tab): nothing left to do here.
        router.push("/souvenir");
        return;
      }
      alert(error?.message || "Failed to submit the survey. Please try again.");
    }
    setIsSubmitting(false);
  };

  const handleClose = () => {
    setCancelMessage(true);
  };

  const handleCancel = () => {
    setCancelMessage(false);
  };

  const isAnswerProvided = () => {
    const currentAnswer = answers[currentIndex]?.value;
    return currentAnswer && currentAnswer.trim() !== ""; // Ensure it's not empty or just spaces
  };

  if (!surveyData || !headerData) {
    return <p>Loading survey data...</p>;
  }

  return (
    <>
      {cancelMessage && (
        <Warning
          handleCancel={handleCancel}
          header={t("souvenir.cancel-header")}
          body={t("souvenir.cancel-body")}
          cancelNo={t("souvenir.cancel-no")}
          cancelYes={t("souvenir.cancel-yes")}
        />
      )}
      <Wrapper>
        <div className="cancel-section">
          <CloseIcon sx={{ float: "right" }} onClick={handleClose} />
        </div>

        <Gap height="1rem" />
        <TitleWrapper>
          <div className="item">
            <div>
              <img
                className="thumbnail"
                src={`${IMAGE_URL_BASE}${headerData?.program_image}`}
                alt="background"
              />
            </div>
            <div>
              <p className="body-01 semibold">
                {headerData?.program_name || "Gala Dinner"}
              </p>
            </div>
          </div>
        </TitleWrapper>

        <Gap height="1rem" />
        <QuestionWrapper isExiting={isExiting}>
          <div>
            <p className="heading-03">{surveyData?.[currentIndex]?.question}</p>
            <Gap height="1rem" />
            <hr />
            <Gap height="1rem" />
            {surveyData?.[currentIndex]?.type === "free_text" ? (
              <textarea
                className="body-01"
                value={answers[currentIndex]?.value || ""}
                onChange={(e) =>
                  handleInputChange(currentIndex, e.target.value)
                }
                placeholder="Type your review here...."
                rows="5"
                style={{
                  border: "none",
                  outline: "none", // Removes focus border when clicking on the textarea
                  width: "100%", // Optional, ensures it takes full width of parent
                  resize: "none", // Prevents resizing
                }}
              />
            ) : surveyData?.[currentIndex]?.type === "select_option" ? (
              <div>
                {surveyData[currentIndex]?.options?.map((option, optionIndex) => (
                  <RadioSection
                    key={optionIndex} // Using index as key, but you might want to use a unique value if available
                    isSelected={answers[currentIndex]?.value === option} // Pass isSelected prop to style
                  >
                    <span className="body-01">{option}</span>
                    <input
                      type="radio"
                      name={`question-${currentIndex}`}
                      value={option}
                      checked={answers[currentIndex]?.value === option}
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
        {currentIndex < surveyData?.length - 1 ? (
          <Button disabled={!isAnswerProvided()} onClick={handleNext}>
            {t("continue")}
          </Button>
        ) : (
          <Button disabled={!isAnswerProvided() || isSubmitting} onClick={handleSubmit}>
            {t("submit")} Survey
          </Button>
        )}
      </ButtonWrapper>
    </>
  );
};

export default Survey;
