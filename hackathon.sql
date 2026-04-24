create database hackthon ;
use hackthon ;

create table Department (
	dept_id varchar(5) primary key ,
    dept_name varchar(100) not null unique ,
    location varchar(100) not null ,
    manager_name varchar(50) not null
);

create table Employee (
	emp_id varchar(5) primary key ,
    emp_name varchar(50) not null ,
    dob date not null ,
    email varchar(100) not null unique ,
    phone varchar(15) not null unique ,
    dept_id varchar(5) not null ,
    foreign key (dept_id) references Department(dept_id)
);

create table Project (
	project_id varchar(5) primary key ,
    project_name varchar(20) not null unique ,
    start_date date not null ,
    end_date date not null ,
    budget decimal(10,2) not null 
);

create table Assignment (
	assignment_id int primary key auto_increment ,
    emp_id varchar(5) not null ,
    project_id varchar(5) not null ,
    role varchar(20) not null ,
    hours_worked int not null ,
    
    foreign key (emp_id) references Employee(emp_id), 
    foreign key (project_id) references Project(project_id)
);

insert into Department(dept_id,dept_name,location,manager_name)
values
('D01' , 'IT' , 'Floor5' , 'Nguyen Van An'),
('D02' , 'HR' , 'Floor2' , 'Tran Thi Binh'),
('D03' , 'Sales' , 'Floor1' , 'Le Van Cuong'),
('D04' , 'Marketing' , 'Floor3' , 'Pham Thi Duong'),
('D05' , 'Finance' , 'Floor4' , 'Hoang Van Tu');

insert into employee(emp_id,emp_name, dob , email , phone , dept_id)
values
('E001' , 'Nguyen Van Tuan' , '1990-01-01' , 'tuan@gmail.com' , '0901234567' , 'D01' ),
('E002' , 'Tran Thi Lan' , '1995-05-05' , 'lan@gmail.com' , '0902345678' , 'D02' ),
('E003' , 'Le Minh Khoi' , '1992-10-10' , 'khoi@gmail.com' , '0903456789' , 'D01' ),
('E004' , 'Pham Hoang Nam' , '1998-12-12' , 'nam@gmai.com' , '0904567890' , 'D03' ),
('E005' , 'Vu Minh Ha' , '1993-07-07' , 'ha@gmail.com' , '0905678901' , 'D01' );

insert into project(project_id,project_name,start_date,end_date,budget)
values
('P001' , 'Website Redesign' , '2025-01-01' , '2025-06-01' ,5000.00 ),
('P002' , 'Mobile App Dev' , '2025-02-01' , '2025-08-01' , 80000.00),
('P003' , 'HR System' , '2025-03-01' , '2025-09-01' , 30000.00),
('P004' , 'Marketing Campaign' , '2025-04-01' , '2025-05-01' , 10000.00),
('P005' , 'AI Research' , '2025-05-01' , '2025-12-31' , 100000.00);

insert into assignment(assignment_id,emp_id,project_id,role,hours_worked)
values
( 1, 'E001' , 'P001' , 'Developer' , 150),
( 2, 'E003' , 'P001' , 'Tester' , 100),
( 3, 'E001' , 'P002' , 'Tech Lead' , 200),
( 4, 'E005' , 'P005' , 'Date Scientist' , 180),
( 5, 'E004' , 'P004' , 'Content Creator' , 50);


-- Cập nhật thông tin phòng ban. Hãy viết câu lệnh thay đổi địa điểm của phòng ban có dept_id = 'C001' thành "Floor 10".(5 điểm)
update Department
set location = 'Floor 10'
where dept_id = 'C001' ;

-- Thay đổi ngân sách. Do dự án có mã P005 có độ phức tạp cao, 
-- hãy tăng budget thêm 10% đơn vị và cập nhật end_date lùi lại 1 tháng.(5 điểm)
update project
set budget = budget + (budget * 10) and end_date = '2025-11-31'
where project_id = 'P005' ; 

