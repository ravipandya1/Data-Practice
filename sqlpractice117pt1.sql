-- for each bracketeer, show their worst placement (highest number) and the tournament where it happened.
--  If they had the same worst placement more than once, show the earliest. One row per bracketeer.

WITH worst_placement_cte AS 
(SELECT tournament, bracketeer, placement, tournament_seq,
MAX(placement) OVER (PARTITION BY bracketeer) AS worst_placement
FROM results),

bracketeer_duplicate_separator AS 
(SELECT bracketeer, tournament, worst_placement,
ROW_NUMBER() OVER (PARTITION BY bracketeer ORDER BY tournament_seq) AS tiebreaker
FROM worst_placement_cte
WHERE placement = worst_placement)

SELECT bracketeer, tournament, worst_placement
FROM bracketeer_duplicate_separator
WHERE tiebreaker = 1

-- #2: which bracketeers played in every tournament (without hardcoding the number)?

SELECT bracketeer, COUNT(*) AS total_played
FROM results
GROUP BY bracketeer
HAVING COUNT(*) >=
(SELECT (1.0 * COUNT(*)/2)
FROM tournaments )