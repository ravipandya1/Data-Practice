-- For every result row, show tournament, bracketeer, total_score, and that tournament’s average total_score, 
-- then keep only the rows where the player scored above their tournament’s average. Order by tournament_seq, then total_score descending.

--Hints: the window part is AVG(...) OVER (PARTITION BY ...), and the filter has to happen in an outer query. You’ve written both before.

WITH avg_score_calc AS
(SELECT tournament_seq, tournament, bracketeer, total_score,
AVG(total_score) OVER (PARTITION BY tournament) AS tournament_avg_score
FROM results)

SELECT tournament, bracketeer, total_score, tournament_avg_score
FROM avg_score_calc
WHERE tournament_avg_score < total_score
ORDER BY tournament_seq, total_score DESC

-- Question: For each bracketeer, show:

-- how many tournaments they played,
-- how many of those they won (placement = 1),

-- but only for bracketeers who played at least 5 tournaments. Order by wins (most first), then by name.

-- Hint: for the win count, put a CASE expression inside a SUM(...), so each winning row counts as 1 and every other row as 0. 
-- You know CASE, and you know SUM.

SELECT bracketeer,
       COUNT(*) AS total_tournaments,
       SUM(CASE WHEN placement = 1 THEN 1 ELSE 0 END) AS total_wins
FROM results
GROUP BY bracketeer
HAVING total_tournaments >= 5
ORDER BY total_wins DESC, bracketeer
