-- Identify records where the industry column contains NULL values or empty strings.
SELECT *
FROM layoffs_staging2
WHERE industry IS NULL 
OR industry = '';

-- Check records belonging to Airbnb to investigate missing industry values.
SELECT *
FROM layoffs_staging2
WHERE company = 'Airbnb';

-- Find records with missing industry values by matching them with other records
-- belonging to the same company and location where the industry is available.
SELECT t1.industry, t2.industry 
FROM layoffs_staging2 t1
JOIN layoffs_staging2 t2
	ON t1.company = t2.company 
	AND t1.location = t2.location 
WHERE (t1.industry IS NULL OR t1.industry = '')
AND t2.industry IS NOT NULL;

-- Replace empty strings in the industry column with NULL values
-- to handle missing data consistently.
UPDATE layoffs_staging2
SET industry = NULL
WHERE industry = '';

-- Fill missing industry values by matching records from the same company
-- with available industry information.
UPDATE layoffs_staging2 t1
JOIN layoffs_staging2 t2
	ON t1.company = t2.company
SET t1.industry = t2.industry
WHERE t1.industry IS NULL
AND t2.industry IS NOT NULL;

-- Check records belonging to Bally for further investigation.
SELECT *
FROM layoffs_staging2
WHERE company LIKE 'Bally%';

-- Identify records where both total_laid_off and percentage_laid_off are missing.
SELECT *
FROM layoffs_staging2
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;

-- Remove records where both total_laid_off and percentage_laid_off are missing,
-- as they do not provide useful information about layoffs.
DELETE 
FROM layoffs_staging2
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;

-- Remove the row_num column used earlier for duplicate identification,
-- as it is no longer needed after the cleaning process.
ALTER TABLE layoffs_staging2
DROP COLUMN row_num;