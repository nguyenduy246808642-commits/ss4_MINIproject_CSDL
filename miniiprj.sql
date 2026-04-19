create database mini;
use mini;

create table student(
	studentId varchar(50) primary key not null,
    nameStudent varchar(50) not null,
    birthDate date,
    emailStudent varchar(100) not null unique
);

create table intructor(
	teacherId varchar(50) primary key not null,
    teacherName varchar(50) not null,
    emailTeacher varchar(50) unique
);

create table course(
	courseId varchar(50) primary key not null,
    nameCourse varchar(100) not null,
    descriptCourse text,
    totalSession int not null check (totalSession > 0),
    teacherId varchar(50),
    foreign key(teacherId)references intructor(teacherId)
);

create table Enrollment(
	studentId varchar(50),
    courseId varchar(50) ,
    enrollDate date,
    primary key (studentId, courseId),
    foreign key(studentId)references student(studentId),
	foreign key(courseId)references course(courseId)
);

create table result(
	studentId varchar(50),
	courseId varchar(50),
	midScore decimal(4,2) check (midScore BETWEEN 0 AND 10),
    finalScore decimal(4,2) check (finalScore BETWEEN 0 AND 10),
    primary key (studentId, courseId),
    foreign key (studentId, courseId)references Enrollment(studentId, courseId)
);

insert into student(studentId, nameStudent, birthDate, emailStudent)
value 
('S01', 'Nguyen Phuc Minh Duy', '2007-21-12', 'duy@gnmail.com'),
('S02', 'Nguyen Minh Hoang', '2007-21-1' 'hoang@gnmail.com'),
('S03', 'Hoang Tran Vu', '2007-2-2', 'vu@gnmail.com'),
('S04', 'Tran Bao Ngoc', '2007-1-1', 'ngoc@gnmail.com'),
('S05', 'Vu Minh Hai', '2007-2-4', 'hai@gnmail.com');

insert into instructor 
value
('T01', 'Nguyen Van T1', 't1@gmail.com'),
('T02', 'Tran Van T2', 't2@gmail.com'),
('T03', 'Le Van T3', 't3@gmail.com'),
('T04', 'Pham Van T4', 't4@gmail.com'),
('T05', 'Hoang Van T5', 't5@gmail.com');

insert into Course 
value
('C01', 'SQL Basic', 'Hoc SQL co ban', 20, 'T01'),
('C02', 'Java Core', 'Lap trinh Java', 25, 'T02'),
('C03', 'Web Dev', 'HTML CSS JS', 30, 'T03'),
('C04', 'Python', 'Lap trinh Python', 20, 'T04'),
('C05', 'Data Science', 'Phan tich du lieu', 40, 'T05');

insert into Enrollment 
value
('S01','C01','2024-01-01'),
('S01','C02','2024-01-02'),
('S02','C01','2024-01-03'),
('S03','C03','2024-01-04'),
('S04','C04','2024-01-05');

insert into Result 
value
('S01','C01',8.0,9.0),
('S01','C02',7.0,8.5),
('S02','C01',6.5,7.5),
('S03','C03',9.0,9.5),
('S04','C04',5.5,6.0);

update student 
set emailStudent = 'MinhDuya@gmail.com'
where studentId = 'S01';

update Course
set descriptCourse = 'Hoc SQL tu co ban den nang cao'
where courseId = 'C01';

update Result
set finalScore = 9.8
where studentId = 'S01' AND courseId = 'C01';

delete from Enrollment
where studentId = 'S04' AND courseId = 'C04';

select * from student;
select * from course;
select * from intructor;
select * from Enrollment;
select * from result;











