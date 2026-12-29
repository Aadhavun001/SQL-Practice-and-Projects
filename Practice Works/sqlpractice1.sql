CREATE DATABASE sql_practice_1;
USE sql_practice_1;

CREATE TABLE users (
    user_id INT PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(100),
    country VARCHAR(50),
    signup_date DATE,
    plan VARCHAR(30)
);

CREATE TABLE models (
    model_id INT PRIMARY KEY,
    model_name VARCHAR(100),
    provider VARCHAR(50),
    model_type VARCHAR(50),
    context_window INT,
    cost_per_1k_tokens DECIMAL(10,5),
    release_date DATE
);

CREATE TABLE api_requests (
    request_id INT PRIMARY KEY,
    user_id INT,
    model_id INT,
    request_ts DATETIME,
    prompt_tokens INT,
    completion_tokens INT,
    latency_ms INT,
    status VARCHAR(30),
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (model_id) REFERENCES models(model_id)
);

INSERT INTO users VALUES
(1, 'Aarav', 'aarav@gmail.com', 'India', '2024-11-02', 'Pro'),
(2, 'Meera', 'meera@yahoo.com', 'India', '2025-01-15', 'Free'),
(3, 'John', 'john@gmail.com', 'USA', '2024-09-20', 'Enterprise'),
(4, 'Rossi', 'rossi@rossi.ai', 'Italy', '2025-03-08', 'Pro');

INSERT INTO models VALUES
(1, 'Astra', 'OpenAI', 'LLM', 128000, 0.00500, '2024-05-13'),
(2, 'GPT-4.1', 'OpenAI', 'LLM', 1000000, 0.00400, '2025-04-14'),
(3, 'Claude 3.5 Sonnet', 'Anthropic', 'LLM', 200000, 0.00300, '2024-06-20'),
(4, 'Gemini 1.5 Pro', 'Google', 'LLM', 1000000, 0.00350, '2024-02-15');

INSERT INTO api_requests VALUES
(1, 1, 1, '2025-01-10 09:15:00', 850, 420, 1200, 'success'),
(2, 1, 3, '2025-01-20 14:02:00', 1200, 650, 980, 'success'),
(3, 1, 2, '2025-02-05 12:30:00', 5400, 1100, 2300, 'success'),
(4, 1, 1, '2025-02-20 16:45:00', 300, 150, 450, 'success'),
(5, 2, 2, '2025-01-15 10:05:00', 2200, 900, 1650, 'error'),
(6, 2, 4, '2025-02-15 13:20:00', 1500, 700, 890, 'success'),
(7, 2, 4, '2025-03-01 08:50:00', 950, 500, 760, 'success'),
(8, 3, 3, '2025-03-10 11:30:00', 1800, 800, 1400, 'success'),
(9, 3, 1, '2025-03-20 15:45:00', 2500, 1000, 1700, 'success'),
(10, 4, 4, '2025-04-02 09:00:00', 1200, 600, 1100, 'success'),
(11, 4, 3, '2025-05-02 10:30:00', 2000, 900, 1300, 'success'),
(12, 4, 1, '2025-05-20 17:15:00', 3000, 1200, 1900, 'success');

SELECT* FROM users;
SELECT* FROM models;
SELECT* FROM api_requests;

#1
SELECT
    provider,
    model_name,
    total_tokens,
    DENSE_RANK() OVER (
        PARTITION BY provider
        ORDER BY total_tokens DESC
    ) AS model_rank
FROM (
    SELECT
        m.provider,
        m.model_name,
        SUM(a.prompt_tokens + a.completion_tokens) AS total_tokens
    FROM models m
    JOIN api_requests a
        ON m.model_id = a.model_id
    GROUP BY m.model_id, m.provider, m.model_name
) AS model_totals;

#2
SELECT
    u.user_id,
    u.name,
    a.request_id,
    a.request_ts,
    a.prompt_tokens,
    a.completion_tokens,
    (a.prompt_tokens + a.completion_tokens) AS total_tokens,
    SUM(a.prompt_tokens + a.completion_tokens) OVER (
        PARTITION BY a.user_id
        ORDER BY a.request_ts, a.request_id
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total_tokens
FROM api_requests a
JOIN users u
    ON a.user_id = u.user_id;

#3
WITH first_model AS (
    SELECT
        a.user_id,
        a.model_id,
        a.request_ts,
        ROW_NUMBER() OVER (
            PARTITION BY a.user_id
            ORDER BY a.request_ts, a.request_id
        ) AS rn
    FROM api_requests a
)
SELECT
    u.user_id,
    u.name,
    m.model_name,
    f.request_ts AS first_request_time
FROM first_model f
JOIN users u
    ON f.user_id = u.user_id
JOIN models m
    ON f.model_id = m.model_id
WHERE f.rn = 1;

#4
WITH request_gaps AS (
    SELECT
        user_id,
        request_ts,
        LAG(request_ts) OVER (
            PARTITION BY user_id
            ORDER BY request_ts, request_id
        ) AS previous_request
    FROM api_requests
)
SELECT
    u.user_id,
    u.name,
    ROUND(
        AVG(DATEDIFF(request_ts, previous_request)),
        2
    ) AS average_gap_days
FROM request_gaps g
JOIN users u
    ON g.user_id = u.user_id
WHERE previous_request IS NOT NULL
GROUP BY u.user_id, u.name;

#5
WITH user_months AS (
    SELECT DISTINCT
        user_id,
        CAST(
            DATE_FORMAT(request_ts, '%Y-%m-01') AS DATE
        ) AS request_month
    FROM api_requests
),
month_comparison AS (
    SELECT
        user_id,
        request_month,
        LAG(request_month) OVER (
            PARTITION BY user_id
            ORDER BY request_month
        ) AS previous_month
    FROM user_months
)
SELECT DISTINCT
    u.user_id,
    u.name
FROM month_comparison mc
JOIN users u
    ON mc.user_id = u.user_id
WHERE request_month = DATE_ADD(
    previous_month,
    INTERVAL 1 MONTH
);
