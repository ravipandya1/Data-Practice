-- week2 WARMUPS

-- Which bracketeers have never finished in the top 4? Same idea as the winners anti-join, with a different condition.

SELECT b.bracketeer
FROM bracketeers b
LEFT JOIN results r
ON b.bracketeer = r.bracketeer
AND r.placement < 5
WHERE r.placement IS NULL 

-- bracketeers with at least 3 top-4 finishes. Show the name and the count, most first. 

SELECT bracketeer, COUNT(*)AS total_top_4
FROM results
WHERE placement <= 4
GROUP BY bracketeer
HAVING total_top_4 >= 3
ORDER BY total_top_4 DESC

-- write a query that lists every champion (placement 1) with their name, the tournament, the tournament date, their date of birth,
--  and a calculated age column.
-- For the calculation, look up SQLite’s julianday() function: subtracting two julian days gives the number of days between two dates, and dividing by 365.25 gives years.

SELECT b.bracketeer, r.tournament,(julianday(t.date) - julianday(b.date_of_birth))/365.25 AS age_at_win
FROM tournaments t
JOIN results r
ON t.tournament = r.tournament
JOIN bracketeers b
ON r.bracketeer = b.bracketeer
WHERE r.placement = 1
AND age_at_win >= 30
ORDER BY r.tournament_seq
LIMIT 1