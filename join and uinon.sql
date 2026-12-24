-- 1. Show the customer name, order ID and amount of every order  placed by a registered customer.
select c.customer_name,o.order_id,o.amount from customers c inner join orders o on c.customer_id=o.customer_id;

-- 2. Show the customer name, city and amount of every order above 500.
select c.customer_name,c.city,o.amount from customers c left join orders o on c.customer_id=o.customer_id where o.amount>500;

-- 3. Show the restaurant name and amount of every order.
select r.restaurant_name,o.amount from restaurants r inner join orders o on r.restaurant_id=r.restaurant_id;

-- SECTION B
-- 4. Show all customers with their order IDs and amounts, including customers who have never placed an order.
select c.customer_name,o.order_id,o.amount from customers c left join orders o on c.customer_id=o.customer_id;

-- 5. Show the names of customers who have never placed an order.
select c.customer_name,o.order_id from customers c left join orders o on c.customer_id=o.customer_id where o.order_id is null;

-- 6. Show all restaurants with the order IDs they received, including restaurants that received no order.
select r.restaurant_name,o.order_id from restaurants r left join orders o on r.restaurant_id=o.restaurant_id;

-- 7. Show the names of restaurants that have not received any order.
select r.restaurant_name,o.order_id from restaurants r left join orders o on r.restaurant_id=o.restaurant_id where o.order_id is not null;

-- SECTION C
-- 8. Show every order with the customer's name, including orders placed without a customer account. Write the customers table first and the orders table second.
select c.customer_name,o.order_id
from customers c right join orders o on c.customer_id=o.customer_id;

-- 9. Show the order ID and amount of orders placed without a customer account.
select o.order_id,o.amount,c.customer_id from orders o left join customers c on c.customer_id=o.customer_id
where c.customer_id is null;

-- 10. Show the result of question 6 again, but write the orders table first and the restaurants table second.
select o.order_id, r.restaurant_name from orders o right join restaurants r on o.restaurant_id=r.restaurant_id;

-- SECTION D
-- 11. Show each delivery partner's name with their supervisor's name.
SELECT p.partner_name, s.partner_name FROM delivery_partners p inner JOIN delivery_partners s ON p.supervisor_id = s.partner_id;
-- 12. Show the same list, but also include the partner who has no supervisor.
SELECT p.partner_name, s.partner_name FROM delivery_partners p left JOIN delivery_partners s ON p.supervisor_id = s.partner_id;

-- 13. Show the names of the delivery partners supervised by Mohan Kumar.
SELECT p.partner_name, s.partner_name FROM delivery_partners p inner JOIN delivery_partners s ON p.supervisor_id = s.partner_id where p.partner_name='mohan kumar';

-- SECTION E
-- 14. Show the name and city of all customers from the customers and old_customers tables together, with each repeated person shown only once.
select*from customers
union all
select*from old_customers;

-- 15. Show the same list again, but keep every row.
select*from customers
union 
select*from old_customers;

-- 16. Show all orders from the orders and old_orders tables together in one list, keeping every row.
select*from orders union all select*from old_orders;

-- SECTION F
-- 17. Show each customer's name with the number of orders they placed, including customers who placed none.
SELECT c.customer_name,COUNT(o.order_id) AS total_orders FROM customers c LEFT JOIN orders o ON c.customer_id = o.customer_id group by c.customer_name;

-- 18. Show each restaurant's name with the total amount of its orders,only for restaurants whose total is above 2500.
SELECT r.restaurant_name,SUM(o.amount) AS total_amount FROM restaurants r INNER JOIN orders o ON r.restaurant_id = o.restaurant_id
GROUP BY r.restaurant_id, r.restaurant_name HAVING SUM(o.amount) > 2500;