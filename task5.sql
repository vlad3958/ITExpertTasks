-- Нагадування на сьогодні
use vlad;

select r.id as reminder_id, remdate, candidate_id, full_name, COALESCE(r.note, '') AS note
from reminders r
join candidates c on c.id = r.candidate_id
JOIN access ac ON ac.entity_type = 'reminder' 
                 AND ac.entity_id = r.id 
                 AND ac.hr_id = 1 
                 AND ac.right_code = 'Read'
where remdate >= CURDATE()
  AND remdate < CURDATE() + INTERVAL 1 DAY
  order by remdate