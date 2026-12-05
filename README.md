
# Module 5 – OpenStreetMap and PostGIS

**Student:** Courtney Campbell  
**Course:** GIST 604B – Open Source GIS  
**Module:** 5 – OpenStreetMap and PostGIS  
**University of Arizona**

## Project Description

This project demonstrates the integration of OpenStreetMap (OSM) data with PostgreSQL and PostGIS for spatial database management and geographic analysis. The project applies a reproducible spatial analysis workflow to Arizona and Hawaiʻi, using SQL queries and Python-based Jupyter notebooks to investigate geographic features, spatial relationships, and amenity distribution.

## Tools and Technologies

- OpenStreetMap (OSM)
- PostgreSQL
- PostGIS
- SQL
- Python
- Jupyter Notebook
- Docker and Docker Compose
- GitHub Codespaces
- Visual Studio Code
- Git and GitHub

## What I Did

- Configured a PostgreSQL and PostGIS database environment for OpenStreetMap data.
- Implemented a reusable Python function to automate the OSM database setup process.
- Developed spatial SQL queries to analyze geographic features, amenities, and spatial relationships.
- Adapted the original Arizona analysis workflow to Hawaiʻi as an independent area of interest.
- Developed a Hawaiʻi county-level amenity synthesis query and visualized spatial analysis results using Jupyter notebooks.

## How to View / Run

1. Clone this repository or open it using GitHub Codespaces.
2. Start the PostgreSQL and PostGIS database environment using Docker Compose.
3. Install the required Python dependencies using the project's uv configuration.
4. Run the database setup notebook to prepare the spatial datasets.
5. Open and execute the analysis notebooks in the `notebooks/` directory.
6. Review the SQL queries in the `sql/` directory.

Completed notebooks and SQL scripts can also be viewed directly through GitHub.

## Repository Structure

- `.devcontainer/` – Development environment configuration.
- `notebooks/` – Database setup, spatial analysis, and visualization notebooks.
- `sql/` – Spatial SQL queries, including Arizona and Hawaiʻi analysis.
- `src/` – Reusable Python functions and database setup utilities.
- `.gitignore` – Git exclusion configuration.
- `docker-compose.yml` – PostgreSQL and PostGIS container configuration.
- `pyproject.toml` – Python project configuration and dependencies.
- `uv.lock` – Python dependency lock file.
- `README.md` – Project documentation.
