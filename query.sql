-- 1. Find all students with their advisor names (Simple INNER JOIN)
-- Reason: Students want to know who their advisor is
SELECT s.first_name, s.last_name, i.first_name AS advisor_first, i.last_name AS advisor_last
FROM student s
INNER JOIN advisor a ON s.advisor_id = a.advisor_id
INNER JOIN instructor i ON a.instructor_id = i.instructor_id;

-- 2. Count how many students are in each department (COUNT with GROUP BY)
-- Reason: University wants to know department sizes
SELECT d.department_name, COUNT(s.student_id) AS student_count
FROM department d
INNER JOIN student s ON d.department_id = s.department_id
GROUP BY d.department_name;

-- 3. List all courses with instructor names, even if no instructor assigned (LEFT JOIN)
-- Reason: View all courses, including those not yet assigned to instructors
SELECT c.course_id, d.department_name, 
       CONCAT(i.first_name, ' ', i.last_name) AS instructor_name
FROM courses c
LEFT JOIN instructor i ON c.instructor_id = i.instructor_id
INNER JOIN department d ON c.department_id = d.department_id;

-- 4. Find instructors and their annual salaries, ordered by highest salary first (ORDER BY)
-- Reason: See salary structure
SELECT first_name, last_name, annual_salary
FROM instructor
ORDER BY annual_salary DESC;

-- 5. Get total annual salary cost for each department (SUM with GROUP BY)
-- Reason: Department budgeting
SELECT d.department_name, SUM(i.annual_salary) AS total_salary_cost
FROM department d
INNER JOIN instructor i ON d.department_id = i.department_id
GROUP BY d.department_name;

-- 6. Find average salary of instructors in each building (AVERAGE with JOIN)
-- Reason: Compare compensation by location
SELECT d.building_name, AVG(i.annual_salary) AS average_salary
FROM department d
INNER JOIN instructor i ON d.department_id = i.department_id
GROUP BY d.building_name;

-- 7. List all students with email addresses in uppercase (String function)
-- Reason: For official documentation needs
SELECT UPPER(first_name) AS first_name_upper, 
       UPPER(last_name) AS last_name_upper,
       email
FROM student;

-- 8. Find students by first letter of last name (String function with LIKE)
-- Reason: Organize student lists alphabetically
SELECT first_name, last_name, email
FROM student
WHERE last_name LIKE 'S%'
ORDER BY last_name, first_name;

-- 9. Get student names with their department and advisor in one readable format (String concat)
-- Reason: Create student profiles
SELECT CONCAT(s.first_name, ' ', s.last_name, 
              ' - ', d.department_name, 
              ' - Advisor: ', i.first_name, ' ', i.last_name) AS student_profile
FROM student s
INNER JOIN department d ON s.department_id = d.department_id
INNER JOIN advisor a ON s.advisor_id = a.advisor_id
INNER JOIN instructor i ON a.instructor_id = i.instructor_id;

-- Find all female students in the Computer Science department
-- Reason: Department wants to contact female students for a women in tech event
SELECT first_name, last_name, email
FROM student
WHERE gender = 'female' 
AND department_id = 1;

-- 11. List all programs with their department buildings (Multiple INNER JOINs)
-- Reason: Find where different programs are located
SELECT p.department_name, p.department_type, d.building_name
FROM program p
INNER JOIN department d ON p.department_id = d.department_id
ORDER BY p.department_name, p.department_type;

-- 12. Find which instructors are also advisors (Self-referential query)
-- Reason: Identify faculty with dual roles
SELECT i.first_name, i.last_name, i.email, d.department_name
FROM instructor i
INNER JOIN advisor a ON i.instructor_id = a.instructor_id
INNER JOIN department d ON i.department_id = d.department_id;

-- 13. List courses with no assigned instructor (NULL check)
-- Reason: Identify courses needing instructor assignment
SELECT c.course_id, d.department_name
FROM courses c
INNER JOIN department d ON c.department_id = d.department_id
WHERE c.instructor_id IS NULL;

-- 14. Count how many classes each course has (Simple aggregation)
-- Reason: Course scheduling information
SELECT c.course_id, COUNT(cl.class_id) AS number_of_classes
FROM courses c
LEFT JOIN classes cl ON c.course_id = cl.course_id
GROUP BY c.course_id;

-- 15. Find students and extract first part of their email before @ (String manipulation)
-- Reason: Create username suggestions
SELECT first_name, last_name,
       SUBSTRING_INDEX(email, '@', 1) AS username,
       email
FROM student
ORDER BY last_name, first_name;


