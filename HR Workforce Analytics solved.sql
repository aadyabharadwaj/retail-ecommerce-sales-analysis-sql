use HR_analytics
SELECT * FROM human_resources
SELECT COUNT(*) AS total_records FROM human_resources;
SELECT * FROM human_resources LIMIT 5;

SELECT id, COUNT(*) AS count FROM human_resources GROUP BY id HAVING COUNT(*) > 1

SELECT 
    SUM(CASE WHEN id IS NULL THEN 1 ELSE 0 END) AS id_nulls,
    SUM(CASE WHEN first_name IS NULL THEN 1 ELSE 0 END) AS first_name_nulls,
    SUM(CASE WHEN last_name IS NULL THEN 1 ELSE 0 END) AS last_name_nulls,
    SUM(CASE WHEN birthdate IS NULL THEN 1 ELSE 0 END) AS birthdate_nulls,
    SUM(CASE WHEN gender IS NULL THEN 1 ELSE 0 END) AS gender_nulls,
    SUM(CASE WHEN race IS NULL THEN 1 ELSE 0 END) AS race_nulls,
    SUM(CASE WHEN department IS NULL THEN 1 ELSE 0 END) AS department_nulls,
    SUM(CASE WHEN jobtitle IS NULL THEN 1 ELSE 0 END) AS jobtitle_nulls,
    SUM(CASE WHEN location IS NULL THEN 1 ELSE 0 END) AS location_nulls,
    SUM(CASE WHEN hire_date IS NULL THEN 1 ELSE 0 END) AS hire_date_nulls,
    SUM(CASE WHEN termdate IS NULL THEN 1 ELSE 0 END) AS termdate_nulls,
    SUM(CASE WHEN location_city IS NULL THEN 1 ELSE 0 END) AS location_city_nulls,
    SUM(CASE WHEN location_state IS NULL THEN 1 ELSE 0 END) AS location_state_nulls
FROM human_resources;

ALTER TABLE human_resources ALTER COLUMN birthdate DATE;
ALTER TABLE human_resources ALTER COLUMN hire_date DATE;

UPDATE human_resources SET termdate = NULL
WHERE termdate = '' OR termdate IS NULL OR termdate = '0000-00-00'

ALTER TABLE human_resources ADD full_name VARCHAR(100);
UPDATE human_resources
SET full_name = CONCAT(first_name, ' ', last_name)

 
ALTER TABLE human_resources ADD employee_status VARCHAR(20);

UPDATE human_resources
SET employee_status = CASE 
    WHEN termdate IS NOT NULL THEN 'Terminated'
    ELSE 'Active'
END;



ALTER TABLE human_resources ADD age INT;
UPDATE human_resources
SET age = DATEDIFF(YEAR, birthdate, GETDATE())
         - CASE WHEN MONTH(birthdate) > MONTH(GETDATE()) 
                OR (MONTH(birthdate) = MONTH(GETDATE()) AND DAY(birthdate) > DAY(GETDATE()))
                THEN 1 ELSE 0 END;


ALTER TABLE human_resources ADD age_group VARCHAR(10);
UPDATE human_resources
SET age_group = CASE 
    WHEN age BETWEEN 18 AND 25 THEN '18-25'
    WHEN age BETWEEN 26 AND 35 THEN '26-35'
    WHEN age BETWEEN 36 AND 45 THEN '36-45'
    WHEN age BETWEEN 46 AND 55 THEN '46-55'
    WHEN age >= 56 THEN '56+'
    ELSE 'Unknown'
END;



ALTER TABLE human_resources ADD  tenure_years INT;
ALTER TABLE human_resources ADD tenure_months INT;
UPDATE human_resources
SET tenure_years = DATEDIFF(YEAR, hire_date, GETDATE()) 
                  - CASE WHEN MONTH(hire_date) > MONTH(GETDATE()) 
                         OR (MONTH(hire_date) = MONTH(GETDATE()) AND DAY(hire_date) > DAY(GETDATE()))
                         THEN 1 ELSE 0 END,
    tenure_months = DATEDIFF(MONTH, hire_date, GETDATE()) % 12;


SELECT id, full_name, age, age_group, tenure_years, tenure_months, 
       employee_status, department
FROM human_resources
ORDER BY id desc
OFFSET 0 ROWS FETCH NEXT 10 ROWS ONLY;

