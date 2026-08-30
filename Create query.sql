
create database FoodDelivery




--=================================================
--Customer Table
--=================================================

create table fd_customers(

	customer_id int primary key,
	customer_name varchar(255),
	contact_no varchar(15),
	email varchar(255) unique not null,
	register_date datetime,
	membership varchar(255) not null,
	
	
	
	)
--==============================================
--address table
--==============================================
create table fd_customer_addresses(
    address_id int primary key,
	customer_id int,
    address varchar(255),
    city varchar(100),
    is_default bit,
	foreign key (customer_id) references fd_customers(customer_id)
  
);	
	
--=================================================
-- Restaurant Table
--=================================================

create table fd_restaurants(
	restaurants_id int primary key,
	restaurants_name varchar(255) not null,
	address varchar(255) not null,
	location varchar(255) not null,
	opening_time time,
	closing_time time
)

--================================================
--menu_items Table
--================================================

create table fd_menu_items(
	item_id int primary key,
	item_name varchar(255) not null,
	price decimal(10,2) not null,
	category varchar(255) not null,
	restaruants_id int not null,
	foreign key (restaruants_id) references fd_restaurants(restaurants_id)
	
)



--===================================================
--order table
--===================================================

create table fd_orders(
	order_id int primary key,
	order_date date,
	customer_id int,
	payment_method varchar(255),
	amount decimal(10,2),
	payment_status varchar(255) check( payment_status in ('Success','Failed','Pending')),
	delivery_date datetime,
	Ostatus varchar(255) CHECK (Ostatus IN ('Placed','Preparing','Out for Delivery','Delivered','Cancelled')),

	foreign key (customer_id) references fd_customers(customer_id),
	

)

--===================================================
--order_items table
--===================================================

create table fd_order_items(
    order_item_id int primary key,
    order_id      int not null,
    item_id       int not null,
    quantity      int not null,
    item_price    decimal(10,2) not null, 
    foreign key (order_id) references fd_orders(order_id),
    foreign key (item_id) references fd_menu_items(item_id)
);

--===================================================
--review table
--===================================================

create table fd_reviews(
    review_id int primary key,
    customer_id int not null,
    restaurant_id int null,
    item_id int null,
    order_id int not null,
    rating int check (rating between 1 and 5),
    review_date date,
    foreign key (customer_id) references fd_customers(customer_id),
    foreign key (order_id) references fd_orders(order_id)
);
