-- Email bị null/rác, thiếu not null và unique
-- Tuổi âm, thiếu check

create table customers(
	customerId int primary key,
    fullName varchar(100),
    email varchar(100),
    age int
);

alter table customers
modify email varchar(100) not null;

alter table customers
add constraint unique_email unique (email);

alter table customers
add constraint check_age check (age >= 0);
