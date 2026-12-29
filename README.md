# Determinants of the Indonesia Composite Index (IHSG), 2020–2026: An ARDL-ECM Approach

> **Coursework Disclaimer:** This repository archives a group final project for *Pengantar Ekonometrika* (Introduction to Econometrics), Department of Statistics, Institut Teknologi Sepuluh Nopember (ITS). It is a student academic portfolio project and not an official publication or repository of ITS.

## Overview

This project analyzes the short-run dynamics and long-run equilibrium relationships between macroeconomic indicators, global market variables, and Indonesia's Composite Stock Price Index (**IHSG**) from **January 2020 to February 2026** (74 monthly observations) using the **Autoregressive Distributed Lag – Error Correction Model (ARDL-ECM)** framework in R.

- **Course:** Pengantar Ekonometrika (Group 2)
- **Lecturers:** Prof. Dr. Ir. Setiawan, M.Si. & Veniola Forestryani, S.Si., M.Stat.
- **Period:** January 2020 – February 2026 (`n = 74` monthly observations)

## Variables (Log-Transformed)

| Variable | Description | Source | Order of Integration (PP Test) |
| --- | --- | --- | --- |
| `ln_IHSG` | Indonesia Composite Stock Price Index (index) | BPS | I(1) |
| `ln_Suku_Bunga` | Bank Indonesia benchmark interest rate (%) | BPS | I(1) |
| `ln_Kurs` | USD/IDR exchange rate (Rp/USD) | Kemendag | I(0) |
| `ln_M2` | Broad money supply M2 (billion Rp) | BPS | I(1) |
| `ln_Inflasi` | Monthly national inflation (%) | BPS | I(1) |
| `ln_DJIA` | Dow Jones Industrial Average (index) | Investing.com | I(1) |
| `ln_Emas` | Gold price (Rp/gram) | EXCHANGE-RATES.org | I(1) |

## Selected Model & Key Results

- **Best Model (BIC = -279.4300):** `ARDL(1,1,0,0,0,1,0)`
- **Goodness of Fit:** Multiple R² = `96.63%`, Adjusted R² = `96.15%`, `F = 200.9` (`p < 2.2e-16`)
- **Bounds F-Test (Cointegration, Case 3):** `F = 15.44`, `p = 1e-06` (long-run cointegration confirmed)

### Diagnostic Checks
- **Autocorrelation (Breusch–Godfrey):** `LM = 5.8376`, `p = 0.0540` (no autocorrelation at 5%)
- **Heteroskedasticity (Breusch–Pagan):** `BP = 13.477`, `p = 0.1422` (homoskedastic)
- **Normality (Jarque–Bera):** `X² = 2.0669`, `p = 0.3558` (normally distributed residuals)

### Long-Run Multipliers

| Variable | Coefficient | p-value | Significance (5%) |
| --- | ---: | ---: | --- |
| `ln_Kurs` | -1.0065 | 0.0035 | Significant |
| `ln_Inflasi` | +0.1272 | 0.0000 | Significant |
| `ln_DJIA` | +0.9408 | 0.0003 | Significant |
| `ln_Suku_Bunga` | -0.0583 | 0.2779 | Not significant |
| `ln_M2` | +0.2098 | 0.5502 | Not significant |
| `ln_Emas` | -0.0751 | 0.1879 | Not significant |

### Short-Run ECM (Case 3)
- **Error Correction Term (`ECT`):** `-0.5599` (`p < 2e-16`) — approximately `55.99%` of disequilibrium adjusts back toward the long-run equilibrium each month.
- **`d(ln_Suku_Bunga)`:** `-0.2207` (`p = 0.0189`, significant)
- **`d(ln_DJIA)`:** `+0.1804` (`p = 0.1645`, not significant)
- **ECM Adjusted R²:** `62.09%`

## Repository Structure

```
├── report/     # Final project report (PDF)
├── slides/     # Presentation deck (PDF)
└── scripts/    # R analysis script
```

## Data Availability

Raw datasets are intentionally excluded from this repository to respect third-party redistribution terms. To reproduce the analysis, monthly series (`January 2020 – February 2026`, `n = 74`) can be retrieved directly from their original sources: **BPS**, **Kemendag**, **Investing.com**, and **EXCHANGE-RATES.org** (see the *Variables* table above).

## Team — Kelompok 2

| Member | Responsibilities |
| --- | --- |
| **Evriza Ramadhan Maulana** | R data analysis, results & discussion, slide layout |
| **Danty Nuniez Zathalini** | R data analysis, introduction, conclusion & policy implementation |
| **Khairani Nur Ichlasia C. A.** | Research methodology (research design, model definition, data analysis methods) |
| **Safira Aulia Rohma** | Research methodology (data, hypotheses), results & discussion (descriptive statistics, cointegration, long-run & short-run dynamics) |
| **Nazhira Alifa Prasetya** | Results & discussion (classical assumption tests, IHSG prediction) |
| **Sandrina Putri Ashiilah** | Topic ideation, R data analysis, results & discussion (descriptive statistics) |
| **Stanislaus Wisnu Putra Y.** | Introduction & literature review |
| **Milla Adeliya** | Topic ideation, executive summary, results & discussion (IHSG prediction) |
