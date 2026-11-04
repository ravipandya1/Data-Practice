--  Show the top 3 bracketeers by total_score in each tournament. 
-- Show the tournament, bracketeer, score, and their number within the tournament (1, 2, or 3). 
-- Ties in score are broken by placement. Sort by tournament order. 

WITH scores_and_placements AS (SELECT tournament_seq, tournament, bracketeer, total_score, 
row_number () OVER (PARTITION BY tournament order by total_score DESC, placement) AS top3_placement
FROM results
)

SELECT tournament, bracketeer, total_score, top3_placement
FROM scores_and_placements
WHERE top3_placement <= 3
ORDER BY tournament_seq

-- For Ravi Pandya, show each tournament in order, with the tournament name, that tournament’s net profit (prize_money − buy_in), 
-- and a running total of net profit up to and including that tournament

SELECT bracketeer, tournament, (prize_money - buy_in) AS net_profit, SUM(prize_money - buy_in) OVER (PARTITION BY bracketeer ORDER BY tournament_seq) AS running_profit
FROM results
WHERE bracketeer = 'Ravi Pandya'
ORDER By tournament_seq
