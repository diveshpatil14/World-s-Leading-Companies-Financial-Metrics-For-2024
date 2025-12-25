WTC Financial Analysis (SQL Project)
Overview

This project performs financial analysis of global companies using SQL.
It explores company performance across market capitalization, revenue, earnings, dividend yield, and P/E ratios using advanced SQL techniques including joins, subqueries, CTEs, window functions, ranking, and recursive queries.

The goal is to demonstrate strong SQL analytics capability on real-world financial metrics.

Database Setup
CREATE DATABASE WTC_FINANCIAL_ANALYSIS;
USE WTC_FINANCIAL_ANALYSIS;

Tables Used

Based on the queries, the project uses the following tables:

MARKET_CAP – Company rankings by market capitalization

REVENUE – Company revenue (TTM)

EARNINGS – Company earnings (TTM)

DIVIDEND_YIELD – Dividend yield metrics

PE_RATIO – Price-to-Earnings ratio data

Common Columns

RANK_NO

NAMES

SYMBOL

COUNTRY

MARKETCAP

REVENUE_TTM

EARNINGS_TTM

DIVIDEND_YIELD_TTM

PE_RATIO_TTM

Key Analysis Performed

Company Rankings

Top 10 companies by Market Capitalization

Top companies by Revenue, Earnings, and Dividend Yield

6th–10th largest companies by revenue (using OFFSET)

Financial Threshold Analysis

Companies with:

Revenue > $100B

Market Cap > $500B

Dividend Yield > 4%

P/E Ratio > 5

Identification of NULL and non-NULL financial values

Multi-Table Joins

Market Cap + P/E Ratio

Earnings + Revenue

Earnings + Market Cap + P/E Ratio

Identifying companies ranked high across multiple metrics

Aggregations & Comparisons

Total and average revenue

Earnings grouped by company, country, and symbol

Market cap above average comparison

Revenue vs global average revenue difference

Advanced SQL Features Used

Window Functions

Ranking companies by:

Market Cap

Earnings

Dividend Yield

Difference in market cap between consecutive companies

Cumulative Market Cap

Cumulative Dividend Yield

Common Table Expressions (CTEs)

Cumulative Market Capitalization

Cumulative Dividend Yield

Recursive running total of earnings

Recursive CTE

Calculates a running total of earnings ordered by company rank — demonstrates advanced SQL control flow.

Business Insights Enabled

This analysis helps answer:

Which companies dominate financially?

Which companies balance high market cap with reasonable P/E ratios?

Which companies outperform industry averages?

How earnings and revenue align across rankings?

Financial concentration across top firms

Skills Demonstrated

SQL (Advanced)

Financial Data Analysis

Joins & Subqueries

Window Functions

CTEs & Recursive Queries

Data Aggregation & Ranking

Analytical Thinking

How to Run

Create the database:

CREATE DATABASE WTC_FINANCIAL_ANALYSIS;


Load tables (MARKET_CAP, REVENUE, EARNINGS, DIVIDEND_YIELD, PE_RATIO)

Execute queries in order or independently for analysis