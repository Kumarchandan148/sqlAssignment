--first department table is created
create table Department
(Department_id int primary key,
Department_Name varchar(50) not null unique
)

create table student(
student_id int primary key,
Name varchar(50) not null,
age int check(age>=17),
department_id int foreign key references Department(Department_id))

create table Courses(
course_id int primary key,
course_name varchar(50) not null,
department_id int foreign key references Department(Department_id)
)

insert into Department(Department_id,Department_Name)
select 1,'computer science' union all
select 2,'Mechanical' union all
select 3,'Electrical' union all
select 4,'Civil' union all
select 5,'Electronics'

insert into student(
student_id,Name,age,department_id)
select 101,'Rohit',22,1 union all
select 102,'Virat',20,2 union all
select 103,'Jaiswal',18,3 union all
select 104,'Dhoni',23,4 union all
select 105,'Shreyas',19,5 

insert into Courses(course_id,course_name,department_id)
select 201,'DBMS',1 union all
select 202,'python developer',2 union all
select 203,'java developer',3 union all
select 204,'full stack developer',4 union all
select 205,'data analytics',5

--display all student whose age is greater than 20
select * from student where age>=20

--display all courses of computer science department
SELECT COR.course_id,COR.course_name,DEPT.Department_id,DEPT.Department_Name 
	FROM Courses AS COR, Department AS DEPT
	WHERE COR.Department_iD = DEPT.Department_id
	AND DEPT.Department_Name = 'computer science'


--display all student who belong to electronics department
SELECT * from student
where Department_id=(
select department_id from Department
where Department_Name= 'Electronics')

--display student whose age is between 18 and 22
select * from student where age between 18 and 22

--inner join student with department(to show student name with their department name)
select stud.student_id,stud.Name,stud.age,stud.department_id,dept.Department_Name
from student as stud
inner join Department as dept
on stud.department_id=dept.Department_id

--left join courses with department(to show all courses even if some department does not exist)
select COR.*,DEPT.Department_Name
from Courses AS COR
left join Department AS DEPT
on COR.department_id = DEPT.Department_id

--right join student with courses(to show all courses,even if no student has enrolled in them)
select COR.*,STUD.Name
from Courses AS COR
Right join student AS STUD
on COR.department_id = STUD.Department_id

select DEPT.Department_Name,STUD.Name,STUD.age,COR.course_name
from student stud inner join Department dept on stud.department_id=dept.Department_id
inner join Courses COR on stud.department_id=COR.department_id










