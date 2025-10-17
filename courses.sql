CREATE DATABASE courses;

SELECT major, 
AVG(grade) AS average_grade
FROM students 
JOIN enrollments 
ON students.student_id = enrollments.student_id
GROUP BY students.major
ORDER BY average_grade DESC
LIMIT 1;

SELECT students.major, 
COUNT(DISTINCT students.student_id) as number_of_students
FROM students 
JOIN enrollments  ON students.student_id = enrollments .student_id
GROUP BY students.major;

SELECT courses.course_name, 
AVG(enrollments .grade) AS average_grade
FROM courses 
JOIN enrollments  
ON courses.course_id = enrollments .course_id
GROUP BY courses.course_name
ORDER BY average_grade DESC
LIMIT 1;