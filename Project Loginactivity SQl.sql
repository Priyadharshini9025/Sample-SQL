create database login;
show databases;
use login;


create table users (
id int primary key,
Username varchar(50) NOT NULL,
Email varchar(1000),
created_on DATETIME NOT NULL);
show tables;
select*from users;


create table roles(
role_id int primary key auto_increment, 
role_name varchar(30),
created_on Date);
show tables;
select*from roles;

create table users_roles (
user_role_id int primary key auto_increment,
user_id int,
role_id int,
created_on Date,
foreign key (user_id) references users(id),
foreign key (role_id) references roles(role_id)
);
show tables;
select*from users_roles;

insert into users values 
(5,'priya','priya@gmail.com',Now()),
(2,'prem','prem@gmail.com',Now()),
(3,'dinesh','dinesh@gmail.com',Now()),
(4,'dhina','dhina@gmail.com',Now());
show tables; 
select*from  users value;
insert into roles (role_name, created_on) values 
('admin',curdate()),
('user',curdate()),
('viewer',curdate()),
('auditor',curdate());
show tables;
select*from users
select*from roles;
select*from users_roles;
