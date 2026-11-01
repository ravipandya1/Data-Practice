SELECT bracketeer, COUNT(bracketeer) AS total_played
FROM results
WHERE tournament_seq > 3
GROUP BY bracketeer
HAVING COUNT(bracketeer) = 
(SELECT COUNT (DISTINCT tournament)
FROM results
WHERE tournament_seq > 3) ;

-- CASE check: You have a CASE with no ELSE. Write the query that shows whether any rows slipped through with no label.
-- yes, IS NULL. But I need the whole query, because the part that matters is where IS NULL goes and what it’s applied to. 
-- Write it as you would run it. Hint: your Q13 query gets one new line.

SELECT bracketeer, tournament, placement,
CASE 
WHEN placement = 1 THEN "Champion"
WHEN placement = 2 THEN "finalist"
WHEN placement = 3 OR placement = 4 THEN "semifinalist"
WHEN placement > 4 AND placement < 9 THEN "quarterfinalist"
END AS result
FROM results
WHERE RESULT IS NULL
ORDER BY tournament_seq, placement ;

-- Open week1_queries.sql, look at your Q12, and find the single condition that has to change to mean “never won” 
-- instead of “never made the top 8.” 
-- Then run it, and tell me what the result tells you: it should be a bigger list than Q12’s.

-- Write the query that lists bracketeers who have never won a tournament (placement 1). 
-- Include a one-line explanation of why your ON and WHERE go where they do.

SELECT b.bracketeer
FROM bracketeers b
LEFT JOIN results r
ON b.bracketeer = r.bracketeer
AND placement = 1
WHERE r.result_id
IS NULL ;

-- Q15: Show the top 5 bracketeers by net profit (total prize money minus total buy-ins across all their results). 
-- Show the name, total prize money, total buy-ins, and net profit, with the most profitable first.

SELECT bracketeer, SUM(prize_money) AS total_prize_money, SUM(buy_in) AS total_buy_ins, SUM(prize_money - buy_in) AS net_profit
FROM results
GROUP BY bracketeer
ORDER BY net_profit DESC
LIMIT 5 


-- for each result, rank the bracketeers by prize_money within their tournament. 
-- Add ORDER BY tournament_seq, rank_in_tournament and LIMIT 20 at the end.

SELECT tournament, bracketeer, prize_money,
       RANK() OVER (PARTITION BY tournament ORDER BY prize_money DESC) AS rank_in_tournament
 FROM results
 ORDER BY tournament_seq, rank_in_tournament
 LIMIT 20
 
 - One thing that will trip you up: you can’t put a window function in WHERE. This will fail:
-- SQL filters rows before it calculates window functions. 
-- The workaround is a two-step approach: calculate the number in an inner query, then filter in an outer one. 
-- You’ve already used a query inside parentheses, in Q14’s subquery. 
-- Think about where the inner query would sit this time (hint: in the FROM).

SELECT tournament, bracketeer, total_score, rank_in_tournament
FROM 
(SELECT tournament_seq, tournament, bracketeer, total_score,
       ROW_NUMBER() OVER (PARTITION BY tournament ORDER BY total_score DESC, placement) AS rank_in_tournament
 FROM results
 ORDER BY tournament_seq, rank_in_tournament) AS ranked
 WHERE rank_in_tournament <= 3
 ORDER BY tournament_seq, rank_in_tournament
 
 --(SELECT tournament_seq, tournament, bracketeer, total_score,
  --     ROW_NUMBER() OVER (PARTITION BY tournament ORDER BY total_score DESC, placement) AS rank_in_tournament
 --FROM results
 -- ORDER BY tournament_seq, rank_in_tournament) AS ranked
 -- WHERE rank_in_tournament <= 3
 -- ORDER BY tournament_seq, rank_in_tournament

 SELECT tournament, bracketeer, prize_money - buy_in AS tournament_profit,  
 SUM(prize_money - buy_in) OVER (PARTITION BY bracketeer ORDER BY tournament_seq) AS running_profit
 FROM results
  WHERE bracketeer = 'Ravi Pandya'
 ORDER BY tournament_seq

-- SELECT *
-- FROM results

- Q16: For my bracketeer (Ravi Pandya), show each tournament he played in order, with:

-- the tournament name
-- his net profit for that tournament (prize_money − buy_in)
-- his running total of net profit up to and including that tournament
-- Sort by tournament order (oldest first). The last row’s running total should equal his overall net profit.

--SELECT tournament, bracketeer, total_score, rank_in_tournament
-- FROM 
--(SELECT tournament_seq, tournament, bracketeer, total_score,
  --     ROW_NUMBER() OVER (PARTITION BY tournament ORDER BY total_score DESC, placement) AS rank_in_tournament
 --FROM results
 -- ORDER BY tournament_seq, rank_in_tournament) AS ranked
 -- WHERE rank_in_tournament <= 3
 -- ORDER BY tournament_seq, rank_in_tournament

 SELECT tournament, bracketeer, prize_money - buy_in AS tournament_profit,  
 SUM(prize_money - buy_in) OVER (PARTITION BY bracketeer ORDER BY tournament_seq) AS running_profit
 FROM results
  WHERE bracketeer = 'Ravi Pandya'
 ORDER BY tournament_seq

-- SELECT *
-- FROM results



 SELECT tournament, bracketeer, 
 SUM(ranking_points) OVER (PARTITION BY bracketeer ORDER BY tournament_seq RANGE BETWEEN 3 PRECEDING AND CURRENT ROW) AS rolling_ranking_points
 FROM results
  WHERE bracketeer = 'Aakash Arayambeth'
  
  -- Q18: Show the league ranking as of US Open 2025 (tournament_seq 11). 
-- For each bracketeer, show their rolling 4-tournament ranking points and their rank among everyone, highest points first. 
-- Sort by rank.

 WITH rolling as 
 (SELECT tournament, bracketeer, tournament_seq,
 SUM(ranking_points) OVER (PARTITION BY bracketeer ORDER BY tournament_seq RANGE BETWEEN 3 PRECEDING AND CURRENT ROW) AS rolling_ranking_points
 FROM results)
 SELECT bracketeer, rolling_ranking_points, RANK () OVER (ORDER BY rolling_ranking_points DESC) AS bracketeer_rank
 FROM rolling
 WHERE tournament_seq = 11
 ORDER BY rolling_ranking_points DESC

 ORDER BY tournament_seq