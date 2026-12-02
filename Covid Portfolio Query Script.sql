/* =====================================================================
   COVID-19 Data Exploration (Jan 2020 – Aug 2023)
   Author:   Eniayo Ibirogba
   Database: SQL Server  (database: PortfolioProject)
   Tables:   dbo.CovidDeaths, dbo.CovidVaccinations
             (Our World in Data COVID-19 dataset, imported from CSV)

   Questions explored
     1. How deadly was COVID-19 once contracted (case fatality rate)?
     2. What share of each country's population was infected / died?
     3. Which countries and continents were hit hardest, per capita?
     4. How quickly did vaccination roll out, globally and in Africa?

   How to run
     Run the whole script top to bottom. "GO" separates batches, because
     SQL Server requires each CREATE VIEW to be the first statement in
     its batch. CREATE OR ALTER makes the script safe to re-run
     (SQL Server 2016 SP1 or later).

   Data notes
     - In the imported data, "continent" is an EMPTY STRING (not NULL) on
       aggregate rows such as 'World', 'Africa' and 'High income'.
       Country-level queries therefore exclude both NULL and ''.
     - Numeric columns were imported as text, so they are converted with
       TRY_CAST; values that cannot be converted become NULL instead of
       stopping the query.
   ===================================================================== */

USE PortfolioProject;
GO


/* ---------------------------------------------------------------------
   STEP 1 - Clean, country-level base view
   One place to filter out aggregate rows and fix data types, so every
   later query uses the same definitions.
   --------------------------------------------------------------------- */
CREATE OR ALTER VIEW dbo.vw_CountryDaily AS
SELECT
    D.continent,
    D.location,
    CAST(D.date AS date)                         AS report_date,
    TRY_CAST(D.population       AS float)        AS population,
    TRY_CAST(D.total_cases      AS float)        AS total_cases,
    TRY_CAST(D.new_cases        AS float)        AS new_cases,
    TRY_CAST(D.total_deaths     AS float)        AS total_deaths,
    TRY_CAST(V.new_vaccinations AS float)        AS new_vaccinations
FROM dbo.CovidDeaths AS D
LEFT JOIN dbo.CovidVaccinations AS V
       ON  V.location = D.location
       AND V.date     = D.date
WHERE D.continent IS NOT NULL
  AND D.continent <> '';      -- removes 'World', continent and income-group rows
GO


/* ---------------------------------------------------------------------
   STEP 2 - Daily trend view (Q1 and Q4)
   Case fatality rate and rolling vaccinations per country per day.
   --------------------------------------------------------------------- */
CREATE OR ALTER VIEW dbo.vw_CountryDailyTrends AS
SELECT
    continent,
    location,
    report_date,
    population,
    total_cases,
    total_deaths,
    -- Case fatality rate: deaths as a % of confirmed cases
    total_deaths * 100.0 / NULLIF(total_cases, 0)            AS case_fatality_pct,
    -- Cumulative share of the population with a confirmed case
    total_cases  * 100.0 / NULLIF(population, 0)             AS cases_pct_of_population,
    -- Running total of vaccine doses given in each country
    SUM(new_vaccinations) OVER (
        PARTITION BY location
        ORDER BY report_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    )                                                        AS doses_given_rolling,
    SUM(new_vaccinations) OVER (
        PARTITION BY location
        ORDER BY report_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) * 100.0 / NULLIF(population, 0)                        AS doses_per_100_people
FROM dbo.vw_CountryDaily;
GO


/* ---------------------------------------------------------------------
   STEP 3 - Country summary view (Q2 and Q3)
   One row per country: final totals and per-capita rates.
   total_cases and total_deaths are cumulative, so MAX = latest total.
   --------------------------------------------------------------------- */
CREATE OR ALTER VIEW dbo.vw_CountrySummary AS
SELECT
    continent,
    location,
    MAX(population)                                          AS population,
    MAX(total_cases)                                         AS total_cases,
    MAX(total_deaths)                                        AS total_deaths,
    MAX(total_deaths) * 100.0 / NULLIF(MAX(total_cases), 0)  AS case_fatality_pct,
    MAX(total_cases)  * 100.0 / NULLIF(MAX(population), 0)   AS cases_pct_of_population,
    MAX(total_deaths) * 100000.0 / NULLIF(MAX(population), 0) AS deaths_per_100k
FROM dbo.vw_CountryDaily
GROUP BY continent, location;
GO


/* =====================================================================
   ANALYSIS QUERIES
   Each question is answered once. To focus on a region, change the
   filter in the WHERE clause instead of copying the query.
   ===================================================================== */

-- Q1. Global headline figures (sum of countries, not the 'World' row)
SELECT
    SUM(total_cases)                                      AS global_cases,
    SUM(total_deaths)                                     AS global_deaths,
    SUM(total_deaths) * 100.0 / NULLIF(SUM(total_cases), 0) AS global_case_fatality_pct
FROM dbo.vw_CountrySummary;
GO

-- Q1b. Case fatality rate over time for one country
--      (change 'Nigeria' to any country)
SELECT location, report_date, total_cases, total_deaths, case_fatality_pct
FROM dbo.vw_CountryDailyTrends
WHERE location = 'Nigeria'
ORDER BY report_date;
GO

-- Q2. Share of population infected, highest first
--      (remove the WHERE line for all countries)
SELECT location, population, total_cases, cases_pct_of_population
FROM dbo.vw_CountrySummary
WHERE continent = 'Africa'
ORDER BY cases_pct_of_population DESC;
GO

-- Q3a. Deaths per 100,000 people: fairer than raw totals when comparing
--      countries of very different sizes
SELECT TOP (20) continent, location, population, total_deaths, deaths_per_100k
FROM dbo.vw_CountrySummary
ORDER BY deaths_per_100k DESC;
GO

-- Q3b. Continents ranked by total deaths (sum of their countries)
SELECT
    continent,
    SUM(total_deaths)                                        AS total_deaths,
    SUM(total_deaths) * 100000.0 / NULLIF(SUM(population), 0) AS deaths_per_100k
FROM dbo.vw_CountrySummary
GROUP BY continent
ORDER BY total_deaths DESC;
GO

-- Q3c. Example comparison: raw totals vs per-capita (US vs UK)
SELECT location, population, total_cases, cases_pct_of_population, deaths_per_100k
FROM dbo.vw_CountrySummary
WHERE location IN ('United States', 'United Kingdom');
GO

-- Q4. Vaccination roll-out in Africa: latest doses per 100 people
--     Note: counts doses, not people, so values above 100 are possible.
WITH Latest AS (
    SELECT
        location,
        doses_per_100_people,
        ROW_NUMBER() OVER (PARTITION BY location ORDER BY report_date DESC) AS rn
    FROM dbo.vw_CountryDailyTrends
    WHERE continent = 'Africa'
      AND doses_given_rolling IS NOT NULL
)
SELECT location, doses_per_100_people
FROM Latest
WHERE rn = 1
ORDER BY doses_per_100_people DESC;
GO
