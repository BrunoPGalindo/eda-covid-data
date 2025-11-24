### **[EN]**

# COVID-19 Data Exploration with SQL and Tableau as presentation

This project's goal is to perform a Data Exploration analysis on a global COVID-19 dataset using SQL and use Tableau as presentation tool. The primary goal is to assess the impact of the pandemic by analyzing infection rates, mortality percentages, and vaccination progress 
across different countries and continents. The analysis process involves gathering data from CSV files (`CovidDeaths` and `CovidVaccinations`), data cleaning, and performing queries as objective of study. The script utilizes SQL skills including Joins, CTEs 
(Common Table Expressions), Temp Tables, Window Functions, Aggregate Functions, Creating Views, and Data Type Conversions. The information obtained from this project aims to visualize key metrics such as the likelihood of dying if infected in a specific country and 
the percentage of the global population that has been vaccinated.

# Data
The data source consists of two main CSV files, `CovidDeaths.csv` and `CovidVaccinations.csv`. The data is organized as follows:

**CovidDeaths**: Contains temporal data regarding confirmed cases, new cases, total deaths, and population figures for each country.

**CovidVaccinations**: Contains temporal data regarding tests performed and vaccination numbers (new vaccinations, total vaccinations) for each country.

## Key Engineered Features
**DeathPercentage**: Calculated as `(total_deaths / total_cases) * 100`. Shows the likelihood of dying if you contract covid in your country.

**PercentPopulationInfected**: Calculated as `(total_cases / population) * 100`. Shows what percentage of the population has gotten covid.

**RollingPeopleVaccinated**: A rolling count calculated using Window Functions to track the cumulative number of people vaccinated over time per location.

**PercentPopulationVaccinated**: Calculated using CTEs or Temp Tables to divide the rolling vaccination count by the population.

# Personal Contact Details
* **Bruno P. Galindo** [brunopgalindo@hotmail.com](mailto:brunopgalindo@hotmail.com) -- Contact for inquiries regarding data.

# Getting Started
For this analysis project, the SQL queries are contained within a single script file. To replicate the analysis:

1) Import `CovidDeaths.csv` and `CovidVaccinations.csv` into your SQL database.

2) Ensure the table names match the script (`covid_deaths` and `covid_vaccination`).

3) Run the queries sequentially to generate the insights or create the Views.

# Requirements
To run this project, you will need a SQL environment. The script is optimized for **PostgreSQL**:

1) **Step 1**: Open your SQL Interface of your choice.

2) **Step 2**: Import the datasets.

3) **Step 3**: Execute the scripts.
```
-- Run the provided SQL file to perform the analysis
```

# Authors
* Bruno P. Galindo - Personal Project - https://www.linkedin.com/in/brunopgalindo/

# Project Motivation
* The intention of the project is to challenge me and develop critical thinking skills regarding data exploration and to practice advanced SQL more advanced techniques like Window Functions and CTEs.
* The intention is also to improve my techniques with Tableau and understand more about how it works.
* This is a public dataset and the only purpose of it is to be used for study. None of the data is sensitive in any way.
* Inspiration: analyzing real-world global health data to understand pandemic trends.
---

# **[PT/BR]**

Exploração de Dados da COVID-19 com SQL e Tableau como apresentação
O objetivo deste projeto é realizar uma análise de Exploração de Dados em um conjunto de dados global da COVID-19 usando SQL e usar o Tableau como ferramenta de apresentação. O objetivo principal é avaliar o impacto da pandemia analisando taxas de infecção, 
porcentagens de mortalidade e o progresso da vacinação em diferentes países e continentes. O processo de análise envolve a coleta de dados de arquivos CSV (CovidDeaths e CovidVaccinations), limpeza de dados e execução de consultas como objetivo de estudo. 
O script utiliza habilidades em SQL, incluindo Joins, CTEs (Common Table Expressions), Temp Tables, Window Functions, Funções de Agregação, Criação de Views e Conversões de Tipos de Dados. As informações obtidas neste projeto visam visualizar métricas importantes, 
como a probabilidade de morrer se infectado em um país específico e a porcentagem da população global que foi vacinada.

# Dados
A fonte de dados consiste em dois arquivos CSV principais, `CovidDeaths.csv` e `CovidVaccinations.csv`. Os dados estão organizados da seguinte forma:

**CovidDeaths**: Dados temporais referentes a casos confirmados, novos casos, total de mortes e números populacionais para cada país.

**CovidVaccinations**: Dados temporais referentes a testes realizados e números de vacinação (novas vacinações, total de vacinações) para cada país.

## Variáveis Chaves Calculadas
**DeathPercentage**: Calculado como `(total_deaths / total_cases) * 100`. Mostra a probabilidade de morrer se você contrair covid em seu país.

**PercentPopulationInfected**: Calculado como `(total_cases / population) * 100`. Mostra qual porcentagem da população contraiu covid.

**RollingPeopleVaccinated**: Uma contagem progressiva calculada usando Window Functions (SUM() OVER (PARTITION BY...)) para rastrear o número acumulado de pessoas vacinadas ao longo do tempo por localidade.

**PercentPopulationVaccinated**: Calculado usando CTEs ou Tabelas Temporárias para dividir a contagem progressiva de vacinação pela população.

# Dados Pessoais para Contato
* **Bruno P. Galindo** [brunopgalindo@hotmail.com](mailto:brunopgalindo@hotmail.com) -- Contato para perguntas relacionadas aos dados.

# Começando
Para este projeto de análise, as consultas SQL estão contidas em um único arquivo de script. Para replicar a análise:

1) Importe `CovidDeaths.csv` e `CovidVaccinations.csv` para seu banco de dados SQL.

2) Certifique-se de que os nomes das tabelas correspondam ao script (`covid_deaths` e `covid_vaccination`).

3) Execute as consultas sequencialmente para gerar os insights ou criar as Views.

# Requisitos
Para executar este projeto, você precisará de um ambiente SQL. O script é otimizado para **PostgreSQL**:

1) **Passo 1**: Abra sua Interface SQL de sua escolha.

2) **Passo 2**: Importe os conjuntos de dados.

3) **Passo 3**: Execute os scripts.
```
-- Execute o arquivo SQL fornecido para realizar a análise
```

# Autores
* Bruno P. Galindo - Projeto Pessoal - https://www.linkedin.com/in/brunopgalindo/

# Project Motivation
* A intenção do projeto é me desafiar e desenvolver habilidades de pensamento crítico em relação à exploração de dados e praticar técnicas de SQL mais avançadas, como Window Functions e CTEs.
* A intenção também é de aprimorar minhas técnicas com o Tableau e entender mais o seu funcionamento.
* This is a public dataset and the only purpose of it is to be used for study. None of the data is sensitive in any way.
* Inspiração: analisar dados reais de saúde global para entender as tendências da pandemia.














