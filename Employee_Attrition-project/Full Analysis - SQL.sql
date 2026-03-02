#DATA CLEANING
create table Employeeattrition
like employee_attrition1;

insert into Employeeattrition
select * from employee_attrition1;

select * from employee_attrition1;

alter table employee_attrition1
drop column Bonus, 
drop column TrainingHours,
drop column absences,
drop column EmployeeEngagementScore,
drop column TimeToFillPosition,
drop column RecruitmentCost;

alter table employee_attrition1
rename column supervisorid to Employee_id;

alter table employee_attrition1
rename column SupervisorName to Employee_name;

alter table employee_attrition1
rename column Supervisorlevel to Employee_Role;

alter table employee_attrition
rename column supervisorid to Employee_id;

alter table employee_attrition
rename column SupervisorName to Employee_name;

alter table employee_attrition1
rename column ï»¿EmployeeID to No_of_Employee;

select * from employee_attrition1;

with duplicate_cte as
(
	select*,
	row_number() over(partition by DateOfHire, DateOfBirth, Gender, Department, JobTitle, EmploymentStatus, Employee_Id, Employee_name, Employee_Role, ProjectsAssigned, ProjectsCompleted, PerformanceRating, Salary, YearsAtCompany, YearsInCurrentRole, OvertimeHours, HireSource, TerminationDate, ReasonForLeaving, LastPromotionDate, SeniorLeader, TeamSize, PromotionCount, WorkFromHomeDays, PerformanceImprovementPlan, YearsSinceLastTraining, JobSatisfactionScore, RetentionRisk, DiversityCategory, SkillsAssessmentScore, InternalPromotion, WorkHoursPerWeek, StressLevelScore) as ROW_ID
	from employee_attrition1
)
select * from duplicate_cte
where ROW_ID > 1;

select employee_name, trim(employee_name)
from employee_attrition1;

select * from employee_attrition1;

SET SQL_SAFE_UPDATES = 0;

update employee_attrition1
set TerminationDate = null
where TerminationDate = '';

update employee_attrition1
set ReasonForLeaving = null
where ReasonForLeaving = '';

update employee_attrition1
set LastPromotionDate = null
where LastPromotionDate = '';

SELECT
  SUM(CASE WHEN DateOfHire IS NULL THEN 1 ELSE 0 END) AS DateOfHire_nulls,
  SUM(CASE WHEN DateOfBirth IS NULL THEN 1 ELSE 0 END) AS DateOfBirth_nulls,
  SUM(CASE WHEN Gender IS NULL THEN 1 ELSE 0 END) AS Gender_nulls,
  SUM(CASE WHEN Department IS NULL THEN 1 ELSE 0 END) AS Department_nulls,
  SUM(CASE WHEN JobTitle IS NULL THEN 1 ELSE 0 END) AS JobTitle_nulls,
  SUM(CASE WHEN EmploymentStatus IS NULL THEN 1 ELSE 0 END) AS EmploymentStatus_nulls,
  SUM(CASE WHEN Employee_Id IS NULL THEN 1 ELSE 0 END) AS Employee_Id_nulls,
  SUM(CASE WHEN Employee_name IS NULL THEN 1 ELSE 0 END) AS Employee_name_nulls,
  SUM(CASE WHEN Employee_Role IS NULL THEN 1 ELSE 0 END) AS Employee_Role_nulls,
  SUM(CASE WHEN ProjectsAssigned IS NULL THEN 1 ELSE 0 END) AS ProjectsAssigned_nulls,
  SUM(CASE WHEN ProjectsCompleted IS NULL THEN 1 ELSE 0 END) AS ProjectsCompleted_nulls,
  SUM(CASE WHEN PerformanceRating IS NULL THEN 1 ELSE 0 END) AS PerformanceRating_nulls,
  SUM(CASE WHEN Salary IS NULL THEN 1 ELSE 0 END) AS Salary_nulls,
  SUM(CASE WHEN YearsAtCompany IS NULL THEN 1 ELSE 0 END) AS YearsAtCompany_nulls,
  SUM(CASE WHEN YearsInCurrentRole IS NULL THEN 1 ELSE 0 END) AS YearsInCurrentRole_nulls,
  SUM(CASE WHEN OvertimeHours IS NULL THEN 1 ELSE 0 END) AS OvertimeHours_nulls,
  SUM(CASE WHEN HireSource IS NULL THEN 1 ELSE 0 END) AS HireSource_nulls,
  SUM(CASE WHEN TerminationDate IS NULL THEN 1 ELSE 0 END) AS TerminationDate_nulls,
  SUM(CASE WHEN ReasonForLeaving IS NULL THEN 1 ELSE 0 END) AS ReasonForLeaving_nulls,
  SUM(CASE WHEN LastPromotionDate IS NULL THEN 1 ELSE 0 END) AS LastPromotionDate_nulls,
  SUM(CASE WHEN SeniorLeader IS NULL THEN 1 ELSE 0 END) AS SeniorLeader_nulls,
  SUM(CASE WHEN TeamSize IS NULL THEN 1 ELSE 0 END) AS TeamSize_nulls,
  SUM(CASE WHEN PromotionCount IS NULL THEN 1 ELSE 0 END) AS PromotionCount_nulls,
  SUM(CASE WHEN WorkFromHomeDays IS NULL THEN 1 ELSE 0 END) AS WorkFromHomeDays_nulls,
  SUM(CASE WHEN PerformanceImprovementPlan IS NULL THEN 1 ELSE 0 END) AS PerformanceImprovementPlan_nulls,
  SUM(CASE WHEN YearsSinceLastTraining IS NULL THEN 1 ELSE 0 END) AS YearsSinceLastTraining_nulls,
  SUM(CASE WHEN JobSatisfactionScore IS NULL THEN 1 ELSE 0 END) AS JobSatisfactionScore_nulls,
  SUM(CASE WHEN RetentionRisk IS NULL THEN 1 ELSE 0 END) AS RetentionRisk_nulls,
  SUM(CASE WHEN DiversityCategory IS NULL THEN 1 ELSE 0 END) AS DiversityCategory_nulls,
  SUM(CASE WHEN SkillsAssessmentScore IS NULL THEN 1 ELSE 0 END) AS SkillsAssessmentScore_nulls,
  SUM(CASE WHEN InternalPromotion IS NULL THEN 1 ELSE 0 END) AS InternalPromotion_nulls,
  SUM(CASE WHEN WorkHoursPerWeek IS NULL THEN 1 ELSE 0 END) AS WorkHoursPerWeek_nulls,
  SUM(CASE WHEN StressLevelScore IS NULL THEN 1 ELSE 0 END) AS StressLevelScore_nulls
