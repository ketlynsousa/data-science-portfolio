-- To complete this challenge, you will use a school database.
-- 
-- Query 1: Retrieve the professor's name and the class for which they serve as an advisor

SELECT pr.Nome_Professor, tu.Nome_Turma 
from Professores as pr
inner JOIN Turmas as tu
on pr.ID_Professor = tu.ID_Professor_Orientador;

-- Query 2: Return the name and grade of the student who has the highest grade in the subject of Mathematics
SELECT a.Nome_Aluno, MAX(n.Nota) as highest_grade
from Alunos as a
INNER join Notas as n ON a.ID_Aluno = n.ID_Aluno 
INNER JOIN Disciplinas as d ON n.ID_Disciplina = d.ID_Disciplina
WHERE n.ID_Disciplina = 1;

-- Query 3: Identify the total number of students per class
SELECT tu.nome_turma, COUNT(ta.id_turma) as total_student_class
from turmas as tu 
JOIN Turma_Alunos AS ta
ON tu.ID_Turma = ta.ID_Turma
GROUP by tu.nome_turma;

-- Query 4: List the students and the courses in which they are enrolled
SELECT a.Nome_Aluno, d.Nome_Disciplina  
from Alunos AS a
JOIN Turma_Alunos as ta ON a.ID_Aluno = ta.ID_Aluno
JOIn Turma_Disciplinas as td ON ta.ID_Turma = td.ID_Turma
JOIN Disciplinas  as d on d.ID_Disciplina = td.ID_Disciplina;

-- Query 5: Create a view that displays the students' names, subjects, and grades
CREATE view ViewStudentsSubjectGrade AS
SELECT nome_aluno, nome_disciplina, nota
from Alunos as a
JOin Notas as n
ON a.ID_Aluno = n.ID_Aluno
Join Disciplinas as d
ON n.ID_Disciplina = d.ID_Disciplina;

SELECT * from ViewStudentsSubjectGrade;