# Data Analysis: India Road Safety Trends (1970–2019)

Exploratory Data Analysis of India’s road safety patterns over five decades, using official government accident statistics to study how population growth, vehicle growth, and road expansion relate to accident frequency and fatality severity.

---

## 📌 Project Overview

Road traffic accidents are one of the major public safety challenges in India.  
This project analyzes long-term road safety trends from **1970 to 2019** and explores how major factors such as:

- total accidents
- persons injured
- persons killed
- total registered vehicles
- total road length
- total population

have changed over time and influenced road safety outcomes.

The analysis focuses on both **absolute numbers** and **normalized risk rates** to understand the real safety picture.

---

## 🎯 Objectives

- Study the historical trend of road accidents in India over 50 years
- Understand how vehicle growth and infrastructure expansion affect accident patterns
- Measure the relationship between population, vehicles, road length, and fatalities
- Compare absolute counts with normalized safety rates
- Identify whether road safety has improved for the average citizen

---

## 📊 Dataset

**Source:** Official government portal (`data.gov.in`)  
**Dataset:** *Road Accidents in India 2019*  
**Time Period:** 1970–2019

### Variables Used
- `Year`
- `Total_Accidents`
- `Persons_Killed`
- `Persons_Injured`
- `Population`
- `Total_Vehicles`
- `Road_Length`

---

## 🛠️ Tools & Technologies

- **R**
- **Base R Graphics**
- **Data Cleaning**
- **Correlation Analysis**
- **Scatter Plots**
- **Boxplots**
- **Histograms**
- **Pairs Plots**
- **Rate Normalization**

---

## 🔍 Methodology

### 1. Data Cleaning
- Renamed columns for easier use
- Converted year to numeric format
- Removed missing values using `na.omit()`

### 2. Univariate Analysis
- Studied distribution of:
  - total accidents
  - registered vehicles
  - road fatalities

### 3. Bivariate Analysis
- Examined relationships between:
  - road length and accidents
  - population and fatalities

### 4. Multivariate Analysis
- Built a correlation matrix for:
  - persons killed
  - total accidents
  - population
  - total vehicles
  - road length

### 5. Rate-Based Analysis
- Calculated normalized indicators such as:
  - deaths per 1 lakh people
  - accidents per 10,000 vehicles

---

## 📈 Key Findings

- **Registered vehicles grew massively after 2000**, showing a sharp rise in traffic density.
- **Road length had the strongest correlation with fatalities** in the multivariate analysis.
- **Population and fatalities moved almost together**, indicating a very strong positive relationship.
- **Accidents per vehicle decreased over time**, suggesting improved vehicle safety and road engineering.
- **Deaths per 1 lakh people increased significantly**, meaning the road environment became more lethal for the average citizen.
- The study shows a clear **safety paradox**:
  - vehicles became safer,
  - but road fatalities per person increased.

---

## 🧠 Main Insight

This project reveals a **frequency–severity gap** in India’s road safety evolution:

- The **frequency** of accidents per vehicle has reduced.
- The **severity** of crashes, especially fatal ones, has increased.
- Modern infrastructure and faster transport may have made collisions more dangerous even while reducing minor accident frequency.

---