SELECT COUNT(*) AS total_employees FROM human_resources;

SELECT COUNT(*) AS active_employees 
FROM human_resources 
WHERE employee_status = 'Active';


SELECT COUNT(*) AS terminated_employees 
FROM human_resources 
WHERE employee_status = 'Terminated';



SELECT 
    ROUND(COUNT(CASE WHEN employee_status = 'Terminated' THEN 1 END) * 100.0 / COUNT(*), 2) AS attrition_rate_percent
FROM human_resources;

SELECT ROUND(AVG(age), 2) AS avg_employee_age FROM human_resources;

SELECT full_name, age, birthdate FROM human_resources ORDER BY age ASC 
OFFSET 0 ROWS FETCH NEXT 1 ROWS ONLY;

SELECT full_name, age, birthdate 
FROM human_resources 
ORDER BY age DESC 
OFFSET 0 ROWS FETCH NEXT 1 ROWS ONLY;

SELECT ROUND(AVG(tenure_years + tenure_months/12.0), 2) AS avg_tenure_years 
FROM human_resources


SELECT department, COUNT(*) AS employee_count
FROM human_resources
GROUP BY department
ORDER BY employee_count DESC


SELECT department, COUNT(*) AS employee_count
FROM human_resources
GROUP BY department
ORDER BY employee_count DESC
OFFSET 0 ROWS FETCH NEXT 1 ROWS ONLY;

SELECT department, COUNT(*) AS employee_count
FROM human_resources
GROUP BY department
ORDER BY employee_count DESC
OFFSET 0 ROWS FETCH NEXT 1 ROWS ONLY;


SELECT department, COUNT(*) AS employee_count
FROM human_resources
GROUP BY department
ORDER BY employee_count ASC
OFFSET 0 ROWS FETCH NEXT 1 ROWS ONLY;

SELECT department, ROUND(AVG(CAST(age AS FLOAT)), 2) AS avg_age
FROM human_resources
GROUP BY department
ORDER BY avg_age DESC;

SELECT department, ROUND(AVG(tenure_years + tenure_months/12.0), 2) AS avg_tenure
FROM human_resources
GROUP BY department
ORDER BY avg_tenure DESC;


SELECT 
    department,
    COUNT(*) AS total_employees,
    COUNT(CASE WHEN employee_status = 'Terminated' THEN 1 END) AS terminated_employees,
    ROUND(CAST(COUNT(CASE WHEN employee_status = 'Terminated' THEN 1 END) AS FLOAT) * 100.0 / COUNT(*), 2) AS attrition_rate_percent
FROM human_resources
GROUP BY department
ORDER BY attrition_rate_percent DESC;


SELECT 
    department,
    COUNT(*) AS total_employees,
    COUNT(CASE WHEN employee_status = 'Terminated' THEN 1 END) AS terminated_employees
FROM human_resources
GROUP BY department
HAVING COUNT(CASE WHEN employee_status = 'Terminated' THEN 1 END) = 0
ORDER BY department;


SELECT 
    department,
    COUNT(*) AS employee_count
FROM human_resources
GROUP BY department
HAVING COUNT(*) > 100
ORDER BY employee_count DESC;

---Module 5


SELECT 
    gender,
    COUNT(*) AS count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM human_resources), 2) AS percentage
FROM human_resources
GROUP BY gender
ORDER BY count DESC


SELECT 
    race,
    COUNT(*) AS count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM human_resources), 2) AS percentage
FROM human_resources
GROUP BY race
ORDER BY count DESC;

SELECT 
    department,
    gender,
    COUNT(*) AS count
FROM human_resources
GROUP BY department, gender
ORDER BY department, count DESC;


SELECT 
    department,
    race,
    COUNT(*) AS count
FROM human_resources
GROUP BY department, race
ORDER BY department, count DESC;

SELECT TOP 1 
    department,
    COUNT(DISTINCT race) AS diversity_score,
    COUNT(*) AS total_employees
FROM human_resources
GROUP BY department
ORDER BY diversity_score DESC;


SELECT 
    gender,
    COUNT(*) AS hired_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM human_resources), 2) AS hiring_percentage
FROM human_resources
GROUP BY gender;


SELECT 
    gender,
    COUNT(*) AS hired_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM human_resources), 2) AS hiring_percentage
