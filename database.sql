create database lms_db;
use lms_db;

create table students (
    student_id int primary key,
    first_name varchar(50),
    last_name varchar(50),
    email varchar(100),
    registration_date date,
    country varchar(50)
);

create table instructors (
    instructor_id int primary key,
    instructor_name varchar(100),
    specialization varchar(100),
    joining_date date
);

create table courses (
    course_id int primary key,
    course_name varchar(100),
    category varchar(50),
    course_fee decimal(10,2),
    instructor_id int,
    foreign key (instructor_id) references instructors(instructor_id)
);

create table enrollments (
    enrollment_id int primary key,
    student_id int,
    course_id int,
    enrollment_date date,
    completion_status varchar(20),
    foreign key (student_id) references students(student_id),
    foreign key (course_id) references courses(course_id)
);

create table assignments (
    assignment_id int primary key,
    course_id int,
    assignment_title varchar(100),
    max_marks int,
    due_date date,
    foreign key (course_id) references courses(course_id)
);

create table assignment_submissions (
    submission_id int primary key,
    assignment_id int,
    student_id int,
    marks_obtained int,
    submission_date date,
    foreign key (assignment_id) references assignments(assignment_id),
    foreign key (student_id) references students(student_id)
);

create table payments (
    payment_id int primary key,
    student_id int,
    amount_paid decimal(10,2),
    payment_date date,
    payment_method varchar(20),
    foreign key (student_id) references students(student_id)
);

insert into students values
(1,  'james',    'wilson',   'james.wilson@mail.com',    '2023-01-10', 'usa'),
(2,  'emily',    'clark',    'emily.clark@mail.com',     '2023-02-14', 'uk'),
(3,  'rahul',    'sharma',   'rahul.sharma@mail.com',    '2023-03-05', 'india'),
(4,  'sofia',    'martin',   'sofia.martin@mail.com',    '2023-03-20', 'spain'),
(5,  'liam',     'johnson',  'liam.johnson@mail.com',    '2023-04-01', 'canada'),
(6,  'amara',    'diallo',   'amara.diallo@mail.com',    '2023-04-15', 'nigeria'),
(7,  'chen',     'wei',      'chen.wei@mail.com',        '2023-05-02', 'china'),
(8,  'anna',     'kovacs',   'anna.kovacs@mail.com',     '2023-05-18', 'hungary'),
(9,  'noah',     'brown',    'noah.brown@mail.com',      '2023-06-07', 'australia'),
(10, 'fatima',   'al-ali',   'fatima.alali@mail.com',    '2023-06-22', 'uae'),
(11, 'lucas',    'pereira',  'lucas.pereira@mail.com',   '2023-07-09', 'brazil'),
(12, 'olivia',   'smith',    'olivia.smith@mail.com',    '2023-07-25', 'usa'),
(13, 'yuki',     'tanaka',   'yuki.tanaka@mail.com',     '2023-08-11', 'japan'),
(14, 'ethan',    'miller',   'ethan.miller@mail.com',    '2023-08-30', 'usa'),
(15, 'sara',     'khan',     'sara.khan@mail.com',       '2023-09-14', 'pakistan'),
(16, 'miguel',   'lopez',    'miguel.lopez@mail.com',    '2023-09-28', 'mexico'),
(17, 'priya',    'patel',    'priya.patel@mail.com',     '2023-10-10', 'india'),
(18, 'tom',      'harris',   'tom.harris@mail.com',      '2023-10-24', 'uk'),
(19, 'zara',     'ahmed',    'zara.ahmed@mail.com',      '2023-11-05', 'bangladesh'),
(20, 'alex',     'nguyen',   'alex.nguyen@mail.com',     '2023-11-20', 'vietnam');

