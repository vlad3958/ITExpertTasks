-- Щоденний KPI по HR
use vlad;

CREATE TEMPORARY TABLE kpi_table (
    day_date DATE,
    hr_id INT,
    leads_created INT,
    statuses_added INT,
    resumes_prepared INT,
    resumes_sent INT,
    calls_made INT,
    contracts_signed INT
);

INSERT INTO kpi_table (day_date, hr_id, leads_created, statuses_added, resumes_prepared, resumes_sent, calls_made, contracts_signed)
SELECT 
   CURDATE() - INTERVAL 1 DAY AS day_date, 
    u.id AS hr_id,
    COALESCE(COUNT(CASE WHEN es.type_id = 1 THEN 1 END), 0) AS leads_created,
    COALESCE(COUNT(CASE WHEN es.type_id != 1 THEN 1 END), 0) AS statuses_added,
    COALESCE(COUNT(CASE WHEN es.type_id = 3 THEN 1 END), 0) AS resumes_prepared,
    (
        SELECT COALESCE(COUNT(*), 0)
        FROM resumes r
        WHERE r.sent_by = u.id
          AND r.sent_at >= CURDATE() - INTERVAL 1 DAY
          AND r.sent_at < CURDATE()
    ) AS resumes_sent,
    COALESCE(COUNT(CASE WHEN es.type_id = 2 THEN 1 END), 0) AS calls_made,
    COALESCE(COUNT(CASE WHEN es.type_id = 10 THEN 1 END), 0) AS contracts_signed
FROM aspnetusers u
LEFT JOIN early_statuses es 
    ON es.created_by = u.id
   AND DATE(es.creation_date) = CURDATE() - INTERVAL 1 DAY

    GROUP BY hr_id;
    
    