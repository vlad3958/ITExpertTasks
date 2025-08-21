-- Місячна статистика по вакансіях
USE vlad;

WITH stats AS (
    SELECT 
        v.id AS vacancy_id,
        v.title AS vacancy_title,
        '2025-03' AS month,
       COALESCE(COUNT(DISTINCT CASE WHEN es.type_id IN (1,3,4,10,11,12,14,19) THEN es.user_uid END), 0) AS total_candidates,
        COALESCE(COUNT(DISTINCT CASE WHEN r.sent_at IS NOT NULL THEN r.id END), 0) AS resumes_sent,
        COALESCE(COUNT(DISTINCT CASE WHEN es.type_id = 10 THEN es.id END), 0) AS contracts,
        COALESCE(COUNT(DISTINCT CASE WHEN es.type_id = 11 THEN es.id END), 0) AS rejections,
        COALESCE(COUNT(DISTINCT CASE WHEN es.type_id = 2 THEN es.id END), 0) AS calls,
        COALESCE(COUNT(DISTINCT CASE WHEN es.type_id IN (12,14) THEN es.id END), 0) AS interviews
    FROM vacancies v
    LEFT JOIN early_statuses es ON es.vacancy_id = v.id
        AND es.creation_date >= '2025-03-01 00:00:00'
        AND es.creation_date < '2025-04-01 00:00:00'
    LEFT JOIN resumes r ON r.vacancy_id = v.id
        AND r.sent_at >= '2025-03-01 00:00:00'
        AND r.sent_at < '2025-04-01 00:00:00'
    GROUP BY v.id
)
SELECT *
FROM stats
ORDER BY vacancy_id;
