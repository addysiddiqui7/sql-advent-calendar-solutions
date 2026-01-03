-- SQL Advent Calendar - Day 13
-- Title: Naughty or Nice Score Extremes
-- Difficulty: easy
--
-- Question:
-- Santa's audit team is reviewing this year's behavior scores to find the extremes — write a query to return the lowest and highest scores recorded on the Naughty or Nice list.
--
-- Santa's audit team is reviewing this year's behavior scores to find the extremes — write a query to return the lowest and highest scores recorded on the Naughty or Nice list.
--

-- Table Schema:
-- Table: behavior_scores
--   record_id: INTEGER
--   child_name: VARCHAR
--   behavior_score: INTEGER
--

-- My Solution:

SELECT child_name, behavior_score, 'Nice' AS mark
FROM behavior_scores
WHERE behavior_score = (SELECT MAX(behavior_score) FROM behavior_scores)

UNION ALL

SELECT child_name, behavior_score, 'Naughty' AS mark
FROM behavior_scores
WHERE behavior_score = (SELECT MIN(behavior_score) FROM behavior_scores);
