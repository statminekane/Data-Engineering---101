CREATE TABLE enrollments (
  enrollment_id serial PRIMARY KEY,
  student_id int REFERENCES students(student_id),
  class_id int REFERENCES classes(class_id) on delete cascade,
  enrollment_date date DEFAULT current_date,
  grade varchar(2),
  created_at timestamp DEFAULT current_timestamp,
  constraint unique_enrollment unique (student_id, class_id)
);