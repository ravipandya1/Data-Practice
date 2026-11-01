-- Which bracketeers have never finished in the top 8 in any tournament they played?
-- Include bracketeers with no results at all. The expected answer has about 20 names

SELECT b.bracketeer
FROM bracketeers b
LEFT JOIN results r
ON b.bracketeer = r.bracketeer
AND placement < 9
WHERE r.result_id
IS NULL

;

-- Q13: For each result, label the finish as Champion (placement 1), Finalist (2), Semifinalist (3-4), Quarterfinalist (5-8), or Early exit (9 or worse). 
-- Show the tournament, bracketeer, placement, and the label, sorted by tournament and then placement. Limit it to 20 rows.

SELECT bracketeer, tournament, placement,
CASE 
WHEN placement = 1 THEN "Champion"
WHEN placement = 2 THEN "finalist"
WHEN placement = 3 OR placement = 4 THEN "semifinalist"
WHEN placement > 4 AND placement < 9 THEN "quarterfinalist"
ELSE "early exit"
END AS result
FROM results
ORDER BY tournament_seq, placement
LIMIT 20

-- Q14: Which bracketeers have played in every tournament from Australian Open 2024 onward? 
-- Show their names and how many tournaments they played, sorted by name.
-- Break it into two parts (do these in order):
-- Part A (find the target): How many tournaments have been played from Australian Open 2024 onward? Write that as its own query,
--  and look up the tournament_seq of AO 2024 first so you know where “onward” starts. Run it and note the number.
-- Part B (compare against it): For each bracketeer, count how many of those tournaments they appeared in. 
-- Keep only the ones whose count equals the number from Part A.

SELECT COUNT (DISTINCT tournament)
FROM results
WHERE tournament_seq > 3;

-- note 12 

SELECT bracketeer, COUNT(bracketeer) AS total_played
FROM results
WHERE tournament_seq > 3
GROUP BY bracketeer
HAVING COUNT(bracketeer) = 12