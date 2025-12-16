CREATE TABLE department (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    building_name VARCHAR(100) NOT NULL
);

CREATE TABLE instructor (
    instructor_id INT PRIMARY KEY,
    department_id INT NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    annual_salary DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_instructor_department
        FOREIGN KEY (department_id) REFERENCES department(department_id)
);

CREATE TABLE advisor (
    advisor_id INT PRIMARY KEY,
    instructor_id INT NOT NULL,
    CONSTRAINT fk_advisor_instructor
        FOREIGN KEY (instructor_id) REFERENCES instructor(instructor_id)
);

CREATE TABLE student (
    student_id INT PRIMARY KEY,
    department_id INT NOT NULL,
    advisor_id INT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    gender VARCHAR(10) CHECK (gender IN ('male','female')),
    CONSTRAINT fk_student_department
        FOREIGN KEY (department_id) REFERENCES department(department_id),
    CONSTRAINT fk_student_advisor
        FOREIGN KEY (advisor_id) REFERENCES advisor(advisor_id)
);

CREATE TABLE program (
    program_id INT PRIMARY KEY,
    department_id INT NOT NULL,
    department_name VARCHAR(100) NOT NULL,
    department_type VARCHAR(20) CHECK (department_type IN ('diploma','masters','phd')),
    CONSTRAINT fk_program_department
        FOREIGN KEY (department_id) REFERENCES department(department_id)
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    department_id INT NOT NULL,
    instructor_id INT NULL,
    CONSTRAINT fk_courses_department
        FOREIGN KEY (department_id) REFERENCES department(department_id),
    CONSTRAINT fk_courses_instructor
        FOREIGN KEY (instructor_id) REFERENCES instructor(instructor_id)
);

CREATE TABLE classes (
    class_id INT PRIMARY KEY,
    course_id INT NOT NULL,
    CONSTRAINT fk_classes_course
        FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

