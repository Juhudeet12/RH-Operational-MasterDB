seed_data.sql
INSERT INTO roles (role_name)
VALUES ('admin'), ('judge'), ('support');
INSERT INTO users (full_name, email, role_id)
VALUES
('Admin One', 'admin@rh.com', 1),
('Judge Alpha', 'judge1@rh.com', 2),
('Judge Beta', 'judge2@rh.com', 2);
INSERT INTO participants (full_name, email, country)
SELECT 
    'Participant ' || i,
    'participant' || i || '@mail.com',
    'Nigeria'
FROM generate_series(1,100) AS s(i);
INSERT INTO participants (full_name, email, country)
VALUES ('John Doe', 'john@example.com', 'Ghana');
INSERT INTO stages (stage_name, start_date, end_date)
VALUES 
('Stage 1', '2026-01-01', '2026-01-10'),
('Stage 2', '2026-01-15', '2026-01-25');
INSERT INTO tasks (stage_id, task_title, task_description, deadline)
VALUES
(1, 'Database Design', 'Build operational DB', '2026-01-09'),
(2, 'API Integration', 'Build REST API', '2026-01-24');
INSERT INTO submissions (participant_id, task_id, submission_link)
SELECT 
    participant_id,
    1,
    'https://github.com/sample/submission' || participant_id
FROM participants
LIMIT 50;
INSERT INTO evaluations (submission_id, judge_id, score, feedback)
SELECT 
    submission_id,
    2,
    FLOOR(RANDOM() * 100),
    'Good effort'
FROM submissions
LIMIT 20;
