SELECT * FROM public.human_resources

CREATE TABLE Human_Resources(
     employee_id VARCHAR (90),
     first_name VARCHAR(50),
     last_name VARCHAR(50),
     birthdate DATE,
     gender VARCHAR(50),
     race VARCHAR(50),
     department VARCHAR(100),
     jobtitle VARCHAR(100),
     locations VARCHAR(100),
     hire_date DATE,
     location_city VARCHAR(100),
     location_state VARCHAR(100)
);

--Data Cleaning 
-- Add age colulmn
ALTER TABLE human_resources ADD COLUMN age INT

SELECT * FROM public.human_resources

-- Update the age column, By deriving it from birthdate column 
UPDATE human_resources
SET age = DATE_PART('Year',AGE(birthdate))

--To see an overview of the range of employee age
SELECT MIN(age) AS youngest, 
       MAX (age) AS oldest
FROM human_resources


--Question 1 What is the gender breakdown of employees in the company? 
 SELECT gender, Count (*) AS count 
 FROM human_resources
 WHERE age >= 18 
 GROUP BY gender;
 -- The gender distribution of the compant, Male = 11,288, Female = 10,321, Non conforming = 605 

CREATE TABLE Age_distribution AS (
  SELECT gender, Count (*) AS count 
 FROM human_resources
 WHERE age >= 18 
 GROUP BY gender)
 SELECT * FROM age_distribution

CREATE VIEW Age_distribution AS (
  SELECT gender, Count (*) AS count 
 FROM human_resources
 WHERE age >= 18 
 GROUP BY gender)

 
 -- Q2 What is the race/ethnicity breakdown of eomployees in the company 
 SELECT race, Count (*) AS count 
 FROM human_resources
 WHERE age >= 18 
 GROUP BY race
 ORDER BY count(*)DESC
 -- Whites = 6,328, Two or more races = 3,648, Black or African American = 3,619, Asian = 3,562, Hispanic or Latino = 2,501, American indian or Alaska Native= 1,327, Native Hawaiian or other pacific Island= 1,229
 
 -- Q3 What is the age distribution of employees in the company? 
SELECT MIN(age) AS youngest, 
       MAX (age) AS oldest
FROM human_resources
--The oldest employee is 60 and youngest 23
-- Group the age 
SELECT CASE 
           WHEN age >=20 AND age <=24 THEN '20-24'
		    WHEN age >=25 AND age <=34 THEN '25-34'
			  WHEN age >=35 AND age <=44 THEN '35-44'
			    WHEN age >=45 AND age <=54 THEN '45-54'
				  WHEN age >=55 AND age <=64 THEN '55-64'
				  ELSE '65+'
				  END AS age_group, Count(*) AS count 
FROM human_resources 
GROUP BY age_group
ORDER BY age_group
-- 20-24 = 901, 25-34 = 6,004, 35-44 = 6,150, 45-54 = 5,917, 55-64 = 3,242.

--To check gender distribution among the age group
SELECT CASE 
           WHEN age >=20 AND age <=24 THEN '20-24'
		    WHEN age >=25 AND age <=34 THEN '25-34'
			  WHEN age >=35 AND age <=44 THEN '35-44'
			    WHEN age >=45 AND age <=54 THEN '45-54'
				  WHEN age >=55 AND age <=64 THEN '55-64'
				  ELSE '65+'
				  END AS age_group,gender,
				  Count(*) AS count 
FROM human_resources 
GROUP BY age_group, gender
ORDER BY age_group, gender
--

--Q4 How many employees work at headquaters versus remote locations? 
SELECT Locations, Count (*) AS count
FROM human_resources
GROUP BY locations
-- Headquaters = 16,715 while Remote = 5,499

-- Q5 How does the gender distribution vary across departments and job tittles
SELECT department, gender, COUNT(*) AS count 
FROM human_resources
GROUP BY department, gender 
ORDER BY department

--Q6 What is the distribution of job tilles across the company
SELECT jobtitle, COUNT(*) AS count
FROM human_resources
GROUP BY jobtitle
ORDER BY jobtitle DESC


 -- Q7 What is the distribution of employees across locations by city and state? 
SELECT location_state, COUNT (*) AS count
FROM human_resources
GROUP BY Location_state
ORDER BY COUNT DESC

--Q8 How has the number of employee hires changed over the years?
SELECT EXTRACT(YEAR FROM hire_date) AS hire_year,
COUNT(*) AS hires
FROM human_resources
GROUP BY hire_year
ORDER BY hire_year;

SELECT 
    EXTRACT(YEAR FROM hire_date) AS hire_year,
    department,
    COUNT(employee_id) AS total_hires
FROM human_resources
GROUP BY hire_year, department
ORDER BY hire_year;

--CARDS
--Total Employees 
SELECT COUNT(employee_id) AS Total_Employee
FROM human_resources
-- A total of 22,214

--AVG Age 
SELECT AVG(DATE_PART('Year',AGE(birthdate))) AS avg_age
FROM human_resources
-- Average age 41

--Total Departments
SELECT COUNT (DISTINCT department) AS total_department
FROM human_resources
--13 different departs 

--Largest department 
SELECT department, Count (*) AS count 
FROM human_resources 
GROUP BY department 
ORDER BY count DESC
LIMIT 1
-- Engineering has the highest employees with 6,686 employees 