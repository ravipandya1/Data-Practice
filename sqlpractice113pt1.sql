-- Yesterday’s query counted bracketeers whose best finish came in their debut tournament
-- Write the query so it counts only bracketeers who played more than one tournament. If you get stuck, describe your approach in words.

WITH top_placement_calc AS (SELECT b.bracketeer, r.tournament, b.debut_tournament, r.placement,
row_number () OVER (PARTITION BY b.bracketeer ORDER BY placement, tournament_seq) AS ranked_placement, 
COUNT(*) OVER (PARTITION BY b.bracketeer) AS total_tournaments
FROM bracketeers b
JOIN results r
ON b.bracketeer = r.bracketeer),

multi_tournament_count AS (SELECT DISTINCT bracketeer, COUNT(tournament) AS tot_tourny
FROM results
GROUP BY bracketeer
HAVING tot_tourny > 1)

SELECT (SELECT COUNT(*)
FROM top_placement_calc
WHERE tournament = debut_tournament
AND ranked_placement = 1
AND total_tournaments > 1) / 
(SELECT COUNT(*)
FROM multi_tournament_count)
       AS share_peaked_at_debut