FROM human_resources
GROUP BY gender;


SELECT 
    department,
    SUM(CASE WHEN gender = 'Male' THEN 1 ELSE 0 END) AS male_count,
    SUM(CASE WHEN gender = 'Female' THEN 1 ELSE 0 END) AS female_count,
    COUNT(*) AS total_employees,
    ROUND(SUM(CASE WHEN gender = 'Male' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS male_percentage
FROM human_resources
GROUP BY department
ORDER BY department;



---module 6

SELECT 
    YEAR(hire_date) AS hire_year,
    COUNT(*) AS employees_hired
FROM human_resources
GROUP BY YEAR(hire_date)
ORDER BY hire_year;

SELECT 
    FORMAT(hire_date, 'yyyy-MM') AS hire_month,
    COUNT(*) AS employees_hired
FROM human_resources
GROUP BY FORMAT(hire_date, 'yyyy-MM')
ORDER BY hire_month;


SELECT 
    YEAR(hire_date) AS hire_year,
    CONCAT('Q', DATEPART(QUARTER, hire_date)) AS quarter,
    COUNT(*) AS employees_hired
FROM human_resources
GROUP BY YEAR(hire_date), DATEPART(QUARTER, hire_date)
ORDER BY hire_year, quarter;


SELECT TOP 1 
    YEAR(hire_date) AS hire_year,
    COUNT(*) AS employees_hired
FROM human_resources
GROUP BY YEAR(hire_date)
ORDER BY employees_hired DESC;


SELECT TOP 1 
    YEAR(hire_date) AS hire_year,
    COUNT(*) AS employees_hired
FROM human_resources
GROUP BY YEAR(hire_date)
ORDER BY employees_hired ASC;

SELECT 
    MONTH(hire_date) AS month,
    COUNT(*) AS total_hired,
    ROUND(AVG(CAST(COUNT(*) AS FLOAT)) OVER (), 2) AS avg_hiring
FROM human_resources
GROUP BY MONTH(hire_date)
ORDER BY month;


 

 ---module 7
 UPDATE human_resources
SET termdate = NULL
WHERE termdate = '' OR termdate IS NULL OR termdate = '0000-00-00';



SELECT 
    YEAR(TRY_CAST(termdate AS DATE)) AS termination_year,
    COUNT(*) AS employees_left
FROM human_resources
WHERE termdate IS NOT NULL 
  AND TRY_CAST(termdate AS DATE) IS NOT NULL
GROUP BY YEAR(TRY_CAST(termdate AS DATE))
ORDER BY termination_year;


SELECT 
    FORMAT(TRY_CAST(termdate AS DATE), 'yyyy-MM') AS termination_month,
    COUNT(*) AS employees_left
FROM human_resources
WHERE termdate IS NOT NULL 
  AND TRY_CAST(termdate AS DATE) IS NOT NULL
GROUP BY FORMAT(TRY_CAST(termdate AS DATE), 'yyyy-MM')
ORDER BY termination_month;


select * from human_resources
SELECT 
    department,
    COUNT(*) AS employees_left
FROM human_resources
WHERE termdate IS NOT NULL
GROUP BY department
ORDER BY employees_left DESC;


SELECT 
    location_city,
    COUNT(*) AS employees_left
FROM human_resources
WHERE termdate IS NOT NULL
GROUP BY location_city
ORDER BY employees_left DESC;



SELECT 
    location_state,
    COUNT(*) AS employees_left
FROM human_resources
WHERE termdate IS NOT NULL
GROUP BY location_state
ORDER BY employees_left DESC;


SELECT 
    ROUND(AVG(CAST(DATEDIFF(YEAR, hire_date, TRY_CAST(termdate AS DATE)) AS FLOAT)), 2) AS avg_tenure_before_leaving
FROM human_resources
WHERE termdate IS NOT NULL 
  AND TRY_CAST(termdate AS DATE) IS NOT NULL;



SELECT TOP 10 
    department,
    COUNT(*) AS terminated_count,
    ROUND(CAST(COUNT(*) AS FLOAT) * 100.0 / (SELECT COUNT(*) FROM human_resources WHERE employee_status = 'Terminated'), 2) AS attrition_percentage
FROM human_resources
WHERE termdate IS NOT NULL
GROUP BY department
ORDER BY terminated_count DESC;




---module 8 


SELECT 
    location_city,
    COUNT(*) AS employee_count
FROM human_resources
GROUP BY location_city
ORDER BY employee_count DESC;


SELECT 
    location_state,
    COUNT(*) AS employee_count
FROM human_resources
GROUP BY location_state
ORDER BY employee_count DESC;


SELECT 
    location,
    COUNT(*) AS employee_count
FROM human_resources
GROUP BY location
ORDER BY employee_count DESC;



SELECT TOP 1 
    location_city,
    COUNT(*) AS employee_count
FROM human_resources
GROUP BY location_city
ORDER BY employee_count DESC;


SELECT TOP 1 
    location_state,
    COUNT(*) AS employee_count
FROM human_resources
GROUP BY location_state
ORDER BY employee_count DESC;



SELECT 
    location,
    COUNT(*) AS employee_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM human_resources), 2) AS percentage
