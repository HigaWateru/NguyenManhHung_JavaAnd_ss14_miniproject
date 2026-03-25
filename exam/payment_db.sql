-- create database payment_db;
use payment_db;

create table Accounts(
	AccountId varchar(10) primary key,
    FullName nvarchar(50),
    Balance decimal(18,2)
);

insert into Accounts 
values
	("ACC01", "Nguyen Van A", 5000), ("ACC02", "Tran Thi B", 2000);
    
delimiter //
create procedure sp_UpdateBalance(
	Id varchar(10), 
    Amount decimal (18,2)
)
begin
	update Accounts set Balance = Balance + Amount where AccountId = Id;
end //
delimiter ;