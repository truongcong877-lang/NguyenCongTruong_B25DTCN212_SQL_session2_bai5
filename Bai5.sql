create database e_wallet;
use e_wallet;

create table customers (
   customerId int primary key,
   customerName varchar(50) not null
);

create table wallet(
   walletId int primary key,
   balance decimal(15, 2) default 0 check (balance >= 0),
   foreign key (customerId) references customers (customerId)
);

create table transactions(
  transactionId int primary key,
  transaction_type varchar(20) not null check(transaction_type in (`Gửi tièn`, `Rút tiền`, `Thanh toán`)),
  amount decimal(15, 2) not null,
  transaction_time timestamp default CURRENT_TIMESTAMP,
  status varchar(20) default 'Pending' check(status IN ('Pending', 'Success', 'Failed')),
  foreign key (walletId) references wallet (walletId)
);