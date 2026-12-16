  select e.employee_id , e.name , count(p.reports_to) as reports_count , round(avg(p.age)) as average_age
  from Employees e

  join Employees p 

  on e.employee_id = p.reports_to

  group by e.employee_id

  order by e.employee_id





  


