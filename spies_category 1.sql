use spice_garden;

create table categories(
category_no  int primary key,
category_name varchar (50) not null unique 
);

create table menu_items(
item_no int primary key,
item_name varchar(50) not null unique,
category_no int  ,
price decimal(10,2) not null,
availability varchar (3) default 'YES',
foreign key (category_no) references categories (category_no)
);
-- insert
INSERT INTO categories (category_no, category_name)
VALUES
(1, 'Starters'),
(2, 'Main Course'),
(3, 'Desserts');

INSERT INTO menu_items
(item_no, item_name, category_no, price, availability)
VALUES
(1, 'Chicken 65', 1, 180.00, 'Yes'),
(2, 'Veg Spring Roll', 1, 120.00, DEFAULT),
(3, 'Chicken Biryani', 2, 250.00, DEFAULT),
(4, 'Paneer Butter Masala', 2, 220.00, 'No'),
(5, 'Gulab Jamun', 3, 80.00, DEFAULT);
-- (5,'frish',3,80.00,'no'),
-- (6,'fish fry',7,80.00,DEFAULT);
-- (6,4,20.00,DEFAULT);
-- (6,'chicken 65',1,200.00,'yes')

select * from categories;
select * from menu_items;
describe categories;
describe menu_items;
-- to add column
alter table menu_items add column spice_level varchar(30);
