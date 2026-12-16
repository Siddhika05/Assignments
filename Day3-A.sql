use mern_web_db;
DESC departments;
DESC users;

insert into departments(dept_id,dept_name,location)
values
(1,'IT','Pune'),
(2,'HR','Mumbai'),
(3,'Finance','Nashik'),
(4,'Marketing','Nagpur'),
(5,'Sales','Kolhapur');

select * from departments;

INSERT into users(first_name,last_name,email,phone,city,role,dept_id)
VALUES
('Rahul','Patil','rahul@example.com',9000000001,'Pune','ADMIN',1),
('Priya', 'Sharma', 'priya@example.com', '9000000002', 'Mumbai', 'STAFF', 2),
('Amit', 'Deshmukh', 'amit@example.com', '9000000003', 'Pune', 'STAFF', 1),
('Sneha', 'Joshi', 'sneha@example.com', '9000000004', 'Nashik', 'STAFF', 3),
('Rohan', 'Shinde', 'rohan@example.com', '9000000005', 'Mumbai', 'ADMIN', 2),
('Neha', 'Pawar', 'neha@example.com', '9000000006', 'Pune', 'STAFF', 1),
('Akash', 'Kadam', 'akash@example.com', '9000000007', 'Nagpur', 'STAFF', 4),
('Pooja', 'Jadhav', 'pooja@example.com', '9000000008', 'Kolhapur', 'STAFF', 5),
('Aditya', 'More', 'aditya@example.com', '9000000009', 'Pune', 'STAFF', 1),
('Sakshi', 'Kulkarni', 'sakshi@example.com', '9000000010', 'Mumbai', 'ADMIN', 2);

SELECT * FROM users;


SELECT
    users.id,
    users.first_name,
    users.last_name,
    users.email,
    users.city,
    users.role,
    departments.dept_name
FROM users
INNER JOIN departments
ON users.dept_id = departments.dept_id;


SELECT first_name, last_name, email, phone
FROM users;


SELECT *
FROM users
WHERE city = 'Pune';


SELECT *
FROM users
WHERE city = 'Pune'
AND role = 'STAFF'
AND is_active = TRUE;


SELECT *
FROM users
WHERE city = 'Mumbai'
OR city = 'Nashik';


SELECT *
FROM users
ORDER BY first_name ASC;


SELECT *
FROM users
ORDER BY id DESC
LIMIT 5;


SELECT
    users.first_name,
    users.last_name,
    departments.dept_name
FROM users
INNER JOIN departments
ON users.dept_id = departments.dept_id;


SELECT
    users.first_name,
    users.last_name,
    users.email
FROM users
INNER JOIN departments
ON users.dept_id = departments.dept_id
WHERE departments.dept_name = 'IT';