-- standardizing data

-- Remove leading and trailing spaces from company names to check for inconsistencies.
SELECT company, TRIM(company)
FROM layoffs_staging2;

UPDATE layoffs_staging2
SET company = TRIM(company);

-- Retrieve unique industry values to identify inconsistencies in industry names.
SELECT DISTINCT industry
FROM layoffs_staging2 ls 
ORDER BY 1;

-- Check records where the industry name starts with 'Crypto'
-- to identify inconsistent industry naming.
SELECT *
FROM layoffs_staging2 ls 
WHERE ls.industry LIKE 'Crypto%';

-- Standardize industry names by replacing variations starting with 'Crypto'
-- with a single consistent value.
UPDATE layoffs_staging2
SET industry = 'Crypto'
WHERE industry LIKE 'Crypto%';

-- Retrieve unique location values to check for inconsistencies.
SELECT DISTINCT location
FROM layoffs_staging2 
ORDER BY 1;

-- Retrieve unique country values to check for inconsistencies.
SELECT DISTINCT country
FROM layoffs_staging2 
ORDER BY 1;

-- Remove trailing periods from country names to check for inconsistencies.
SELECT DISTINCT country, TRIM(TRAILING '.' FROM country)
FROM layoffs_staging2 
ORDER BY 1;

-- Remove trailing periods from country names, specifically for United States entries.
UPDATE layoffs_staging2
SET country = TRIM(TRAILING '.' FROM country)
WHERE country LIKE 'United States%';

-- Retrieve date values to check their current format.
SELECT `date`
FROM layoffs_staging2;

-- Convert dates from string format to MySQL date format for verification.
SELECT `date`,
STR_TO_DATE(`date`, '%m/%d/%Y')
FROM layoffs_staging2;

-- Convert the date column values into a proper date format.
UPDATE layoffs_staging2
SET `date` =STR_TO_DATE(`date`, '%m/%d/%Y');

-- Change the data type of the date column from its current type to DATE.
ALTER TABLE layoffs_staging2
MODIFY COLUMN `date` DATE;
