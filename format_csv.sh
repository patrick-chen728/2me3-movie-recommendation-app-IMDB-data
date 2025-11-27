#!/usr/bin/env bash
csvsql --query '
SELECT
    REPLACE(basics.tconst, "tt", "") AS movie_id,
    basics.primaryTitle AS title,
    names.primaryName AS director,
    basics.startYear AS year,
    basics.genres AS genres,
    ROUND(ratings.averageRating/2, 1) AS avg_rating,
    ratings.numVotes AS num_ratings
FROM basics
INNER JOIN ratings ON basics.tconst = ratings.tconst
INNER JOIN crew ON basics.tconst = crew.tconst
INNER JOIN names ON crew.directors = names.nconst
WHERE basics.titleType = "movie";
' ./crew.csv ./names.csv ./basics.csv ./ratings.csv > output.csv

