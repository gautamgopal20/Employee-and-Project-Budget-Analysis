with project_status as(
SELECT project_id, project_name, project_budget, 'upcoming' as status
FROM [upcoming projects]

UNION ALL

SELECT project_id, project_name, project_budget, 'Completed' as status
FROM dbo.completed_projects)





SELECT e.employee_id, e.first_name, e.last_name, e.job_title, e.salary, d.department_name, pa.project_id, p.project_name, p.status from employees e
left join departments d
on e.Department_id = d.Department_id
join project_assignments pa
on pa.employee_id = e.employee_id
join project_status p
on p.project_id = pa.project_id