FROM human_resources
GROUP BY location;


SELECT 
    jobtitle,
    COUNT(*) AS employee_count
FROM human_resources
GROUP BY jobtitle
ORDER BY employee_count DESC;


SELECT TOP 10 
    jobtitle,
    COUNT(*) AS employee_count
FROM human_resources
GROUP BY jobtitle
ORDER BY employee_count DESC;


SELECT TOP 10 
    jobtitle,
    COUNT(*) AS employee_count
FROM human_resources
GROUP BY jobtitle
ORDER BY employee_count ASC;



SELECT 
    jobtitle,
    ROUND(AVG(age), 2) AS avg_age,
    COUNT(*) AS employee_count
FROM human_resources
GROUP BY jobtitle
ORDER BY avg_age DESC;

SELECT 
    jobtitle,
    ROUND(AVG(tenure_years + tenure_months/12.0), 2) AS avg_tenure,
    COUNT(*) AS employee_count
FROM human_resources
GROUP BY jobtitle
ORDER BY avg_tenure DESC;



SELECT TOP 10 
    jobtitle,
    COUNT(*) AS terminated_count,
    ROUND(CAST(COUNT(*) AS FLOAT) * 100.0 / (SELECT COUNT(*) FROM human_resources WHERE termdate IS NOT NULL), 2) AS attrition_percentage
FROM human_resources
WHERE termdate IS NOT NULL
GROUP BY jobtitle
ORDER BY terminated_count DESC;



SELECT 
    department,
    COUNT(*) AS employee_count,
    RANK() OVER (ORDER BY COUNT(*) DESC) AS dept_rank
FROM human_resources
GROUP BY department;


SELECT 
    jobtitle,
    COUNT(*) AS employee_count,
    DENSE_RANK() OVER (ORDER BY COUNT(*) DESC) AS jobtitle_rank
FROM human_resources
GROUP BY jobtitle;


WITH hiring_summary AS (
    SELECT 
        department,
        COUNT(*) AS hired_count,
        RANK() OVER (ORDER BY COUNT(*) DESC) AS hiring_rank
    FROM human_resources
    GROUP BY department
)
SELECT * FROM hiring_summary
WHERE hiring_rank <= 3;


SELECT 
    full_name,
    age,
    department,
    jobtitle,
    ROW_NUMBER() OVER (ORDER BY age DESC) AS age_rank
FROM human_resources
WHERE employee_status = 'Active'
LIMIT 5;


SELECT TOP 5 
    full_name,
    age,
    department,
    jobtitle,
    ROW_NUMBER() OVER (ORDER BY age DESC) AS age_rank
FROM human_resources
WHERE employee_status = 'Active';

SELECT TOP 5 
    full_name,
    age,
    department,
    jobtitle,
    ROW_NUMBER() OVER (ORDER BY age ASC) AS age_rank
FROM human_resources
WHERE employee_status = 'Active';



WITH dept_age_ranked AS (
    SELECT 
        department,
        full_name,
        age,
        jobtitle,
        ROW_NUMBER() OVER (PARTITION BY department ORDER BY age DESC) AS age_rank
    FROM human_resources
)
SELECT * FROM dept_age_ranked
WHERE age_rank = 1;



