use mydatabase_3;

create table Student(
	
    Roll char(4) PRIMARY KEY,
    Name varchar(50) NOT NULL,
    Email varchar(100) UNIQUE,
    Address varchar(300),
    Age int check(Age>10)

);

insert into Student(Roll, Name, Email, Address,Age) values('0001','Moni','moni@fmail.com','ctg',29),
														  ('0002','Toni','toni@fmail.com','dha',19),
                                                          ('0003','Boni','boni@fmail.com','raj',39),
                                                          ('0004','Soni','soni@fmail.com','dha',49),
                                                          ('0005','Poni','poni@fmail.com','cou',59),
                                                          ('0006','Zoni','zoni@fmail.com','ctg',69);


create table Library(
	BookName varchar(50) UNIQUE,
    WhoHired_Roll varchar(4),
    foreign key (WhoHired_Roll) references Student(Roll)
    
);

create table Course(
	CourseName varchar(15),
    Univerity varchar(30),
    Credit int,
    primary key(CourseName,Univerity)
);

select *
from Student;


-- drop table Student;