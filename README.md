## Netflix Data Analysis | PostgreSQL

## Project Overview
This project explores the Netflix titles dataset using PostgreSQL. It contains SQL queries to analyze movies and TV shows, ratings, countries, genres, release years, directors, cast members, and content descriptions.

## Tools & Technologies
- PostgreSQL
- SQL
- Common Table Expressions (CTEs)
- Window Functions (`RANK`)
- Aggregate Functions (`COUNT`, `MAX`)
- String Functions (`STRING_TO_ARRAY`, `SPLIT_PART`, `ILIKE`)
- Array Expansion (`UNNEST`)
- Date Functions

## Dataset
The SQL script expects a table named `netflix` with the following columns:

| Column | Data type |
|---|---|
| show_id | VARCHAR(50) |
| type | VARCHAR(50) |
| title | VARCHAR(300) |
| director | VARCHAR(550) |
| casts | VARCHAR(1050) |
| country | VARCHAR(550) |
| date_added | VARCHAR(55) |
| release_year | INT |
| rating | VARCHAR(50) |
| duration | VARCHAR(15) |
| listed_in | VARCHAR(250) |
| description | VARCHAR(550) |

**Important:** The dataset CSV is not included in this repository. Import your Netflix dataset into PostgreSQL and name the table `netflix` before running the analysis script.

## Business Questions & SQL Analysis
The project answers these 15 questions:

1. Count the number of Movies vs TV Shows.
2. Find the most common rating for Movies and TV Shows.
3. List all movies released in a specific year (2020).
4. Find the top 5 countries with the most Netflix content.
5. Identify the longest movie.
6. Find content added in the last 5 years.
7. Find content by director Rajiv Chilaka.
8. List TV shows with more than 5 seasons.
9. Count content items in each genre.
10. Find the top 5 release years by Netflix content from India.
11. List all movies classified as documentaries.
12. Find content without a director.
13. Find movies featuring Salman Khan released in the last 10 years.
14. Find the top 10 actors appearing in the most India-produced content.
15. Categorize content descriptions containing `kill` or `violence` as Bad and all others as Good.

## Repository Structure

```text
netflix-data-analysis/
├── Netflix_Data_Analysis.sql
├── README.md
└── .gitignore
```

## How to Run
1. Install PostgreSQL and open pgAdmin or another PostgreSQL client.
2. Create a database for the project.
3. Import the Netflix dataset CSV into a table named `netflix`.
4. Check that the table columns match the schema listed above.
5. Open `Netflix_Data_Analysis.sql` in the query tool.
6. Execute the queries individually to explore the results.

## Notes
- The script uses PostgreSQL-specific syntax such as `ILIKE`, `UNNEST`, `STRING_TO_ARRAY`, and `TO_DATE`.
- The `date_added` column is stored as text in the supplied table schema; the date-analysis query converts it to a date.
- Results for time-based questions can change as the current date changes.
- Review the longest-movie query against your dataset: `duration` is stored as text, so comparing it with `MAX(duration)` may not always produce the numerically longest duration.

## Author
**ARSHAD KHAN**

If you find this project useful, feel free to ⭐ the repository.
