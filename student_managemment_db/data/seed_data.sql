-- departments (5 lignes)
insert into departments (name, building) values ('Informatique', 'Bâtiment A');
insert into departments (name, building) values ('Mathématiques', 'Bâtiment B');
insert into departments (name, building) values ('Physique', 'Bâtiment C');
insert into departments (name, building) values ('Économie', 'Bâtiment D');
insert into departments (name, building) values ('Lettres', 'Bâtiment E');

-- students (5 lignes)
insert into students (first_name, last_name, email, phone, date_of_birth, enrolment_date, department_id, is_active) values ('Amadou', 'Diop', 'amadou.diop@example.com', '+221770000001', '2003-04-12', '2024-10-01', '1', 'true');
insert into students (first_name, last_name, email, phone, date_of_birth, enrolment_date, department_id, is_active) values ('Fatou', 'Ndiaye', 'fatou.ndiaye@example.com', '+221770000002', '2004-01-25', '2024-10-01', '2', 'true');
insert into students (first_name, last_name, email, phone, date_of_birth, enrolment_date, department_id, is_active) values ('Moussa', 'Fall', 'moussa.fall@example.com', '+221770000003', '2002-09-08', '2023-10-01', '3', 'true');
insert into students (first_name, last_name, email, phone, date_of_birth, enrolment_date, department_id, is_active) values ('Awa', 'Sarr', 'awa.sarr@example.com', '+221770000004', '2003-11-19', '2024-10-01', '4', 'true');
insert into students (first_name, last_name, email, phone, date_of_birth, enrolment_date, department_id, is_active) values ('Oumar', 'Ba', 'oumar.ba@example.com', '+221770000005', '2001-06-30', '2022-10-01', '5', 'false');

-- instructors (5 lignes)
insert into instructors (first_name, last_name, email, phone, date_of_birth, hire_date, salary, department_id) values ('Ibrahima', 'Gueye', 'ibrahima.gueye@example.com', '+221780000001', '1980-03-14', '2015-09-01', '8500.00', '1');
insert into instructors (first_name, last_name, email, phone, date_of_birth, hire_date, salary, department_id) values ('Khady', 'Sow', 'khady.sow@example.com', '+221780000002', '1985-07-22', '2018-09-01', '7800.00', '2');
insert into instructors (first_name, last_name, email, phone, date_of_birth, hire_date, salary, department_id) values ('Cheikh', 'Mbaye', 'cheikh.mbaye@example.com', '+221780000003', '1978-12-03', '2012-09-01', '9200.00', '3');
insert into instructors (first_name, last_name, email, phone, date_of_birth, hire_date, salary, department_id) values ('Mariama', 'Cissé', 'mariama.cisse@example.com', '+221780000004', '1988-05-17', '2020-09-01', '7400.00', '4');
insert into instructors (first_name, last_name, email, phone, date_of_birth, hire_date, salary, department_id) values ('Papa', 'Sy', 'papa.sy@example.com', '+221780000005', '1982-10-11', '2016-09-01', '7600.00', '5');

-- courses (5 lignes)
insert into courses (course_code, name, description, credits, department_id) values ('INF101', 'Algorithmique', 'Structures de données et complexité', '4', '1');
insert into courses (course_code, name, description, credits, department_id) values ('MAT201', 'Algèbre linéaire', 'Espaces vectoriels et matrices', '5', '2');
insert into courses (course_code, name, description, credits, department_id) values ('PHY102', 'Mécanique générale', 'Cinématique et dynamique', '4', '3');
insert into courses (course_code, name, description, credits, department_id) values ('ECO101', 'Microéconomie', 'Offre, demande et marchés', '3', '4');
insert into courses (course_code, name, description, credits, department_id) values ('LET105', 'Histoire littéraire', 'Courants majeurs francophones', '3', '5');

-- classes (5 lignes)
insert into classes (course_id, instructor_id, semester, year, max_students, schedule) values ('1', '1', 'Automne', '2026', '35', 'Lun/Mer 08h-10h');
insert into classes (course_id, instructor_id, semester, year, max_students, schedule) values ('2', '2', 'Automne', '2026', '40', 'Mar/Jeu 10h-12h');
insert into classes (course_id, instructor_id, semester, year, max_students, schedule) values ('3', '3', 'Automne', '2026', '30', 'Mer/Ven 14h-16h');
insert into classes (course_id, instructor_id, semester, year, max_students, schedule) values ('4', '4', 'Printemps', '2026', '45', 'Lun/Jeu 16h-18h');
insert into classes (course_id, instructor_id, semester, year, max_students, schedule) values ('5', '5', 'Printemps', '2026', '25', 'Mar/Ven 08h-10h');

-- enrollments (5 lignes)
insert into enrollments (student_id, class_id, enrollment_date, grade) values ('1', '1', '2026-09-15', 'A');
insert into enrollments (student_id, class_id, enrollment_date, grade) values ('2', '2', '2026-09-16', 'B+');
insert into enrollments (student_id, class_id, enrollment_date, grade) values ('3', '3', '2026-09-17', 'A-');
insert into enrollments (student_id, class_id, enrollment_date, grade) values ('4', '4', '2026-09-18', 'B');
insert into enrollments (student_id, class_id, enrollment_date, grade) values ('5', '5', '2026-09-19', null);

select s.first_name, s.last_name, c.name as course
from students s
join enrollments e on s.student_id = e.student_id 
join classes cl on e.class_id = cl.class_id 
join courses c on c.course_id = cl.course_id ;