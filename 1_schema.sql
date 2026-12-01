CREATE SCHEMA `world-layofs`;

USE `world-layofs`;

CREATE TABLE layoffs (
    company VARCHAR(255),
    location VARCHAR(255),
    industry VARCHAR(255),
    total_laid_off INT,
    percentage_laid_off DECIMAL(5,4),
    date VARCHAR(50),
    stage VARCHAR(100),
    country VARCHAR(255),
    funds_raised_millions DECIMAL(15,2)
);
