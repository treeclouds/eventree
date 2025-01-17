import { useState } from "react";
import styled from "styled-components";
import KeyboardArrowUpIcon from "@mui/icons-material/KeyboardArrowUp";
import KeyboardArrowDownIcon from "@mui/icons-material/KeyboardArrowDown";
import { colors } from "@/utils/colors";

const Accordion = ({ title, children }) => {
  const [isOpen, setIsOpen] = useState(false);

  const toggleAccordion = () => {
    setIsOpen((prev) => !prev);
  };

  return (
    <AccordionWrapper>
      <div className="accordion-header" onClick={toggleAccordion}>
        <p className="accordion-title">{title}</p>
        {isOpen ? (
          <KeyboardArrowUpIcon fontSize="small" />
        ) : (
          <KeyboardArrowDownIcon fontSize="small" />
        )}
      </div>

      {isOpen && <div className="accordion-content">{children}</div>}
    </AccordionWrapper>
  );
};

export default Accordion;

export const AccordionWrapper = styled.div`
  background-color: ${colors.white};
  border-radius: 14px;
  overflow: hidden;
  margin-bottom: 16px;

  .accordion-header {
    cursor: pointer;
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 16px;
    background-color: ${colors.lightGrey};
    transition: background-color 0.3s;

    &:hover {
      background-color: ${colors.grey};
    }
  }

  .accordion-title {
    font-size: 18px;
    font-weight: 500;
  }

  .accordion-content {
    padding: 0 5% 0 11%;
    background-color: ${colors.white};
    animation: fadeIn 0.3s ease-in-out;

    @keyframes fadeIn {
      from {
        opacity: 0;
        transform: translateY(-5px);
      }
      to {
        opacity: 1;
        transform: translateY(0);
      }
    }
  }
`;
