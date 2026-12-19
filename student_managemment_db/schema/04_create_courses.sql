CREATE TABLE courses (
  course_id serial PRIMARY KEY,
  course_code varchar(20) UNIQUE NOT NULL,
  name varchar(100) NOT NULL,
  description text,
  credits int check (credits> 0 and credits<= 6),
   department_id int REFERENCES departments(department_id),
  created_at timestamp DEFAULT current_timestamp
);