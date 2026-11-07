-- Q21: For Ravi Pandya, show each tournament in order, his placement, his previous tournament’s placement, and the change 

WITH placement_diff AS 
(SELECT tournament_seq, bracketeer, tournament, placement , LAG(placement) OVER (ORDER BY tournament_seq) AS prev_placement
FROM results
WHERE bracketeer = 'Ravi Pandya'
ORDER BY tournament_seq)

SELECT *, (prev_placement - placement) AS diff
FROM placement_diff
ORDER BY tournament_seq

-- show the change for everyone, and then find the single biggest improvement between two consecutive tournaments,
--  with the name, the tournament, and the change. 

WITH all_prev_placements AS (
SELECT tournament_seq, tournament, bracketeer, placement, 
LAG(placement) OVER (PARTITION BY bracketeer ORDER BY tournament_seq) AS prev_placement,
LAG (tournament_seq) OVER (PARTITION BY bracketeer ORDER BY tournament_seq) AS prev_seq
FROM results), 

diff_rank_calc AS (SELECT tournament, bracketeer, placement, prev_placement, (prev_placement - placement) AS diff,
RANK() OVER (ORDER BY (prev_placement - placement) DESC) AS diff_rank
FROM all_prev_placements
WHERE tournament_seq - prev_seq = 1)

SELECT *
FROM diff_rank_calc
WHERE diff_rank = 1

