queries.sql
SELECT COUNT(*) FROM participants;
SELECT COUNT(*) FROM submissions;
SELECT COUNT(*) FROM evaluations;
SELECT * FROM leaderboard;
SELECT * FROM participants
WHERE email = 'john@example.com';
SELECT p.full_name, s.status
FROM submissions s
JOIN participants p ON s.participant_id = p.participant_id;
SELECT p.full_name, sp.status
FROM stage_progress sp
JOIN participants p ON sp.participant_id = p.participant_id;
SELECT st.stage_name, AVG(e.score)
FROM evaluations e
JOIN submissions s ON e.submission_id = s.submission_id
JOIN tasks t ON s.task_id = t.task_id
JOIN stages st ON t.stage_id = st.stage_id
GROUP BY st.stage_name;
SELECT * FROM audit_logs
ORDER BY action_type DESC;
