create database Company
 
 use Company

 Create Table Employee (Employee_ID int primary key,Fname varchar(20) not null,Lname varchar(20) not null, 
						BoD date not null, Gender varchar (10) not null, supervisor_ID int,
						foreign key (supervisor_ID) REFERENCES Employee(Employee_ID))

Create Table Department (Department_Num int primary key, Department_Name varchar(30) not null,
						 Manager_ID int, foreign key (Manager_ID) REFERENCES Employee(Employee_ID), HireDate date not null)

Create Table Department_Location (Department_Num int, Department_Location varchar(30), 
			primary key(Department_Num, Department_Location), foreign key (Department_Num) REFERENCES Department(Department_Num))

Alter Table Employee Add Department_Num int;

Alter Table Employee Add Constraint fk_Employee_Dep Foreign key (Department_Num) REFERENCES Department(Department_Num)

Create Table Project (Pnum int primary key, Pname varchar(30), loc varchar(30), Department_Num int, Foreign key (Department_Num) REFERENCES Department(Department_Num))

Create Table Working_Hours (Employee_ID int, Pnum int, Working_Hours time, primary key(Employee_ID, Pnum), Foreign key(Employee_ID) REFERENCES Employee(Employee_ID), Foreign key (Pnum) REFERENCES Project(Pnum))


Create table Dependet (Dname int , Bod Date, gender varchar(10), Employee_ID int, primary key(Dname, Employee_ID), Foreign key (Employee_ID) REFERENCES Employee(Employee_ID))