 INSERT INTO department (department_id, department_name, building_name) VALUES
(1, 'Computer Science', 'Engineering Building'),
(2, 'Mathematics', 'Science Hall'),
(3, 'Physics', 'Research Center'),
(4, 'Chemistry', 'Laboratory Building'),
(5, 'Biology', 'Life Sciences Building'),
(6, 'Electrical Engineering', 'Tech Center'),
(7, 'Mechanical Engineering', 'Manufacturing Hall');

INSERT INTO instructor (instructor_id, department_id, first_name, last_name, email, annual_salary) VALUES
(101, 1, 'Sarah', 'Johnson', 'sarah.johnson@university.edu', 85000.00),
(102, 2, 'Michael', 'Chen', 'michael.chen@university.edu', 82000.00),
(103, 1, 'David', 'Wilson', 'david.wilson@university.edu', 88000.00),
(104, 3, 'Emily', 'Davis', 'emily.davis@university.edu', 87000.00),
(105, 4, 'Robert', 'Brown', 'robert.brown@university.edu', 83000.00),
(106, 5, 'Jennifer', 'Taylor', 'jennifer.taylor@university.edu', 81000.00),
(107, 6, 'James', 'Miller', 'james.miller@university.edu', 89000.00);

INSERT INTO advisor (advisor_id, instructor_id) VALUES
(201, 101),
(202, 102),
(203, 103),
(204, 104),
(205, 105),
(206, 106),
(207, 107);

INSERT INTO student (student_id, department_id, advisor_id, first_name, last_name, email, gender) VALUES
(1001, 1, 201, 'John', 'Smith', 'john.smith@student.university.edu', 'male'),
(1002, 1, 203, 'Emma', 'Williams', 'emma.williams@student.university.edu', 'female'),
(1003, 2, 202, 'Daniel', 'Lee', 'daniel.lee@student.university.edu', 'male'),
(1004, 3, 204, 'Sophia', 'Martinez', 'sophia.martinez@student.university.edu', 'female'),
(1005, 1, 201, 'Alex', 'Johnson', 'alex.johnson@student.university.edu', 'male'),
(1006, 4, 205, 'Olivia', 'Garcia', 'olivia.garcia@student.university.edu', 'female'),
(1007, 5, 206, 'Ethan', 'Davis', 'ethan.davis@student.university.edu', 'male'),
(1008, 6, 207, 'Ava', 'Rodriguez', 'ava.rodriguez@student.university.edu', 'female');

INSERT INTO program (program_id, department_id, department_name, department_type) VALUES
(301, 1, 'Computer Science', 'masters'),
(302, 1, 'Computer Science', 'phd'),
(303, 2, 'Mathematics', 'masters'),
(304, 2, 'Mathematics', 'phd'),
(305, 3, 'Physics', 'phd'),
(306, 4, 'Chemistry', 'masters'),
(307, 5, 'Biology', 'phd'),
(308, 6, 'Electrical Engineering', 'masters');

INSERT INTO courses (course_id, department_id, instructor_id) VALUES
(401, 1, 101),
(402, 1, 103),
(403, 2, 102),
(404, 3, 104),
(405, 4, 105),
(406, 5, 106),
(407, 6, 107),
(408, 1, 101),
(409, 2, 102),
(410, 3, NULL);

INSERT INTO classes (class_id, course_id) VALUES
(501, 401),
(502, 402),
(503, 403),
(504, 404),
(505, 405),
(506, 406),
(507, 407),
(508, 408),
(509, 409),
(510, 410);




UPDATE instructor 
SET annual_salary = annual_salary + 2000.00;

UPDATE department 
SET building_name = 'New Science Complex' 
WHERE department_name = 'Mathematics';

UPDATE student 
SET first_name = 'John A.' 
WHERE student_id = 1001 AND first_name = 'John';

DELETE FROM student 
WHERE student_id = 1008;

DELETE FROM program 
WHERE program_id = 306 AND department_type = 'masters' 
AND department_name = 'Chemistry';

DELETE FROM classes 
WHERE course_id = 410;
