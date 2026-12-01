-- Data Cleaning

SELECT *
FROM layoffs;

-- 1. Remove Duplicates
-- 2. Standardize the Data
-- 3. Null Values or Blank Values
-- 4. Remove Any Columns or Rows

-- create another table same as original one to perform operations
CREATE TABLE layoffs_staging
LIKE layoffs;

-- inserting data from the original table
INSERT layoffs_staging 
SELECT *
FROM layoffs;

-- check if the data is inserted or not
SELECT *
FROM layoffs_staging;

-- Assign a row number to each record within groups of identical values.
-- This helps us identify potential duplicate records in the dataset.
SELECT *,
ROW_NUMBER() OVER(
PARTITION BY company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions) AS row_num
FROM layoffs_staging;

-- Use a CTE to assign row numbers to records with identical values.
-- Filter the results to return only records with row_num greater than 1,
-- which helps us identify potential duplicates while keeping the first occurrence.
WITH duplicarte_cte AS (
SELECT *,
ROW_NUMBER() OVER(
PARTITION BY company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions) AS row_num
FROM layoffs_staging
)
SELECT *
FROM duplicarte_cte 
WHERE row_num > 1;

-- Create a new staging table with the same structure as the original staging table.
CREATE TABLE layoffs_staging2
LIKE layoffs_staging;

-- Add a row_num column to store row numbers for identifying duplicate records.
ALTER TABLE layoffs_staging2 ADD COLUMN row_num INT;

-- Insert records from the original staging table while assigning row numbers
-- to groups of identical records, helping us identify duplicate rows.
INSERT layoffs_staging2 
SELECT *,
ROW_NUMBER() OVER(
PARTITION BY company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions) AS row_num
FROM layoffs_staging;

-- Delete duplicate records by removing rows with row_num greater than 1,
-- keeping the first occurrence of each group.
DELETE
FROM layoffs_staging2 
WHERE row_num > 1;

