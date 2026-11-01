-- Q9: list every tournament’s champion with the surface it was played on, oldest first.
--  Hints: a champion is a results row with placement = 1, and the surface and date live in tournaments.

SELECT t.tournament, r.bracketeer, t.surface
FROM tournaments AS t
JOIN results AS r
ON t.tournament = r.tournament
WHERE placement = 1
ORDER BY date ; 

-- total prize money by continent, biggest first. The continent is the bracketeer’s home continent, and it lives in the bracketeers table.

SELECT b.continent, SUM(r.prize_money) AS total_prize_money
FROM results AS r
JOIN bracketeers AS b
ON r.bracketeer = b.bracketeer
GROUP BY b.continent
ORDER BY total_prize_money DESC ;  

-- average ranking points per event, split by dominant hand. Also show how many results are in each group.

SELECT b.dominant_hand, AVG(r.ranking_points) AS avg_ranking_pts, COUNT(r.ranking_points) AS tournaments_played
FROM bracketeers AS b
JOIN results AS r
ON b.bracketeer = r.bracketeer 
GROUP BY b.dominant_hand ;



