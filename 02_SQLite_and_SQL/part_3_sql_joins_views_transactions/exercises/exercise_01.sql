--Challenge: Finding the highest grade

-- You are a teacher and want to identify the student who earned the highest grade in your course. 
-- You have two tables in your database: "Students" and "Grades." The "Grades" table records the students' grades for your course. 
-- Your challenge is to create an SQL query that returns the name of the student who achieved the highest grade in their subject.

SELECT MAX(grade) FROM Grades;

SELECT student_id from Grades
where grade = (
  SELECT MAX(grade)
  FROM Grades
);

SELECT name from students
WHERE student_id = (
  SELECT student_id from Grades
  where grade = (
  SELECT MAX(grade)
  FROM Grades
);