-- Оновлення лічильників навичок
use vlad;

SET SQL_SAFE_UPDATES = 0;

UPDATE skill_variants sv
JOIN (
    SELECT cs.variant_id, COALESCE(COUNT(DISTINCT cs.candidate_id), 0) AS cnt
    FROM candidate_skills cs
    GROUP BY cs.variant_id
) t ON sv.id = t.variant_id
SET sv.cnt = t.cnt;