WITH dept_tenure_ranked AS (
    SELECT 
        department,
        full_name,
        tenure_years,
        jobtitle,
        hire_date,
        ROW_NUMBER() OVER (PARTITION BY department ORDER BY tenure_years DESC, tenure_months DESC) AS tenure_rank
    FROM human_resources
    WHERE employee_status = 'Active'
)
SELECT * FROM dept_tenure_ranked
WHERE tenure_rank = 1;




WITH monthly_hiring AS (
    SELECT 
        FORMAT(hire_date, 'yyyy-MM') AS hire_month,
        COUNT(*) AS monthly_hires
    FROM human_resources
    GROUP BY FORMAT(hire_date, 'yyyy-MM')
)SELECT 
    hire_month,
    monthly_hires,
    ROUND(AVG(CAST(monthly_hires AS FLOAT)) OVER (ORDER BY hire_month ROWS BETWEEN 2 PRECEDING AND CURRENT ROW), 2) AS moving_avg_3m
FROM monthly_hiring
ORDER BY hire_month;


---module 11

WITH dept_avg_tenure AS (    SELECT 
        department,
        ROUND(AVG(tenure_years + tenure_months/12.0), 2) AS avg_tenure
    FROM human_resources
    GROUP BY department
)SELECT 
    e.id,
    e.full_name,
    e.department,
    ROUND(e.tenure_years + e.tenure_months/12.0, 2) AS employee_tenure,
    d.avg_tenure
FROM human_resources e
JOIN dept_avg_tenure d ON e.department = d.department
WHERE (e.tenure_years + e.tenure_months/12.0) > d.avg_tenure
ORDER BY e.department, e.tenure_years DESC;


WITH company_attrition AS (     SELECT 
        ROUND(COUNT(CASE WHEN termdate IS NOT NULL THEN 1 END) * 100.0 / COUNT(*), 2) AS company_attrition_rate
    FROM human_resources
),
dept_attrition AS (     SELECT 
        department,
        ROUND(COUNT(CASE WHEN termdate IS NOT NULL THEN 1 END) * 100.0 / COUNT(*), 2) AS dept_attrition_rate
    FROM human_resources
    GROUP BY department
) SELECT 
    d.department,
    d.dept_attrition_rate,
    c.company_attrition_rate,
    (d.dept_attrition_rate - c.company_attrition_rate) AS difference
FROM dept_attrition d
CROSS JOIN company_attrition c
WHERE d.dept_attrition_rate > c.company_attrition_rate
ORDER BY difference DESC;




WITH dept_avg_hire_date AS (     SELECT 
        department,
        ROUND(AVG(YEAR(hire_date))) AS avg_hire_year
    FROM human_resources
    GROUP BY department
)SELECT 
    e.id,
    e.full_name,
    e.department,
    YEAR(e.hire_date) AS hire_year,
    d.avg_hire_year
FROM human_resources e
JOIN dept_avg_hire_date d ON e.department = d.department
WHERE YEAR(e.hire_date) < d.avg_hire_year
ORDER BY e.department, e.hire_date;





WITH dept_diversity AS (     SELECT 
        department,
        COUNT(DISTINCT race) AS diversity_score,
        COUNT(*) AS total_employees
    FROM human_resources
    GROUP BY department
),
avg_diversity AS (    SELECT AVG(diversity_score) AS avg_diversity_score
    FROM dept_diversity
)SELECT 
    d.department,
    d.diversity_score,
    d.total_employees,
    a.avg_diversity_score
FROM dept_diversity d
CROSS JOIN avg_diversity a
WHERE d.diversity_score > a.avg_diversity_score
ORDER BY d.diversity_score DESC;

WITH yearly_city_hiring AS (     SELECT 
        YEAR(hire_date) AS hire_year,
        location_city,
        COUNT(*) AS hires,
        ROW_NUMBER() OVER (PARTITION BY YEAR(hire_date) ORDER BY COUNT(*) DESC) AS city_rank
    FROM human_resources
    GROUP BY YEAR(hire_date), location_city
)SELECT 
    hire_year,
    location_city,
    hires
FROM yearly_city_hiring
WHERE city_rank = 1
ORDER BY hire_year;




---Module 12
SELECT 
    department,
    COUNT(*) AS current_employees,
    COUNT(CASE WHEN termdate IS NOT NULL THEN 1 END) AS employees_left,
    ROUND(COUNT(CASE WHEN termdate IS NOT NULL THEN 1 END) * 100.0 / COUNT(*), 2) AS attrition_rate