insert into instructors values
(1, 'dr. john carter',    'data science',        '2021-01-15'),
(2, 'prof. linda ray',    'web development',     '2021-03-10'),
(3, 'mr. ahmed hassan',   'cybersecurity',       '2021-06-01'),
(4, 'dr. mei lin',        'machine learning',    '2021-08-20'),
(5, 'ms. sarah bloom',    'ui/ux design',        '2022-01-05'),
(6, 'prof. raj patel',    'cloud computing',     '2022-03-18'),
(7, 'mr. david osei',     'mobile development',  '2022-07-22'),
(8, 'dr. claire dupont',  'database management', '2022-09-30');

insert into courses values
(1,  'python for beginners',         'programming',   49.99,  1),
(2,  'data analysis with pandas',    'data science',  79.99,  1),
(3,  'machine learning a-z',         'ai/ml',         129.99, 4),
(4,  'html & css fundamentals',      'web dev',       39.99,  2),
(5,  'react js complete guide',      'web dev',       99.99,  2),
(6,  'ethical hacking basics',       'security',      89.99,  3),
(7,  'network security advanced',    'security',      119.99, 3),
(8,  'deep learning with tensorflow','ai/ml',         149.99, 4),
(9,  'figma ui design',              'design',        59.99,  5),
(10, 'ux research methods',          'design',        69.99,  5),
(11, 'aws cloud practitioner',       'cloud',         109.99, 6),
(12, 'docker and kubernetes',        'cloud',         139.99, 6),
(13, 'flutter app development',      'mobile',        94.99,  7),
(14, 'android with kotlin',          'mobile',        84.99,  7),
(15, 'sql and database design',      'database',      74.99,  8);

insert into enrollments values
(1,  1,  1,  '2023-02-01', 'completed'),
(2,  1,  3,  '2023-02-15', 'in progress'),
(3,  2,  4,  '2023-03-01', 'completed'),
(4,  2,  5,  '2023-03-10', 'in progress'),
(5,  3,  2,  '2023-03-20', 'completed'),
(6,  3,  8,  '2023-04-01', 'in progress'),
(7,  4,  9,  '2023-04-05', 'completed'),
(8,  4,  10, '2023-04-15', 'in progress'),
(9,  5,  11, '2023-04-20', 'completed'),
(10, 5,  12, '2023-05-01', 'in progress'),
(11, 6,  6,  '2023-05-05', 'completed'),
(12, 6,  7,  '2023-05-15', 'in progress'),
(13, 7,  13, '2023-05-20', 'completed'),
(14, 7,  14, '2023-06-01', 'in progress'),
(15, 8,  15, '2023-06-05', 'completed'),
(16, 8,  1,  '2023-06-10', 'in progress'),
(17, 9,  3,  '2023-06-15', 'completed'),
(18, 9,  8,  '2023-06-20', 'in progress'),
(19, 10, 2,  '2023-07-01', 'completed'),
(20, 10, 5,  '2023-07-10', 'in progress'),
(21, 11, 4,  '2023-07-15', 'completed'),
(22, 11, 9,  '2023-07-20', 'in progress'),
(23, 12, 6,  '2023-07-25', 'completed'),
(24, 12, 11, '2023-08-01', 'in progress'),
(25, 13, 13, '2023-08-05', 'completed'),
(26, 13, 14, '2023-08-10', 'in progress'),
(27, 14, 1,  '2023-08-15', 'completed'),
(28, 14, 2,  '2023-08-20', 'in progress'),
(29, 15, 7,  '2023-08-25', 'completed'),
(30, 15, 12, '2023-09-01', 'in progress'),
(31, 16, 3,  '2023-09-05', 'completed'),
(32, 16, 8,  '2023-09-10', 'in progress'),
(33, 17, 10, '2023-09-15', 'completed'),
(34, 17, 15, '2023-09-20', 'in progress'),
(35, 18, 5,  '2023-09-25', 'completed'),
(36, 18, 11, '2023-10-01', 'in progress'),
(37, 19, 6,  '2023-10-05', 'completed'),
(38, 19, 13, '2023-10-10', 'in progress'),
(39, 20, 4,  '2023-10-15', 'completed'),
(40, 20, 9,  '2023-10-20', 'in progress'),
(41, 1,  5,  '2023-10-25', 'completed'),
(42, 2,  8,  '2023-11-01', 'in progress'),
(43, 3,  11, '2023-11-05', 'completed'),
(44, 4,  12, '2023-11-10', 'in progress'),
(45, 5,  15, '2023-11-15', 'completed'),
(46, 6,  1,  '2023-11-20', 'in progress'),
(47, 7,  2,  '2023-11-25', 'completed'),
(48, 8,  3,  '2023-12-01', 'in progress'),
(49, 9,  4,  '2023-12-05', 'completed'),
(50, 10, 7,  '2023-12-10', 'in progress');

