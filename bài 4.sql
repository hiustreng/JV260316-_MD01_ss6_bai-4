create table orderinfo(
    id serial primary key ,
    customer_id int,
    order_date date,
    total numeric(10,2),
    status varchar(20)
);

INSERT INTO orderinfo (customer_id, order_date, total, status)
VALUES
        (101, '2024-10-15', 650000, 'Completed'),
        (102, '2024-10-20', 450000, 'Pending'),
        (103, '2024-11-01', 1200000, 'Completed'),
        (104, '2024-10-05', 300000, 'Cancelled'),
        (105, '2024-12-12', 800000, 'Processing');

select o.id, customer_id, order_date, total, status
from orderinfo o
where total > 500000;

select id, customer_id, order_date, total, status
from orderinfo o
where order_date between  '2024-10-1' and '2024-10-31';

select id, customer_id, order_date, total, status
from orderinfo o
where status <= 'completed';

select id, customer_id, order_date, total, status
from orderinfo
order by order_date desc, id
limit 2;