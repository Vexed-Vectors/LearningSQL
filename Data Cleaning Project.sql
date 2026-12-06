-- Data Cleaning 

SELECT * 
FROM layoffs;

-- 1. Remove duplicates if any ( de-dup )
-- 2. Standardize the data
-- 3. Null Values or blank values
-- 4. Remove any column or rows that aren't necessary 

CREATE TABLE layoffs_staging
LIKE layoffs;

INSERT layoffs_staging
SELECT * FROM layoffs;
-- We don't work on the raw data 

SELECT * FROM layoffs_staging;

with duplicate_cte as (
	SELECT * , 
	ROW_NUMBER() OVER(PARTITION BY company , location, industry , total_laid_off , percentage_laid_off , `date`, stage , country , funds_raised  ) as row_num
	FROM layoffs_staging
)
DELETE  
FROM duplicate_cte
WHERE row_num > 1;
-- Can't delete from a CTE in MySQL, create a new staging table and delete from that


CREATE TABLE `layoffs_staging_2` (
  `company` text,
  `location` text,
  `total_laid_off` text,
  `date` text,
  `percentage_laid_off` text,
  `industry` text,
  `source` text,
  `stage` text,
  `funds_raised` text,
  `country` text,
  `date_added` text,
  `row_num` integer
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO layoffs_staging_2
SELECT * , 
	ROW_NUMBER() OVER(PARTITION BY company , location, industry , total_laid_off , percentage_laid_off , `date`, stage , country , funds_raised  ) as row_num
	FROM layoffs_staging
;
DELETE
FROM layoffs_staging_2
WHERE ROW_NUM > 1
;

-- Standardizing Data

UPDATE layoffs_staging_2
SET company = TRIM(company) ,
 `date` = str_to_date(`date`, '%m/%d/%Y')
;
-- Change the date dataype to DATE
ALTER TABLE layoffs_staging_2
MODIFY COLUMN `date` DATE;
-- Only modify the staging tables !
ALTER TABLE layoffs_staging_2
DROP COLUMN row_num;

SELECT * from layoffs_staging_2;

