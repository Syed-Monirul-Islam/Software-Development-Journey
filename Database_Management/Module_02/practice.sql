use MyDatabase;
CREATE  Table Student(
Roll char(4) primary key,
Name varchar(50),
Marks Double
);

insert into Student
 (Roll,Name, Marks) values(1, 'Moni', 65);
 
 insert into Student
 (Roll,Name, Marks) values(2, 'Boni', 75);
 
set SQL_SAFE_UPDATES =0;
 Update Student
 Set Name = 'Toni'
 where Roll =1;
 
 set SQL_SAFE_UPDATES =1;