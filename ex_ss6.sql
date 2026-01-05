-- EX1
create table customers (
    customer_id int primary key,
    full_name varchar(255) not null,
    city varchar(255)
);
create table orders (
    order_id int primary key,
    customer_id int not null,
    order_date date not null,
    status enum('pending', 'completed', 'cancelled') not null,
    foreign key (customer_id) references customers(customer_id)
);
insert into customers (customer_id, full_name, city) values
(1, 'nguyen van a', 'ha noi'),
(2, 'tran thi b', 'tp.hcm'),
(3, 'le van c', 'da nang'),
(4, 'pham thi d', 'ha noi'),
(5, 'hoang van e', 'hai phong');
insert into orders (order_id, customer_id, order_date, status) values
(101, 1, '2024-01-10', 'completed'),
(102, 1, '2024-01-15', 'pending'),
(103, 2, '2024-02-01', 'completed'),
(104, 3, '2024-02-05', 'cancelled'),
(105, 4, '2024-02-10', 'completed');

select 
    o.order_id,
    c.full_name,
    o.order_date,
    o.status
from orders o
join customers c on o.customer_id = c.customer_id;

select 
    c.customer_id,
    c.full_name,
    count(o.order_id) as total_orders
from customers c
left join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.full_name;

select 
    c.customer_id,
    c.full_name,
    count(o.order_id) as total_orders
from customers c
join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.full_name
having count(o.order_id) >= 1;

-- EX2
alter table orders
add column total_amount decimal(10,2);
update orders set total_amount = 2500000 where order_id = 101;
update orders set total_amount = 1800000 where order_id = 102;
update orders set total_amount = 3200000 where order_id = 103;
update orders set total_amount = 900000 where order_id = 104;
update orders set total_amount = 4500000 where order_id = 105;

select 
    c.customer_id,
    c.full_name,
    sum(o.total_amount) as total_spent
from customers c
join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.full_name;

select 
    c.customer_id,
    c.full_name,
    max(o.total_amount) as max_order_value
from customers c
join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.full_name;

select 
    c.customer_id,
    c.full_name,
    sum(o.total_amount) as total_spent
from customers c
join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.full_name
order by total_spent desc;

-- EX3
select 
    order_date,
    sum(total_amount) as total_revenue
from orders
where status = 'completed'
group by order_date;

select 
    order_date,
    count(order_id) as total_orders
from orders
where status = 'completed'
group by order_date;

select 
    order_date,
    sum(total_amount) as total_revenue
from orders
where status = 'completed'
group by order_date
having sum(total_amount) > 10000000;

-- EX4
create table products (
    product_id int primary key,
    product_name varchar(255) not null,
    price decimal(10,2) not null
);

create table order_items (
    order_id int not null,
    product_id int not null,
    quantity int not null,
    primary key (order_id, product_id),
    foreign key (product_id) references products(product_id)
);

insert into products (product_id, product_name, price) values
(1, 'laptop dell', 15000000),
(2, 'chuot logitech', 500000),
(3, 'ban phim co', 1200000),
(4, 'man hinh lg', 4500000),
(5, 'tai nghe sony', 2500000);

insert into order_items (order_id, product_id, quantity) values
(101, 1, 1),
(101, 2, 2),
(102, 3, 3),
(103, 4, 2),
(104, 5, 4),
(105, 1, 2);

select 
    p.product_id,
    p.product_name,
    sum(oi.quantity) as total_sold
from products p
join order_items oi on p.product_id = oi.product_id
group by p.product_id, p.product_name;

select 
    p.product_id,
    p.product_name,
    sum(oi.quantity * p.price) as revenue
from products p
join order_items oi on p.product_id = oi.product_id
group by p.product_id, p.product_name;

select 
    p.product_id,
    p.product_name,
    sum(oi.quantity * p.price) as revenue
from products p
join order_items oi on p.product_id = oi.product_id
group by p.product_id, p.product_name
having sum(oi.quantity * p.price) > 5000000;

-- EX5
select
    c.customer_id,
    c.full_name,
    count(o.order_id) as total_orders,
    sum(o.total_amount) as total_spent,
    avg(o.total_amount) as avg_order_value
from customers c
join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.full_name
having count(o.order_id) >= 3
   and sum(o.total_amount) > 10000000
order by total_spent desc;

-- EX6
select
    p.product_name,
    sum(oi.quantity) as total_quantity_sold,
    sum(oi.quantity * p.price) as total_revenue,
    avg(p.price) as avg_price
from products p
join order_items oi on p.product_id = oi.product_id
group by p.product_id, p.product_name
having sum(oi.quantity) >= 10
order by total_revenue desc
limit 5;
