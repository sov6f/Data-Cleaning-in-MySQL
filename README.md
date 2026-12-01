# Layoffs Data Cleaning (MySQL)

## About the Project

This project focuses on cleaning a layoffs dataset using MySQL. The goal is to prepare the raw data by removing duplicates, standardizing values, and handling missing data to make it more consistent and reliable for further analysis.

## Tools Used

- MySQL
- SQL

## Data Cleaning Steps

1. **Creating a Staging Table** – Created staging tables to work on a copy of the original data without modifying the raw data.
2. **Removing Duplicates** – Identified and removed duplicate records using `ROW_NUMBER()` and Common Table Expressions (CTEs).
3. **Standardizing Data** – Cleaned inconsistent values, removed unnecessary spaces, standardized industry names, and corrected date formats.
4. **Handling NULL Values** – Identified missing values, filled missing industry information where possible, and removed records with insufficient layoff information.
5. **Removing Unnecessary Columns** – Removed the helper column used for identifying duplicates.

## Project Structure

```text
sql-project-1/
├── data/
│   └── layoffs.csv
├── 1_schema.sql
├── 2_import_data.sql
├── 3_removing_duplicates.sql
├── 4_standardizing_data.sql
└── 5_handling_nulls.sql
```

## How to Run

1. Clone this repository.
2. Download and install MySQL if it is not already installed.
3. Update the file path in `2_import_data.sql` to the location of your `layoffs.csv` file.
4. Run the SQL files in the following order:
   - `1_schema.sql`
   - `2_import_data.sql`
   - `3_removing_duplicates.sql`
   - `4_standardizing_data.sql`
   - `5_handling_nulls.sql`

## Purpose

This project was created to practice SQL data cleaning techniques and understand how to prepare raw data for data analysis.