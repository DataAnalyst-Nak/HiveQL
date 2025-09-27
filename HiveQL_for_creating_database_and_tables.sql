-- Script for creating database
CREATE DATABASE Movie;

-- switch to Movie database
USE Movie;

-- Script for creating all tables
CREATE EXTERNAL TABLE films (
id INT,
title STRING,
release_year INT,
country STRING,
duration INT,
Language STRING,
certification STRING,
gross BIGINT,
budget BIGINT
)
ROW FORMAT SERDE 'org.apache.hadoop.hive.serde2.OpenCSVSerde'
WITH SERDEPROPERTIES (
"separatorChar" = ",",
"quoteChar" = "\""
)
LOCATION '/Rattanak_KOEM/films';

--SELECT * FROM films;

CREATE EXTERNAL TABLE people (
id INT,
name STRING,
birthdate DATE,
deathdate DATE
)
ROW FORMAT SERDE 'org.apache.hadoop.hive.serde2.OpenCSVSerde'
WITH SERDEPROPERTIES (
"separatorChar" = ",",
"quoteChar" = "\""
)
LOCATION '/Rattanak_KOEM/people';

--SELECT * FROM people;

CREATE EXTERNAL TABLE reviews (
id INT,
film_id INT,
num_user INT,
num_critic INT,
imdb_score FLOAT,
num_votes INT,
facebook_likes INT
)
ROW FORMAT SERDE 'org.apache.hadoop.hive.serde2.OpenCSVSerde'
WITH SERDEPROPERTIES (
"separatorChar" = ",",
"quoteChar" = "\""
)
LOCATION '/Rattanak_KOEM/reviews';

--SELECT * FROM reviews;


CREATE EXTERNAL TABLE roles (
id INT,
film_id INT,
person_id INT,
role STRING
)
ROW FORMAT SERDE 'org.apache.hadoop.hive.serde2.OpenCSVSerde'
WITH SERDEPROPERTIES (
"separatorChar" = ",",
"quoteChar" = "\""
)
LOCATION '/Rattanak_KOEM/roles';

--SELECT * FROM roles;


