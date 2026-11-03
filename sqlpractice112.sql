-- Show the top 3 bracketeers by total_score in each tournament, but only for tournaments from Australian Open 2025 onward 
-- (that’s tournament_seq 8 and up). 
-- Show the tournament, bracketeer, total_score, and their number within that tournament (1, 2, or 3

SELECT tournament, bracketeer, total_score, rank_in_tournament
FROM (
    SELECT tournament_seq, tournament, bracketeer, total_score,
           ROW_NUMBER() OVER (PARTITION BY tournament ORDER BY total_score DESC, placement) AS rank_in_tournament
    FROM results
) AS ranked
WHERE tournament_seq >= 8
AND rank_in_tournament <= 3
ORDER BY tournament_seq, rank_in_tournament

-- Q20: For each bracketeer, show their best placement (lowest number) and the tournament where they first achieved it.
--  One row per bracketeer, with the name, best placement, and tournament.

-- Now the stretch question: how many bracketeers had their best finish in their very first tournament?

WITH bracketeer_top_finish AS (SELECT bracketeer, tournament, top_placement
FROM (
    SELECT bracketeer, tournament, placement AS top_placement,
           ROW_NUMBER() OVER (PARTITION BY bracketeer ORDER BY placement, tournament_seq) AS best_placement
    FROM results
) AS placement
WHERE best_placement = 1)

SELECT COUNT(*)
FROM bracketeer_top_finish btp
JOIN bracketeers b
ON b.bracketeer = btp.bracketeer
WHERE btp.tournament = b.debut_tournament


