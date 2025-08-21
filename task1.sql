-- Ліди без подальших дій

use vlad;

select es.user_uid AS candidate_id, c.full_name, c.linkedin_url, es.vacancy_id, v.title as vacancy_title, 
es.creation_date, es.comment_text, 
COALESCE(c.is_friend, 0) AS is_friend, 
COALESCE(c.is_pro, 0) AS is_pro
from early_statuses es
join vacancies v on  es.vacancy_id = v.id
join candidates c on c.id = es.user_uid
JOIN access ac_c ON ac_c.entity_type = 'candidate' 
                 AND ac_c.entity_id = c.id 
                 AND ac_c.hr_id = 1 
                 AND ac_c.right_code = 'Read'
JOIN access ac_v ON ac_v.entity_type = 'vacancy' 
                 AND ac_v.entity_id = v.id 
                 AND ac_v.hr_id = 1 
                 AND ac_v.right_code = 'Read'
where es.type_id = 1
AND es.creation_date BETWEEN '2025-01-01' AND '2025-03-20'
	AND NOT EXISTS (
        SELECT 1 
        FROM early_statuses es2
        WHERE es2.user_uid = es.user_uid
          AND es2.vacancy_id = es.vacancy_id
          AND es2.creation_date > es.creation_date
    )
    AND NOT EXISTS (
        SELECT 1 
        FROM resumes r
        WHERE r.candidate_id = es.user_uid
          AND r.vacancy_id = es.vacancy_id
          AND r.sent_at IS NOT NULL
    )
order by creation_date asc;

