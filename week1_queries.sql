-- List every tournament with its surface, oldest first.

SELECT tournament, surface
FROM tournaments
ORDER BY date 
;

-- Which tournaments were played on clay? 

SELECT tournament
FROM tournaments
WHERE surface = "Clay"
;

-- How many tournaments are in the data?

SELECT COUNT(tournament)
FROM tournaments
;

-- List the alias and country of every left-handed bracketeer.

SELECT alias, country, dominant_hand
FROM bracketeers
WHERE dominant_hand = "Left"
;

-- Q5: how many bracketeers played in each tournament?

SELECT tournament, COUNT(bracketeer) AS total_bracketeers
FROM results
GROUP BY tournament
;

-- Q6: the 10 bracketeers with the most total ranking points.

SELECT bracketeer, SUM(ranking_points) AS 'total_ranking_pts'
FROM results
GROUP BY bracketeer
ORDER BY SUM(ranking_points) DESC
LIMIT 10
;

-- Q7: how many titles (placement = 1) does each bracketeer have? Only bracketeers with at least one. Think about which clause filters rows before grouping.

SELECT bracketeer, COUNT(placement) AS titles
FROM results
WHERE placement = 1
GROUP BY bracketeer
ORDER BY titles DESC
;

-- average placement per bracketeer, only for people with 5 or more events, best average first.

SELECT bracketeer, AVG(placement) AS average_placement
FROM results
GROUP BY bracketeer
HAVING COUNT(placement) > 4
ORDER BY average_placement
;