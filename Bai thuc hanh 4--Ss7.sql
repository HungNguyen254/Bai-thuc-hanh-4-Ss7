create table Customers (
	Customer_id int primary key,
    Customer_name varchar(255)
);
Create table Orders(
	Order_id int primary key,
    Total_amount int,
    Customer_id int,
    foreign key (Customer_id) references Customers(Customer_id)
    
);

INSERT INTO Customers (Customer_id,  Customer_name) VALUES
(1, 'Nguyen Van Minh'),
(2, 'Tran Thi Ha');
INSERT INTO Orders (Order_id, Total_amount, Customer_id) VALUES
(101, 500, 1),
(102, 300, 1),
(103, 200, NULL);
select Customer_id from orders 
where customer_id is not null;
select c.Customer_name,o.Total_amount 
from orders as o
left join customers as c
on  c.customer_id = o.customer_id
where o.customer_id is not null