-- Viết câu lệnh xóa tất cả các bản ghi trong bảng Assignment có hours_worked bằng 0 hoặc role là "Intern".(5 điểm)
SET SQL_SAFE_UPDATES = 0;
delete from Assignment
where hours_worked = 0 and role = 'Intern';

-- Liệt kê danh sách nhân viên gồm các cột: emp_id, emp_name, email thuộc phòng ban có mã  'D01'. (5 điểm)
select  emp_id , emp_name , email
from employee 
where dept_id = 'D01';

-- Lấy thông tin project_name, start_date, budget của những dự án có tên chứa từ khóa là 'System'.(5 điểm) 
select project_name,start_date,budget
from project 
where project_name like '%System%';

-- Hiển thị danh sách tất cả các dự án gồm: project_id, project_name, budget. Kết quả sắp xếp theo budget giảm dần.(5 điểm)
select  project_id ,project_name , budget
from project 
order by budget desc ;

-- Lấy thông tin 3 nhân viên lớn tuổi nhất theo dob trong bảng Employee.(5 điểm)
select  emp_id,emp_name, dob , email , phone , dept_id
from employee 
order by dob asc
limit 3;

-- Hiển thị thông tin các sản phẩm (project_id, project_name) từ bảng Project, 
-- bỏ qua 1 bản ghi đầu tiên và lấy 3 bản ghi tiếp theo .(5 điểm)
select project_id,project_name
from project 
limit 3 offset 1;

--  Phần 3
-- Hiển thị danh sách đơn hàng gồm: assignment_id, emp_name , project_name  và role. Chỉ lấy những đơn hàng có hours_worked lớn hơn 100. (5 điểm)
select  a.assignment_id ,  e.emp_name , p.project_name , a.role 
from project p
join assignment a
on a.project_id = p.project_id 
join employee e
on e.emp_id = a.emp_id 
where a.hours_worked > 100;

-- Liệt kê tất cả các phòng ban trong hệ thống gồm: dept_id, dept_name và emp_name tương ứng (nếu có). 
-- Kết quả phải bao gồm cả những phòng ban chưa có nhan viên nào. (5 điểm)
select  d.dept_id , d.dept_name , e.emp_name
from department d
left join employee e
on d.dept_id = e.dept_id ;

-- Tính tổng số giờ làm việc cho từng dự án. Kết quả hiển thị 2 cột: project_name và Total_Hours. (5 điểm)
select  project_name , datediff(end_date , start_date)*24 as Total_Hours
from project ;

-- Thống kê số lượng nhân viên của mỗi phòng ban. Hiển thị dept_name và Employee_Count.
--  Chỉ hiện những phòng ban có từ 2 nhân viên trở lên.(5 điểm)
select  d.dept_name , count(e.emp_name) as Employee_Count
from department d
join employee e
on d.dept_id = e.dept_id 
group by d.dept_id;

-- Lấy thông tin chi tiết các nhân viên (emp_name, email) đã tham gia các dự án có ngân sách cao hơn 50000.(5 điểm)
select e.emp_name ,  e.email
from employee e 
join assignment a
on e.emp_id = a.emp_id 
join project p 
on a.project_id = p.project_id
where budget > 50000;

-- Hiển thị emp_name và role của những nhân viên thuộc phòng ban 'IT' và đang tham gia vào dự án 'Website Redesign'. (5 điểm)
select e.emp_name , a.role 
from project p
join assignment a
on p.project_id = a.project_id 
join employee e
on a.emp_id = e.emp_id
join department d
on d.dept_id = e.dept_id
where p.project_name = 'Website Redesign' and dept_name = 'IT';

-- Hiển thị thông tin tổng hợp gồm: emp_id, emp_name, dept_name, project_name và hours_worked. (5 điểm)
select e.emp_id , e.emp_name , d.dept_name , p.project_name , a.hours_worked
from project p
join assignment a
on p.project_id = a.project_id 
join employee e
on a.emp_id = e.emp_id
join department d
on d.dept_id = e.dept_id;