FROM human_resources
GROUP BY department
ORDER BY attrition_rate DESC;

SELECT 
    'Gender Distribution' AS metric,
    gender AS category,
    COUNT(*) AS count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM human_resources), 2) AS percentage
FROM human_resources
GROUP BY gender
UNION ALL
SELECT 
    'Diversity by Department',
    department,
    COUNT(DISTINCT race),
    ROUND(COUNT(DISTINCT race) * 100.0 / (SELECT COUNT(DISTINCT race) FROM human_resources), 2)
FROM human_resources
GROUP BY department
ORDER BY metric, count DESC;


SELECT 
    DATE_FORMAT(hire_date, '%m') AS month_number,
    DATE_FORMAT(hire_date, '%M') AS month_name,
    COUNT(*) AS total_hired,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM human_resources), 2) AS hiring_percentage
FROM human_resources
GROUP BY DATE_FORMAT(hire_date, '%m'), DATE_FORMAT(hire_date, '%M')
ORDER BY total_hired DESC;



SELECT 
    location_state,
    location_city,
    location,
    COUNT(*) AS employee_count,
    COUNT(CASE WHEN location = 'Remote' THEN 1 END) AS remote_employees,
    COUNT(CASE WHEN location = 'Headquarters' THEN 1 END) AS hq_employees
FROM human_resources
GROUP BY location_state, location_city, location
ORDER BY location_state, employee_count DESC;


SELECT 
    id,
    full_name,
    department,
    jobtitle,
    tenure_years,
    hire_date,
    employee_status
FROM human_resources
WHERE tenure_years > 15 
  AND employee_status = 'Active'
ORDER BY tenure_years DESC;










----FINAL CAPSTONE PROJECT
-- Question 1: How many employees are currently active?
SELECT 'Question 1: Active Employees' AS question,
       COUNT(*) AS answer
FROM human_resources
WHERE employee_status = 'Active';

-- Question 2: What is the company's overall attrition rate?
SELECT 'Question 2: Overall Attrition Rate (%)' AS question,
       ROUND(CAST(COUNT(CASE WHEN employee_status = 'Terminated' THEN 1 END) AS FLOAT) * 100.0 / COUNT(*), 2) AS answer
FROM human_resources;

-- Question 3: Which department has the highest attrition?
SELECT TOP 1 'Question 3: Dept with Highest Attrition' AS question,
       department AS answer
FROM human_resources
GROUP BY department
ORDER BY ROUND(CAST(COUNT(CASE WHEN employee_status = 'Terminated' THEN 1 END) AS FLOAT) * 100.0 / COUNT(*), 2) DESC;

-- Question 4: Which state has the largest workforce?
SELECT TOP 1 'Question 4: State with Largest Workforce' AS question,
       location_state AS answer
FROM human_resources
GROUP BY location_state
ORDER BY COUNT(*) DESC;

-- Question 5: Which city hires the most employees?
SELECT TOP 1 'Question 5: Top Hiring City' AS question,
       location_city AS answer
FROM human_resources
GROUP BY location_city
ORDER BY COUNT(*) DESC;

-- Question 6: Which job title has the highest number of employees?
SELECT TOP 1 'Question 6: Top Job Title by Count' AS question,
       jobtitle AS answer
FROM human_resources
GROUP BY jobtitle
ORDER BY COUNT(*) DESC;

-- Question 7: Which department has the highest average tenure?
SELECT TOP 1 'Question 7: Dept with Highest Avg Tenure' AS question,
       department AS answer
FROM human_resources
GROUP BY department
ORDER BY ROUND(AVG(tenure_years + tenure_months/12.0), 2) DESC;

-- Question 8: Average employee age by department
SELECT 
    'Question 8: Avg Age by Department' AS question,
    CONCAT(department, ': ', ROUND(AVG(CAST(age AS FLOAT)), 2)) AS answer
FROM human_resources
GROUP BY department
ORDER BY AVG(CAST(age AS FLOAT)) DESC;

-- Question 9: Which age group represents the largest portion?
SELECT TOP 1 'Question 9: Largest Age Group' AS question,
       age_group AS answer
FROM human_resources
GROUP BY age_group
ORDER BY COUNT(*) DESC;

