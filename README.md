# NSE Stock Market SQL Analysis (5-Year History)

## Overview
Analysed 5 years of daily price and volume data across 
multiple NSE-listed stocks using SQL — covering volatility 
ranking, volume-based ranking, and monthly trend analysis.

## Key Findings
- BLUECHIP showed the highest single-day price volatility 
  at 40% movement between high and low.
- IDEA recorded the highest single-day trading volume 
  on 4th June 2024 across all NSE-listed stocks analysed.
- ICICI Bank's average monthly trading volume ranged from 
  ~5.4M to ~14.9M shares, with closing price trending upward 
  from ₹590 (Apr 2021) to ₹867 (Oct 2022).

## SQL Concepts Used
- CTEs (WITH clause)
- Window Functions (RANK)
- Date-based aggregation (YEAR, MONTH grouping)
- Derived calculated columns (volatility %)

## Dataset
Source: Kaggle — Indian Stock Market 5-Year History
Columns: ticker, exchange, date, open, high, low, close, volume

## Tools
SQL (executed via CSVFiddle)
