/* Write your T-SQL query statement below */
select t1.id from weather t1 join weather t2 
on datediff(day, t2.recordDate, t1.recordDate) = 1
where t1.temperature > t2.temperature