insert into assignments values
(1,  1,  'python basics quiz',              50,  '2023-03-01'),
(2,  1,  'loops and functions task',        60,  '2023-03-15'),
(3,  2,  'pandas dataframe exercise',       70,  '2023-04-01'),
(4,  2,  'data cleaning project',           80,  '2023-04-20'),
(5,  3,  'linear regression lab',           90,  '2023-05-01'),
(6,  3,  'classification model task',       100, '2023-05-20'),
(7,  4,  'html page layout',                50,  '2023-04-10'),
(8,  4,  'css styling exercise',            60,  '2023-04-25'),
(9,  5,  'react components quiz',           70,  '2023-05-15'),
(10, 5,  'state management project',        90,  '2023-06-01'),
(11, 6,  'footprinting lab',                80,  '2023-06-10'),
(12, 6,  'vulnerability scan task',         85,  '2023-06-25'),
(13, 7,  'firewall configuration',          90,  '2023-07-05'),
(14, 7,  'ids setup task',                  95,  '2023-07-20'),
(15, 8,  'neural network basics',           100, '2023-07-15'),
(16, 8,  'cnn image classifier',            100, '2023-08-01'),
(17, 9,  'figma wireframe task',            60,  '2023-08-10'),
(18, 9,  'prototype design project',        75,  '2023-08-25'),
(19, 10, 'user interview exercise',         65,  '2023-09-01'),
(20, 10, 'usability testing report',        80,  '2023-09-15'),
(21, 11, 'aws iam setup',                   70,  '2023-09-20'),
(22, 11, 's3 bucket project',               85,  '2023-10-05'),
(23, 12, 'docker container lab',            80,  '2023-10-10'),
(24, 12, 'kubernetes deployment task',      95,  '2023-10-25'),
(25, 13, 'flutter ui task',                 70,  '2023-11-01'),
(26, 13, 'flutter state management',        85,  '2023-11-15'),
(27, 14, 'kotlin activity exercise',        65,  '2023-11-20'),
(28, 14, 'android api integration',         80,  '2023-12-05'),
(29, 15, 'sql joins exercise',              60,  '2023-12-01'),
(30, 15, 'database normalization task',     75,  '2023-12-15');

