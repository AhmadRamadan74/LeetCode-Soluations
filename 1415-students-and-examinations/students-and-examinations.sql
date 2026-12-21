# Write your MySQL query statement below

select s.student_id, s.student_name, j.subject_name, count(e.subject_name) as attended_exams
from students s cross join
subjects j left join Examinations e on e.student_id = s.student_id and 
j.subject_name = e.subject_name 
group by s.student_id, s.student_name, j.subject_name
order by s.student_id, j.subject_name
