create database person_management;
use person_management;

create table persons (
    personid  int not null primary key,
    lastname  varchar(255) not null,
    firstname varchar(255) not null,
    email varchar(100) unique,
    address varchar(255),
    city varchar(255)
);

create table hobbies (
    id int primary key,
    name varchar(100) check (length(name) > 4),
    personid int,
    foreign key (personid) references persons(personid)
);
select * from persons;
select * from hobbies;