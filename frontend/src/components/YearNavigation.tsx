import React from "react";
import { COLORS } from "../constants/colors";

interface YearNavigationProps {
  currentYear: number;
  onYearChange: (year: number) => void;
}

export function YearNavigation({
  currentYear,
  onYearChange,
}: YearNavigationProps) {
  const containerStyle: React.CSSProperties = {
    display: "flex",
    alignItems: "center",
  };

  const buttonStyle: React.CSSProperties = {
    padding: "10px",
    display: "flex",
    alignItems: "center",
    justifyContent: "center",
    background: "white",
    border: `1px solid ${COLORS.secondary.s04}`,
    borderRadius: "8px",
    cursor: "pointer",
    fontSize: "18px",
    color: COLORS.secondary.s08,
    transition: "all 0.2s",
  };

  const yearStyle: React.CSSProperties = {
    fontSize: "36px",
    fontWeight: 700,
    color: COLORS.secondary.s10,
    width: "120px",
    textAlign: "center",
  };

  return (
    <div style={containerStyle} className="history-page-year-container">
      <button
        style={buttonStyle}
        className="history-page-year-button"
        onClick={() => onYearChange(currentYear - 1)}
        onMouseEnter={(e) => {
          e.currentTarget.style.background = COLORS.secondary.s02;
          e.currentTarget.style.borderColor = COLORS.secondary.s05;
        }}
        onMouseLeave={(e) => {
          e.currentTarget.style.background = "white";
          e.currentTarget.style.borderColor = COLORS.secondary.s04;
        }}
      >
        ←
      </button>
      <div style={yearStyle} className="history-page-year-number">{currentYear}</div>
      <button
        style={buttonStyle}
        className="history-page-year-button"
        onClick={() => onYearChange(currentYear + 1)}
        onMouseEnter={(e) => {
          e.currentTarget.style.background = COLORS.secondary.s02;
          e.currentTarget.style.borderColor = COLORS.secondary.s05;
        }}
        onMouseLeave={(e) => {
          e.currentTarget.style.background = "white";
          e.currentTarget.style.borderColor = COLORS.secondary.s04;
        }}
      >
        →
      </button>
    </div>
  );
}

export default YearNavigation;