insert into assignment_submissions values
(1,  1,  1,  45, '2023-02-28'),
(2,  1,  8,  50, '2023-03-01'),
(3,  2,  1,  55, '2023-03-14'),
(4,  2,  14, 60, '2023-03-15'),
(5,  3,  3,  65, '2023-03-30'),
(6,  3,  10, 70, '2023-04-01'),
(7,  4,  3,  75, '2023-04-19'),
(8,  4,  19, 78, '2023-04-20'),
(9,  5,  9,  80, '2023-04-30'),
(10, 5,  16, 85, '2023-05-01'),
(11, 6,  9,  88, '2023-05-19'),
(12, 6,  17, 90, '2023-05-20'),
(13, 7,  2,  45, '2023-04-09'),
(14, 7,  11, 50, '2023-04-10'),
(15, 8,  2,  55, '2023-04-24'),
(16, 8,  20, 58, '2023-04-25'),
(17, 9,  4,  65, '2023-05-14'),
(18, 9,  18, 68, '2023-05-15'),
(19, 10, 4,  80, '2023-05-31'),
(20, 10, 5,  85, '2023-06-01'),
(21, 11, 6,  75, '2023-06-09'),
(22, 11, 12, 80, '2023-06-10'),
(23, 12, 6,  82, '2023-06-24'),
(24, 12, 15, 84, '2023-06-25'),
(25, 13, 7,  86, '2023-07-04'),
(26, 13, 13, 88, '2023-07-05'),
(27, 14, 7,  90, '2023-07-19'),
(28, 14, 16, 92, '2023-07-20'),
(29, 15, 9,  95, '2023-07-14'),
(30, 15, 17, 98, '2023-07-15'),
(31, 16, 9,  88, '2023-07-31'),
(32, 16, 3,  90, '2023-08-01'),
(33, 17, 4,  55, '2023-08-09'),
(34, 17, 11, 60, '2023-08-10'),
(35, 18, 4,  68, '2023-08-24'),
(36, 18, 20, 70, '2023-08-25'),
(37, 19, 10, 60, '2023-08-31'),
(38, 19, 17, 62, '2023-09-01'),
(39, 20, 10, 72, '2023-09-14'),
(40, 20, 5,  75, '2023-09-15'),
(41, 21, 12, 65, '2023-09-19'),
(42, 21, 3,  68, '2023-09-20'),
(43, 22, 12, 78, '2023-10-04'),
(44, 22, 18, 80, '2023-10-05'),
(45, 23, 5,  75, '2023-10-09'),
(46, 23, 8,  78, '2023-10-10'),
(47, 24, 5,  88, '2023-10-24'),
(48, 24, 15, 90, '2023-10-25'),
(49, 25, 7,  65, '2023-10-31'),
(50, 25, 13, 68, '2023-11-01'),
(51, 26, 7,  78, '2023-11-14'),
(52, 26, 19, 80, '2023-11-15'),
(53, 27, 14, 60, '2023-11-19'),
(54, 27, 8,  62, '2023-11-20'),
(55, 28, 14, 72, '2023-12-04'),
(56, 28, 13, 75, '2023-12-05'),
(57, 29, 8,  55, '2023-11-30'),
(58, 29, 17, 58, '2023-12-01'),
(59, 30, 8,  68, '2023-12-14'),
(60, 30, 6,  70, '2023-12-15'),
(61, 1,  6,  40, '2023-03-01'),
(62, 2,  12, 52, '2023-03-15'),
(63, 3,  5,  66, '2023-04-01'),
(64, 4,  15, 70, '2023-04-20'),
(65, 5,  2,  82, '2023-05-01'),
(66, 6,  19, 85, '2023-05-20'),
(67, 7,  16, 88, '2023-06-10'),
(68, 8,  1,  91, '2023-06-25'),
(69, 9,  20, 76, '2023-07-05'),
(70, 10, 11, 79, '2023-07-20'),
(71, 11, 18, 83, '2023-08-10'),
(72, 12, 4,  86, '2023-08-25'),
(73, 13, 9,  89, '2023-09-01'),
(74, 14, 14, 92, '2023-09-15'),
(75, 15, 6,  77, '2023-09-20'),
(76, 16, 13, 81, '2023-10-05'),
(77, 17, 20, 84, '2023-10-10'),
(78, 18, 2,  87, '2023-10-25'),
(79, 19, 15, 63, '2023-11-01'),
(80, 20, 19, 74, '2023-11-15'),
(81, 21, 7,  67, '2023-11-20'),
(82, 22, 11, 71, '2023-12-05'),
(83, 23, 16, 76, '2023-12-01'),
(84, 24, 20, 88, '2023-12-15');

