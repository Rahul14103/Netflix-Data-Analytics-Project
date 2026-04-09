CREATE DATABASE netflix_project;
USE netflix_project;	
SHOW DATABASES;

CREATE TABLE netflix (
show_id VARCHAR(20),
type VARCHAR(20),
title TEXT,
director TEXT,
cast TEXT,
country TEXT,
date_added TEXT,
release_year INT,
rating VARCHAR(10),
duration VARCHAR(20),
listed_in TEXT,
description TEXT,
year_added INT,
duration_value INT,
duration_type VARCHAR(20),
main_genre VARCHAR(50)
);

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/netflix_cleaned.csv'
INTO TABLE netflix
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(@show_id,@type,@title,@director,@cast,@country,@date_added,@release_year,@rating,@duration,@listed_in,@description,@year_added,@duration_value,@duration_type,@main_genre)
SET
show_id = @show_id,
type = @type,
title = @title,
director = @director,
cast = @cast,
country = @country,
date_added = @date_added,
release_year = NULLIF(@release_year,''),
rating = @rating,
duration = @duration,
listed_in = @listed_in,
description = @description,
year_added = NULLIF(@year_added,''),
duration_value = NULLIF(@duration_value,''),
duration_type = @duration_type,
main_genre = @main_genre;

SELECT type, COUNT(*) FROM netflix GROUP BY type;

UPDATE netflix
SET type = 'Unknown'
WHERE type IS NULL OR type = '';

SELECT type, COUNT(*) FROM netflix GROUP BY type;
