CREATE TABLE classes (
  class_id serial PRIMARY KEY,
  course_id int REFERENCES courses(course_id),
  instructor_id int REFERENCES instructors(instructor_id),
  semester varchar(20) NOT NULL,
  year int NOT NULL,
  max_students int DEFAULT 30,
  schedule varchar(100),
  created_at timestamp DEFAULT current_timestamp
  constraint valid_year check ( year >= 2000 and year <=2100)
);