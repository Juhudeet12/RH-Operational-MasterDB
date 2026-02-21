schema.sql
CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(50) UNIQUE NOT NULL
);
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL,
    role_id INT NOT NULL REFERENCES roles(role_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE participants (
    participant_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL,
    phone VARCHAR(20),
    country VARCHAR(80),
    registered_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(30) DEFAULT 'active' CHECK (status IN ('active','inactive','eliminated'))
);
CREATE TABLE stages (
    stage_id SERIAL PRIMARY KEY,
    stage_name VARCHAR(100) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    CHECK (end_date >= start_date)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    stage_id INT NOT NULL REFERENCES stages(stage_id) ON DELETE CASCADE,
    task_title VARCHAR(150) NOT NULL,
    task_description TEXT,
    deadline TIMESTAMP NOT NULL
);
CREATE TABLE submissions (
    submission_id SERIAL PRIMARY KEY,
    participant_id INT NOT NULL REFERENCES participants(participant_id) ON DELETE CASCADE,
    task_id INT NOT NULL REFERENCES tasks(task_id) ON DELETE CASCADE,
    submission_link TEXT NOT NULL,
    status VARCHAR(30) DEFAULT 'submitted'
        CHECK (status IN ('submitted','reviewed','approved','rejected')),
    submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(participant_id, task_id)
);
CREATE TABLE evaluations (
    evaluation_id SERIAL PRIMARY KEY,
    submission_id INT NOT NULL REFERENCES submissions(submission_id) ON DELETE CASCADE,
    judge_id INT NOT NULL REFERENCES users(user_id),
    score INT NOT NULL CHECK (score BETWEEN 0 AND 100),
    feedback TEXT,
    evaluated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(submission_id, judge_id)
);
CREATE TABLE stage_progress (
    progress_id SERIAL PRIMARY KEY,
    participant_id INT NOT NULL REFERENCES participants(participant_id),
    stage_id INT NOT NULL REFERENCES stages(stage_id),
    status VARCHAR(30) DEFAULT 'in_progress'
        CHECK (status IN ('in_progress','completed','eliminated')),
    UNIQUE(participant_id, stage_id)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(20) NOT NULL,
    table_name VARCHAR(50) NOT NULL,
    record_id INT NOT NULL,
    old_data JSONB,
    new_data JSONB,
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE VIEW leaderboard AS
SELECT 
    p.participant_id,
    p.full_name,
    COUNT(e.evaluation_id) AS total_reviews,
    ROUND(AVG(e.score),2) AS average_score
FROM participants p
JOIN submissions s ON p.participant_id = s.participant_id
JOIN evaluations e ON s.submission_id = e.submission_id
GROUP BY p.participant_id, p.full_name
ORDER BY average_score DESC NULLS LAST;
