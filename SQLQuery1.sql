create database OnlineStore;
use OnlineStore;
create table Users(
id int primary key,
name varchar(25),
email nvarchar(50) unique not null,
);

create table Products(
id int primary key,
name varchar(50),
price decimal(10,2) not null,
);

create table Orders(
id int primary key,
orderDate datetime default CURRENT_TIMESTAMP,
usersId int,
foreign key(usersId) references Users(id)
);

create table ProductsOfOrder(
productId int,
orderId int,
primary key(productId,orderId),
foreign key (productId) references Products(id),
foreign key (orderId) references Orders(id),
);

create table Categories(
id int primary key,
name varchar(20),
);

Alter table Products 
add categoryId int 
foreign key(categoryId) references Categories(id);

create table Employees (
id int primary key,
name varchar(50),
managerId int,
foreign key(managerId) references Employees(id)
);

alter table Users 
add phone int ;
alter table Users 
drop column phone;

alter table Users 
alter column name varchar(50);

create table Customers(
id int primary key,
name varchar(50) not null,
phone int 
);

create table Payments(
id int primary key ,
orderId int, 
foreign key (orderId) references Orders(id)
);

create table Students(
id int primary key ,
name varchar(50) unique
);

create table Courses(
id int primary key ,
title varchar(50),
semester int,
);

create table CoursesForStudents(
stdId int ,
courseId int,
primary key (stdId,courseId),
foreign key (stdId) references Students(id),
foreign key (courseId) references Courses(id),
);

create table Logs(
id int primary key,
message varchar,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
);
truncate table Logs;

alter table Courses drop column semester;

drop table logs;

create table ex1(
id int primary key auto increment,
name varchar(40)
);
create table ex2(
id int  not null ,
name varchar(100)
);

create table Books(
id int primary key,
title varchar(20),
price decimal,
);

create table Authors(
id int primary key,
name varchar(40),
);

alter table Books
add authorId int,
foreign key (authorId) references Authors(id);

create table IDs(
id int primary key 
);

create table ex3(
num int ,
name varchar(20),
  dateOfDay date,
);
create table First(
id int,
name varchar,
);
alter table First 
add unique(id);

