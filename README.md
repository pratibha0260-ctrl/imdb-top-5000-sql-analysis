 # IMDb Top 5,000 Movies — End-to-End SQL Data Cleaning & Analysis

## Project Overview
An end-to-end SQL portfolio project using **MySQL** to ingest, clean, and analyze a dataset of the Top 5,000 IMDb movies. This project demonstrates troubleshooting real-world CSV ingestion errors, schema realignment, data type standardization, and exploratory data analysis using CTEs and Window Functions.

## Tools & SQL Skills Demonstrated
* **Database:** MySQL 8.0 / MySQL Workbench
* **Data Ingestion & Cleaning:** `LOAD DATA LOCAL INFILE` (`latin1` character encoding), `CREATE TABLE AS`, `CAST()`, `NULLIF()`, `TRIM()`, `CONCAT()`
* **Exploratory Analysis:** `GROUP BY`, `HAVING`, `CASE WHEN`, `FLOOR()`, Common Table Expressions (`WITH`), and Window Functions (`DENSE_RANK() OVER (PARTITION BY ...)`)

## Data Engineering & Cleaning Challenges Solved
1. **Resolving GUI Import Truncation:** The visual import wizard dropped 98% of records due to special characters and embedded HTML links. Switched to `LOAD DATA LOCAL INFILE` with `latin1` encoding to cleanly ingest all **5,000 records**.
2. **Schema Realignment & Type Conversion:** Identified a column shift in the raw CSV and built a standardized `imdb_cleaned` table—aligning headers, converting text fields into `INT` and `DECIMAL(3,1)` types, and generating clean IMDb URLs via `CONCAT()`.
3. **Data Integrity Verification:** Audited the cleaned table to confirm **5,000 unique `movie_id` records** with **0 duplicates** and **0 missing values** across release years, runtimes, and directors.

## Key Analytical Insights
* **Epic Films Outperform Standard Runtimes:** While Standard-length films (90–140 mins) represent 80.5% of the dataset (4,026 titles), **Epic films (> 140 mins)** achieve a substantially higher average rating (**7.61 vs. 7.13**) and attract nearly **80% more audience votes** on average (288,213 vs. 160,428).
* **Decade Distribution & Survivorship Bias:** The **2010s** account for the highest volume of Top 5,000 entries (**1,435 movies**), while the **2000s** lead in average audience votes (**206,136**). Earlier decades like the **1940s (7.80)** show higher average ratings than the **2020s (7.07)** due to survivorship bias.
* **Top Directors (Min. 5 Films):** **Charles Chaplin** leads in average rating (**8.30** across 6 films), followed by **Sergio Leone (8.20)**. **Christopher Nolan** stands out for combining elite ratings (**8.18**) with the highest film count (**13**) and audience reach (**19.5M+ votes**).

## Repository Contents
* `IMDB_Top_5000_portfolio.sql` — Complete SQL script covering raw ingestion, table cleaning, data quality checks, and 5 analytical queries.
*
