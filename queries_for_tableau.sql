SELECT *
FROM covid_deaths
ORDER BY 3, 4

SELECT *
FROM covid_vaccination
ORDER BY 3, 4

-- selecting the data we will use it

SELECT location, date, new_cases, total_deaths, population
FROM covid_deaths
ORDER BY 1, 2

-- death count by country

SELECT location, MAX(total_deaths) AS total_death_count
FROM covid_deaths
WHERE total_deaths IS NOT NULL AND continent IS NOT NULL
GROUP BY location
ORDER BY total_death_count DESC

-- death count by continent (and world)

SELECT location, MAX(total_deaths) AS total_death_count
FROM covid_deaths
WHERE continent IS NULL
GROUP BY location
ORDER BY total_death_count DESC

SELECT location, MAX(total_deaths) AS total_death_count
FROM covid_deaths
WHERE continent IS NULL 
AND location NOT IN ('World', 'European Union', 'International')
GROUP BY location
ORDER BY total_death_count DESC

-- continent with the highest number of death by population

SELECT continent, MAX(total_deaths) AS total_death_count
FROM covid_deaths
WHERE continent IS NOT NULL
GROUP BY continent
ORDER BY total_death_count DESC

-- global numbers

SELECT date, SUM(new_cases) AS total_cases
, SUM(new_deaths) AS total_deaths
, SUM(new_deaths)/SUM(new_cases)*100 AS death_percentage
FROM covid_deaths
WHERE continent IS NOT NULL
GROUP BY date
ORDER BY 1,2

SELECT SUM(new_cases) AS total_cases
, SUM(new_deaths) AS total_deaths
, SUM(new_deaths)/SUM(new_cases)*100 AS death_percentage
FROM covid_deaths
WHERE continent IS NOT NULL
ORDER BY 1,2

-- population vs. vaccination

SELECT dea.continent
, dea.location
, dea.date
, dea.population
, vac.new_vaccinations
FROM covid_deaths AS dea
JOIN covid_vaccination AS vac
	ON dea.location = vac.location
	AND dea.date = vac.date
WHERE dea.continent IS NOT NULL
ORDER BY 2,3

SELECT dea.continent
, dea.location
, dea.date
, dea.population
, vac.new_vaccinations
, SUM(COALESCE(vac.new_vaccinations, 0)) OVER (PARTITION BY dea.location ORDER BY dea.location, dea.date) AS rolling_count
-- calculates the rolling count of vaccinations for each country
FROM covid_deaths AS dea
JOIN covid_vaccination AS vac
	ON dea.location = vac.location
	AND dea.date = vac.date
WHERE dea.continent IS NOT NULL
ORDER BY 2,3

SELECT dea.continent
, dea.location
, dea.date
, dea.population
, vac.new_vaccinations
, SUM(vac.new_vaccinations) OVER (PARTITION BY dea.location ORDER BY dea.location, dea.date) AS rolling_count
-- calculates the rolling count of vaccinations for each country
FROM covid_deaths AS dea
JOIN covid_vaccination AS vac
	ON dea.location = vac.location
	AND dea.date = vac.date
WHERE dea.continent IS NOT NULL
ORDER BY 2,3

-- CTE

WITH popvsvac (continent, location, date, population, new_vaccinations, rolling_count)
AS(
SELECT dea.continent
, dea.location
, dea.date
, dea.population
, vac.new_vaccinations
, SUM(vac.new_vaccinations) OVER (PARTITION BY dea.location ORDER BY dea.location, dea.date) AS rolling_count
-- calculates the rolling count of vaccinations for each country
FROM covid_deaths AS dea
JOIN covid_vaccination AS vac
	ON dea.location = vac.location
	AND dea.date = vac.date
WHERE dea.continent IS NOT NULL
ORDER BY 2,3
)

SELECT *, (rolling_count/population)*100
FROM popvsvac

-- temp table

DROP TABLE PercentPopulationVaccinated;
CREATE TEMP TABLE PercentPopulationVaccinated
(
Continent VARCHAR(255),
Location VARCHAR(255),
Date TIMESTAMP,
Population NUMERIC,
New_vaccinations NUMERIC,
rolling_count NUMERIC
);

INSERT INTO PercentPopulationVaccinated
SELECT dea.continent
, dea.location
, dea.date
, dea.population
, vac.new_vaccinations
, SUM(vac.new_vaccinations) OVER (PARTITION BY dea.location ORDER BY dea.location, dea.date) AS rolling_count
-- calculates the rolling count of vaccinations for each country
FROM covid_deaths AS dea
JOIN covid_vaccination AS vac
	ON dea.location = vac.location
	AND dea.date = vac.date
WHERE dea.continent IS NOT NULL
ORDER BY 2,3;

SELECT *, (rolling_count/population::numeric) * 100 AS percentage_vaccinated
FROM PercentPopulationVaccinated;

-- criando uma View

CREATE VIEW PercentPopulationVaccinated AS 
SELECT dea.continent
, dea.location
, dea.date
, dea.population
, vac.new_vaccinations
, SUM(vac.new_vaccinations) OVER (PARTITION BY dea.location ORDER BY dea.location, dea.date) AS rolling_count
-- calculates the rolling count of vaccinations for each country
FROM covid_deaths AS dea
JOIN covid_vaccination AS vac
	ON dea.location = vac.location
	AND dea.date = vac.date
WHERE dea.continent IS NOT NULL
ORDER BY 2,3;

-----------------------------------------------------------------------------

-- total cases

WITH CalculatedTotalCases AS (
    SELECT
        location,
        date,
        population,
        SUM(COALESCE(new_cases, 0)) OVER (PARTITION BY location ORDER BY date) AS cumulative_cases
    FROM
        covid_deaths
    WHERE
        continent IS NOT NULL
)
SELECT
    location,
    population,
    MAX(cumulative_cases) AS highest_infection_count,
    ROUND((MAX(cumulative_cases) * 100.0 / population)::numeric, 8) AS percent_population_infected
FROM
    CalculatedTotalCases
WHERE
    population IS NOT NULL AND population > 0
GROUP BY
    location, population
ORDER BY
    percent_population_infected DESC;

-----------------------------------------------------------------------------

WITH CalculatedTotalCases AS (
    SELECT
        location,
        date,
        population,
        SUM(COALESCE(new_cases, 0)::bigint) OVER (PARTITION BY location ORDER BY date) AS cumulative_cases
    FROM
        covid_deaths
    WHERE
        continent IS NOT NULL
)

SELECT
    location,
    population,
    date,
    cumulative_cases AS highest_infection_count,
    ROUND((cumulative_cases * 100.0 / population)::numeric, 8) AS percent_population_infected
FROM
    CalculatedTotalCases
WHERE 
    population IS NOT NULL AND population > 0
ORDER BY
    percent_population_infected DESC;













