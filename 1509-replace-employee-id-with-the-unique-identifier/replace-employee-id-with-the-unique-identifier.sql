/* Write your T-SQL query statement below */
select e2.unique_id, e.name from EmployeeUNI e2 right join Employees e on e.id = e2.id