FROM employee_attrition1;

select * from employee_attrition1;

select distinct employee_role from employee_attrition1;

update employee_attrition1
set DateOfHire = str_to_date(DateOfHire, '%d-%m-%Y');

update employee_attrition1
set TerminationDate = str_to_date(TerminationDate, '%d-%m-%Y');

#EDA - EXPLORATORY DATA ANALYSIS

#From this you can see how many employees are active, terminated and on leave
Select EmploymentStatus, count(*) as count
from employee_attrition1
group by EmploymentStatus;

#comparison of how many employees are hired and terminated in an year
select year(DateOfHire) as Hiredyear, year(TerminationDate) as Terminatedyear, count(*) as coun
from employee_attrition1
where employmentstatus = 'terminated'
group by hiredyear,terminatedyear
order by Hiredyear,terminatedyear;


#MOST no of head counts in department 
select department, count(*) as count
from employee_attrition1
group by Department
order by count desc;

#this shows the count of currently active employees in their department
select department, count(*) as count
from employee_attrition1
where employmentstatus = 'active'
group by department;

#this is the department count of terminated employees 
select department, count(*) as count
from employee_attrition1
where employmentstatus = 'terminated'
group by department
order by count desc;


#salary distributions of the employees who are terminated across departments
select department, round(avg(salary), 2) as avg_salary, round(min(salary)) as min_salary, round(max(salary)) as max_salary
from employee_attrition1
where EmploymentStatus = 'terminated'
group by Department
order by Department desc;

#comparison of salary distributions between the terminated and active employees across departments
select department, round(avg(salary), 2) as avg_salary, round(min(salary)) as min_salary, round(max(salary)) as max_salary
from employee_attrition1
where EmploymentStatus in ('active', 'terminated')
group by Department, EmploymentStatus
order by Department, EmploymentStatus;

#this shows the no of employees earns in this salary range
select floor(salary / 10000) * 10000 as salary_ranges, count(*) as count
from employee_attrition1
group by salary_ranges
order by salary_ranges;


#this shows the employees of role based performance in their current status
select employee_role, employmentstatus, avg(performancerating) as avg_rating, count(*) as count
from employee_attrition1
group by employee_role, employmentstatus
order by employee_role, employmentstatus desc;

#no of genders
select gender, count(*) as count
from employee_attrition1
group by gender;

#no of employees attrition by genders
select gender, employmentstatus, count(*) as count
from employee_attrition1
where EmploymentStatus = 'terminated'
group by gender;

#comparison of employee status in genders
select gender, employmentstatus, count(*) as count
from employee_attrition1
group by gender, employmentstatus
order by gender, employmentstatus;

#department wise the genders count who are resigned or terminated
select department, gender, count(*) as count
from employee_attrition1
where EmploymentStatus = 'terminated'
group by department, gender
order by Department;


#Attrition rate of employees gender and their department
select department, gender, count(*) as count, sum(case when EmploymentStatus = 'terminated' then 1 else 0 end) terminated_count, 
round(sum(case when EmploymentStatus = 'terminated' then 1 else 0 end) /count(*) * 100, 2) terminated_rate
from employee_attrition1 
group by department, gender
order by department, gender;

#avg salary exited vs retained employees
select
case 
	when EmploymentStatus = 'active' then 'retained'
    else 'exited'
end as 	status_employee,
round(avg(salary), 2) as avg_salary
from employee_attrition1
group by status_employee;

