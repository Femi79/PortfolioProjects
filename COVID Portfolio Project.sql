SELECT *
from coviddeaths
order by 3,4

-- Selecting data to be used
SELECT 
	location, 
    date, 
    total_cases, 
    new_cases, 
    population, 
    total_deaths
from coviddeaths
order by 1,2

-- Total cases vs Total Deaths 
-- likelihood of dying after contacting covid in South Africa
SELECT 
	location, 
    date, 
    total_cases, 
    new_cases, 
    population, 
    total_deaths,
    round( (total_deaths/total_cases)*100,4) as DeathPercentage
from coviddeaths
where location like '%South Africa%'
order by 2

-- Total cases vs Population
SELECT 
	location, 
    date, 
    total_cases, 
    population,round( (total_cases/population)*100,4) as Cases_per_population
from coviddeaths
where location like '%South Africa%'
order by 2 desc

-- Countries with the highest cases per population
select 
	location, 
    max(total_cases) as Highest_Cases, 
    population, max(round( (total_cases/population)*100,3)) as Percent_population_infected
from coviddeaths
group by location, population
order by Percent_population_infected desc

-- Countries with the highest death count per population
select 
	location, 
    population, 
    max(cast(total_deaths as SIGNED)) as Death_Count, 
    round(max(total_deaths)/population *100,4) as Percentage_death_count_per_population
from coviddeaths
group by location, population
order by Percentage_death_count_per_population desc

-- Countries with the highest death count
select 
	location, 
    max(cast(total_deaths as SIGNED)) as Death_Count
from coviddeaths
group by location
order by Death_Count desc

-- BREAKING THINGS DOWN BY CONTINENTS

-- Continents with the highest death count
select 
	continent, 
    max(cast(total_deaths as SIGNED)) as Death_Count
from coviddeaths
group by continent
order by Death_Count desc

-- Total cases vs Total Deaths 
-- likelihood of dying after contacting covid in different continents
select
    continent,
    max(cast(total_deaths as signed)) as Death_count,
    max(cast(total_cases as signed)) as Cases,
    round(max(cast(total_deaths as signed))/max(cast(total_cases as signed)) * 100, 1) as deathpercentage
from coviddeaths
where continent is not null
group by continent
order by Deathpercentage desc

-- Total cases vs Population
SELECT 
	continent, 
    sum(total_cases) as Total_cases, 
    sum(population) as Population,
    round( sum((total_cases/population)*100),0) as Cases_per_population
from coviddeaths
group by continent
order by 4 desc

-- Continents with the highest cases per population
select 
	continent, 
    max(total_cases) as Highest_Cases, 
    sum(population) as Population, 
    max(round( (total_cases/population)*100,3)) as Percent_population_infected
from coviddeaths
group by continent
order by Percent_population_infected desc

-- GLOBAL VIEWPOINT
-- Death Percentage all over the world
Select 
	sum(cast(new_cases as signed)) as Total_cases, 
    sum(cast(new_deaths as signed)) as Total_deaths, 
    round(sum(total_deaths)/sum(total_cases) *100,2) as DeathPercentage
from coviddeaths