insert into payments values
(1,  1,  49.99,  '2023-02-01', 'credit card'),
(2,  1,  129.99, '2023-02-15', 'credit card'),
(3,  2,  39.99,  '2023-03-01', 'paypal'),
(4,  2,  99.99,  '2023-03-10', 'paypal'),
(5,  3,  79.99,  '2023-03-20', 'bank transfer'),
(6,  3,  149.99, '2023-04-01', 'bank transfer'),
(7,  4,  59.99,  '2023-04-05', 'credit card'),
(8,  4,  69.99,  '2023-04-15', 'credit card'),
(9,  5,  109.99, '2023-04-20', 'paypal'),
(10, 5,  139.99, '2023-05-01', 'paypal'),
(11, 6,  89.99,  '2023-05-05', 'credit card'),
(12, 6,  119.99, '2023-05-15', 'credit card'),
(13, 7,  94.99,  '2023-05-20', 'bank transfer'),
(14, 7,  84.99,  '2023-06-01', 'bank transfer'),
(15, 8,  74.99,  '2023-06-05', 'paypal'),
(16, 8,  49.99,  '2023-06-10', 'paypal'),
(17, 9,  129.99, '2023-06-15', 'credit card'),
(18, 9,  149.99, '2023-06-20', 'credit card'),
(19, 10, 79.99,  '2023-07-01', 'bank transfer'),
(20, 10, 99.99,  '2023-07-10', 'bank transfer'),
(21, 11, 39.99,  '2023-07-15', 'paypal'),
(22, 11, 59.99,  '2023-07-20', 'paypal'),
(23, 12, 89.99,  '2023-07-25', 'credit card'),
(24, 12, 109.99, '2023-08-01', 'credit card'),
(25, 13, 94.99,  '2023-08-05', 'bank transfer'),
(26, 13, 84.99,  '2023-08-10', 'bank transfer'),
(27, 14, 49.99,  '2023-08-15', 'paypal'),
(28, 14, 79.99,  '2023-08-20', 'paypal'),
(29, 15, 119.99, '2023-08-25', 'credit card'),
(30, 15, 139.99, '2023-09-01', 'credit card'),
(31, 16, 129.99, '2023-09-05', 'bank transfer'),
(32, 16, 149.99, '2023-09-10', 'bank transfer'),
(33, 17, 69.99,  '2023-09-15', 'paypal'),
(34, 17, 74.99,  '2023-09-20', 'paypal'),
(35, 18, 99.99,  '2023-09-25', 'credit card'),
(36, 18, 109.99, '2023-10-01', 'credit card'),
(37, 19, 89.99,  '2023-10-05', 'bank transfer'),
(38, 19, 94.99,  '2023-10-10', 'bank transfer'),
(39, 20, 39.99,  '2023-10-15', 'paypal'),
(40, 20, 59.99,  '2023-10-20', 'paypal');
select s.student_id, s.first_name, s.last_name, sum(p.amount_paid) as total_paid
from students s
join payments p on s.student_id = p.student_id
group by s.student_id, s.first_name, s.last_name
having sum(p.amount_paid) > (select avg(amount_paid) from payments);
select course_id, course_name, course_fee
from courses
where course_fee > (select avg(course_fee) from courses);
select i.instructor_id, i.instructor_name, c.course_name, c.course_fee
from instructors i
join courses c on i.instructor_id = c.instructor_id
where c.course_fee = (select max(course_fee) from courses);
select s.student_id, s.first_name, s.last_name
from students s
join enrollments e on s.student_id = e.student_id
where e.course_id = (select course_id from courses where course_fee = (select max(course_fee) from courses));
select assignment_id, assignment_title, max_marks
from assignments
where max_marks > (select avg(max_marks) from assignments);
select student_id, first_name, last_name
from students
where student_id in (select distinct student_id from assignment_submissions);
select student_id, first_name, last_name
from students
where student_id not in (select distinct student_id from assignment_submissions);
select course_id, course_name
from courses
where course_id in (select distinct course_id from enrollments);
select course_id, course_name
from courses
where course_id not in (select distinct course_id from enrollments);
select instructor_id, instructor_name
from instructors
where instructor_id not in (select distinct instructor_id from courses);

select s.student_id, s.first_name, s.last_name, sum(p.amount_paid) as total_paid
from students s
join payments p on s.student_id = p.student_id
group by s.student_id, s.first_name, s.last_name
having sum(p.amount_paid) > (
select avg(student_total)
from (
select student_id, sum(amount_paid) as student_total
from payments
group by student_id
) as sub
);