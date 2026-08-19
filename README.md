![E-Commerce Executive Dashboard](dashboard_preview.png)


\# Brazilian E-Commerce (Olist) SQL Data Analysis



An end-to-end exploratory and analytical SQL project evaluating e-commerce performance, seller revenue distribution, and logistics delivery bottlenecks using \*\*SQLite\*\* and \*\*DB Browser for SQLite\*\*.



\## Dataset Overview

\* \*\*Source:\*\* \[Kaggle - Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

\* \*\*Data Model:\*\* Relational schema containing 100k+ customer orders spanning 2016 to 2018.



\## Key Business Questions \& SQL Insights



\### 1. Month-over-Month (MoM) Revenue Growth

\* \*\*Technique:\*\* Common Table Expressions (CTEs), `LAG()` Window Function, `strftime()`.

\* \*\*Key Finding:\*\* Identified strong seasonal spikes during November (Black Friday) with peak growth in late 2017.



\### 2. Seller Revenue Concentration (80/20 Pareto Principle)

\* \*\*Technique:\*\* Cumulative sum window functions `SUM() OVER(ORDER BY ...)`.

\* \*\*Key Finding:\*\* \~15–20% of top sellers account for 80% of overall platform revenue, highlighting key supplier dependencies.



\### 3. Regional Delivery Delay Analysis

\* \*\*Technique:\*\* Date arithmetic (`JULIANDAY`), conditional aggregation (`CASE WHEN`).

\* \*\*Key Finding:\*\* Northeastern states like \*\*AL (Alagoas)\*\* face significantly higher late-delivery rates and extended delays compared to Southeastern states like \*\*SP (São Paulo)\*\* due to logistics infrastructure gaps.



\## Repository Structure

\* `queries/`: Clean, commented SQL scripts categorized by analytical phase.

\* `outputs/`: Exported CSV query result tables.



\## How to Run

1\. Download the `olist.sqlite` database from Kaggle.

2\. Open the file in \*\*DB Browser for SQLite\*\*.

3\. Run the scripts inside `queries/` against the connected database.

Learning Disclosure: Completed as part of my self-taught Data Analytics roadmap. Queries and formulas were developed with assistance from AI for debugging and concept explanation as I build my independent SQL and Excel problem-solving skills.
