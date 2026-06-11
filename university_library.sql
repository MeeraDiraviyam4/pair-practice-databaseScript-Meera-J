USE university_library;
DROP TABLE IF EXISTS borrowed_books;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments(
department_id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
department_name VARCHAR(50) NOT NULL
);

CREATE TABLE students(
student_id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
first_name VARCHAR(50) NOT NULL,
last_name  VARCHAR(50) NOT NULL,
email  VARCHAR(50) NOT NULL,
department_id INT NOT NULL,
FOREIGN KEY (department_id) REFERENCES departments (department_id)
);



CREATE TABLE borrowed_books (
    borrow_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    department_id INT NOT NULL,
    borrow_date TIMESTAMP,
    book_name VARCHAR(50) NOT NULL,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);