-- Question 10: Which gender is most represented in each department?
WITH gender_dept_ranking AS (
    SELECT 
        department,
        gender,
        COUNT(*) AS count,
        ROW_NUMBER() OVER (PARTITION BY department ORDER BY COUNT(*) DESC) AS gender_rank
    FROM human_resources
    GROUP BY department, gender
)
SELECT 
    'Question 10: Gender by Dept' AS question,
    CONCAT(department, ': ', gender) AS answer
FROM gender_dept_ranking
WHERE gender_rank = 1;

-- Question 11: Which race is most represented across the company?
SELECT TOP 1 'Question 11: Most Common Race' AS question,
       race AS answer
FROM human_resources
GROUP BY race
ORDER BY COUNT(*) DESC;

-- Question 12: Which departments have the highest diversity scores?
SELECT TOP 5 
    'Question 12: Highest Diversity Depts' AS question,
    CONCAT(department, ' (Score: ', COUNT(DISTINCT race), ')') AS answer
FROM human_resources
GROUP BY department
ORDER BY COUNT(DISTINCT race) DESC;

-- Question 13: Yearly hiring and termination trends
SELECT 
    'Question 13: Hiring/Termination Trends' AS question,
    CONCAT(
        'Year ', YEAR(hire_date), ': ',
        COUNT(*), ' hired, ',
        COUNT(CASE WHEN termdate IS NOT NULL AND TRY_CAST(termdate AS DATE) IS NOT NULL THEN 1 END), ' terminated'
    ) AS answer
FROM human_resources
GROUP BY YEAR(hire_date)
ORDER BY YEAR(hire_date);

-- Question 14: Departments HR should prioritize for recruitment
SELECT TOP 5 
    'Question 14: Priority Recruitment Depts' AS question,
    CONCAT(
        department, 
        ' (Attrition: ', 
        ROUND(CAST(COUNT(CASE WHEN employee_status = 'Terminated' THEN 1 END) AS FLOAT) * 100.0 / COUNT(*), 2),
        '%)'
    ) AS answer
FROM human_resources
GROUP BY department
ORDER BY ROUND(CAST(COUNT(CASE WHEN employee_status = 'Terminated' THEN 1 END) AS FLOAT) * 100.0 / COUNT(*), 2) DESC;

-- Question 15: Top 10 longest-serving active employees
SELECT TOP 10 
    'Question 15: Top 10 Longest-Serving' AS question,
    CONCAT(
        full_name, 
        ' - ', 
        department, 
        ' (',
        tenure_years, 
        ' years)'
    ) AS answer
FROM human_resources
WHERE employee_status = 'Active'
ORDER BY tenure_years DESC, tenure_months DESC;

-- Overall HR Metrics Dashboard
SELECT 
    'Total Workforce Size' AS metric,
    COUNT(*) AS value
FROM human_resources
UNION ALL
SELECT 'Active Employees', COUNT(*) FROM human_resources WHERE employee_status = 'Active'
UNION ALL
SELECT 'Terminated Employees', COUNT(*) FROM human_resources WHERE employee_status = 'Terminated'
UNION ALL
SELECT 'Number of Departments', COUNT(DISTINCT department) FROM human_resources
UNION ALL
SELECT 'Number of Job Titles', COUNT(DISTINCT jobtitle) FROM human_resources
UNION ALL
SELECT 'Average Employee Age', ROUND(AVG(age), 0) FROM human_resources
UNION ALL
SELECT 'Average Tenure (Years)', ROUND(AVG(tenure_years + tenure_months/12.0), 1) FROM human_resources;

-- Department Performance Summary
SELECT 
    department,
    COUNT(*) AS total_employees,
    COUNT(CASE WHEN employee_status = 'Active' THEN 1 END) AS active,
    COUNT(CASE WHEN employee_status = 'Terminated' THEN 1 END) AS terminated,
    ROUND(COUNT(CASE WHEN employee_status = 'Terminated' THEN 1 END) * 100.0 / COUNT(*), 2) AS attrition_rate,
    ROUND(AVG(age), 1) AS avg_age,
    ROUND(AVG(tenure_years + tenure_months/12.0), 1) AS avg_tenure,
    COUNT(DISTINCT race) AS diversity_score
FROM human_resources
GROUP BY department
ORDER BY total_employees DESC;