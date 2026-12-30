# creating database  swiggy_db_2025

create database  swiggy_db_2025;
use  swiggy_db_2025;

CREATE TABLE users(
    user_id INT PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    signup_date DATE
);
INSERT INTO users (user_id, name, city, email, phone, signup_date)
VALUES
(1, 'Arjun Mehta', 'Mumbai', 'arjunm@gmail.com', '9876543210', '2024-01-12'),
(2, 'Priya Sharma', 'Delhi', 'priya.sharma@gmail.com', '9876501234', '2023-10-05'),
(3, 'Rahul Verma', 'Pune', 'rahulv@gmail.com', '9898989898', '2024-02-19'),
(4, 'Sarah Jones', 'Bengaluru', 'sarahj@gmail.com', '9000001111', '2023-09-11'),
(5, 'David Miller', 'Hyderabad', 'davidmiller@gmail.com', '9441235678', '2022-12-15'),
(6, 'Emily Carter', 'Chennai', 'emilyc@gmail.com', '9001234567', '2023-07-22'),
(7, 'Daniel Scott', 'Delhi', 'dscott@gmail.com', '9123456789', '2023-05-30'),
(8, 'Aisha Khan', 'Mumbai', 'aishakhan@gmail.com', '9900112233', '2024-01-04'),
(9, 'Ahmed Ali', 'Pune', 'ahmed.ali@gmail.com', '9776655443', '2023-03-07'),
(10, 'Maria Garcia', 'Hyderabad', 'mariags@gmail.com', '9445566778', '2024-05-14'),
(11, 'Carlos Ruiz', 'Kolkata', 'carlosr@gmail.com', '9800345678', '2022-11-29'),
(12, 'Riya Patel', 'Mumbai', 'riyapatel@gmail.com', '9811223344', '2024-06-10'),
(13, 'Kevin Brown', 'Delhi', 'kevinb@gmail.com', '9922334455', '2023-08-18'),
(14, 'Olivia White', 'Chennai', 'oliviaw@gmail.com', '9009988776', '2022-09-01'),
(15, 'Harsh Gupta', 'Hyderabad', 'harshg@gmail.com', '9494949494', '2024-03-26'),
(16, 'Kunal Singh', 'Bengaluru', 'kunalsingh@gmail.com', '9090123456', '2024-08-19'),
(17, 'Chloe Evans', 'Kolkata', 'chloeev@gmail.com', '9800112233', '2023-12-21'),
(18, 'Liam Wilson', 'Mumbai', 'liamw@gmail.com', '9822334455', '2022-10-09'),
(19, 'Emma Taylor', 'Pune', 'emmat@gmail.com', '9898223344', '2024-09-16'),
(20, 'Noah Brown', 'Delhi', 'noahb@gmail.com', '9911223344', '2023-11-03'),
(21, 'Arnav Rao', 'Bengaluru', 'arnavr@gmail.com', '9090909090', '2024-07-13'),
(22, 'Meera Nair', 'Chennai', 'meeranair@gmail.com', '9009009000', '2023-04-17'),
(23, 'Vivek Pillai', 'Bengaluru', 'vivekp@gmail.com', '9080706050', '2024-02-28'),
(24, 'Jason Lee', 'Hyderabad', 'jasonlee@gmail.com', '9445566000', '2023-06-25'),
(25, 'Hannah Kim', 'Mumbai', 'hannahk@gmail.com', '9833445566', '2024-04-02');

select * from users 

CREATE TABLE orderrs (
    order_id INT PRIMARY KEY,
    user_id INT,
    restaurant VARCHAR(100),
    Foods VARCHAR(50),
    order_amount DECIMAL(10,2),
    order_date DATE,
    payment_mode VARCHAR(20),
    city VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

INSERT INTO orderrs (order_id, user_id, restaurant, Foods, order_amount, order_date, payment_mode, city)
VALUES
(1, 1, 'Behrouz Biryani', 'Biryani', 520, '2024-02-15', 'UPI', 'Mumbai'),
(2, 3, 'McDonald''s', 'Fast Food', 320, '2024-03-10', 'Card', 'Pune'),
(3, 5, 'Paradise Biryani', 'Biryani', 450, '2024-01-28', 'UPI', 'Hyderabad'),
(4, 7, 'Bikanervala', 'North Indian', 280, '2023-12-05', 'Cash', 'Delhi'),
(5, 10, 'Domino''s', 'Pizza', 690, '2024-06-12', 'UPI', 'Hyderabad'),
(6, 12, 'KFC', 'Fast Food', 410, '2024-07-08', 'Card', 'Mumbai'),
(7, 14, 'Subway', 'Healthy', 360, '2023-10-11', 'UPI', 'Chennai'),
(8, 15, 'Shah Ghouse', 'Biryani', 510, '2024-04-02', 'UPI', 'Hyderabad'),
(9, 18, 'Barbeque Nation', 'BBQ', 900, '2023-11-19', 'Card', 'Mumbai'),
(10, 2, 'Haldiram''s', 'North Indian', 340, '2024-01-18', 'Cash', 'Delhi'),
(11, 19, 'Burger King', 'Fast Food', 330, '2024-09-17', 'UPI', 'Pune'),
(12, 20, 'Moti Mahal', 'North Indian', 420, '2024-03-25', 'Card', 'Delhi'),
(13, 22, 'Saravana Bhavan', 'South Indian', 260, '2023-05-22', 'UPI', 'Chennai'),
(14, 23, 'Meghana Foods', 'Biryani', 580, '2024-03-01', 'UPI', 'Bengaluru'),
(15, 25, 'Wow! Momo', 'Snacks', 310, '2024-04-18', 'Card', 'Mumbai'),
(16, 4, 'KFC', 'Fast Food', 450, '2023-10-02', 'UPI', 'Bengaluru'),
(17, 6, 'Domino''s', 'Pizza', 700, '2024-02-12', 'Card', 'Chennai'),
(18, 8, 'Natural Ice Cream', 'Dessert', 260, '2024-01-20', 'Cash', 'Mumbai'),
(19, 9, 'McDonald''s', 'Fast Food', 310, '2023-09-03', 'UPI', 'Pune'),
(20, 11, 'Food Plaza', 'North Indian', 290, '2022-12-28', 'UPI', 'Kolkata'),
(21, 13, 'Burger King', 'Fast Food', 380, '2024-02-14', 'Cash', 'Delhi'),
(22, 16, 'Empire', 'Biryani', 620, '2024-08-21', 'UPI', 'Bengaluru'),
(23, 17, 'KFC', 'Fast Food', 420, '2023-12-29', 'Card', 'Kolkata'),
(24, 21, 'Shiv Sagar', 'South Indian', 270, '2024-07-22', 'UPI', 'Bengaluru'),
(25, 24, 'Pista House', 'Biryani', 490, '2023-06-28', 'UPI', 'Hyderabad'),
(26, 5, 'Karachi Bakery', 'Snacks', 250, '2024-02-02', 'Cash', 'Hyderabad'),
(27, 7, 'Wow! China', 'Chinese', 410, '2024-01-15', 'Card', 'Delhi'),
(28, 14, 'Tea Shop', 'Beverages', 150, '2023-09-15', 'Cash', 'Chennai'),
(29, 3, 'Oven Story', 'Pizza', 580, '2024-03-18', 'UPI', 'Pune'),
(30, 10, 'Cream Stone', 'Dessert', 340, '2024-06-05', 'UPI', 'Hyderabad');

select * from orderrs;

# 1) Display all users from Mumbai.
select * from users
where city = 'Mumbai';

# 2) Show all orders where the order amount is greater than ₹500.
select * from orderrs
where order_amount > 500;

# 3) Find all orders paid using UPI.
select * from orderrs 
where payment_mode = 'UPI';

# 4) Display the names of all restaurants that served Biryani.
SELECT restaurant
FROM orderrs
WHERE Foods = 'Biryani';

# 5) Count the total number of users.
select COUNT(user_id) AS total_users
FROM users;

# 6) Count the total number of orders.
select count(order_id) as Total_orders
from orderrs

# 7) Find the highest order amount.
select order_amount
from orderrs order by order_amount desc

Select MAX(order_amount) AS Highest_amount
FROM orderrs;

# 8) Find the lowest order amount.
Select min(order_amount) AS lowest_amount
FROM orderrs;

# 9) Find the average order amount.
Select avg(order_amount) AS Average_amount
FROM orderrs;

# 10) Display all unique cities from the users table.
SELECT DISTINCT city
FROM users;

# 11) Find all users who signed up in 2024.
SELECT *
FROM users
WHERE YEAR(signup_date) = 2024;

# 12) Display all Pizza orders.
select Foods
from orderrs
where Foods = 'Pizza'

# 13) Find all orders placed after 1 March 2024.
select *
from orderrs
where order_date > '2024-03-01';

select order_date
from orderrs
where order_date > '2024-03-01';

# 14) Show all Cash payment orders.
select *
from orderrs
where payment_mode = 'cash';

# 15) Find the total revenue generated.
SELECT SUM(order_amount) AS total_revenue
FROM orderrs;


# 16) Find total revenue generated by each city.
SELECT city,
       SUM(order_amount) AS total_revenue
FROM orderrs
GROUP BY city;

# 17) Count orders placed in each city.

select city,
count(order_id) as Total_orders
from orderrs
group by city;

# 18) Find the average order amount for each restauran.
select restaurant,
avg(order_amount) as Average_Amount_of_each_Rest
from orderrs
group by restaurant;

# 19) Count how many times each payment mode was used.

select payment_mode,
count(order_id) as total_orders
from orderrs
group by payment_mode;

# 20) Find the restaurant with the highest total revenue.

select restaurant,
sum(order_amount) as total_revenue
from orderrs
group by restaurant
order by total_revenue desc;

# 21) Find the most ordered food category.

SELECT Foods,
       COUNT(order_id) AS total_orders
FROM orderrs
GROUP BY Foods
ORDER BY total_orders DESC;

# 22) Find total revenue generated from each food category.

select foods,
sum(order_amount) as total_revenue
from orderrs
group by foods
order by total_revenue desc;

# 23) Display restaurants having more than one order.

select restaurant,
count(order_id) as total_orders
from orderrs
group by restaurant
having count(order_id) > 1;


# 24) Display cities where total revenue is greater than ₹1000.

SELECT city,
       SUM(order_amount) AS total_revenue
FROM orderrs
GROUP BY city
HAVING SUM(order_amount) > 1000;

# 25) Find average order value city-wise.

select city,
avg(order_amount) as Average_value_City_wise
from orderrs
group by city;

# 26) Find total orders for each payment mode.

select payment_mode,
count(order_id) as total_orders
from orderrs
group by payment_mode;

# 27) Find the maximum order amount for every city.
select city,
max(order_amount) as Max_order_Amount
from orderrs
group by city;

# 28) Find the minimum order amount for every city.
select city,
min(order_amount)as Minimum_orderAmount
from orderrs
group by city;


# 29) Find total revenue restaurant-wise.

select restaurant,
sum(order_amount) as Total_Revenue
from orderrs
group by restaurant;

select sum(order_amount) from orderrs

#30) Find restaurants whose average order amount is greater than ₹500.

SELECT restaurant,
       AVG(order_amount) AS average_order_amount
FROM orderrs
GROUP BY restaurant
HAVING AVG(order_amount) > 500;

# 31) Find cities where the total number of orders is greater than 3.

select city,
count(order_id) as Total_No_of_orders
from orderrs
group by city
having count(order_id) > 3;

# 32) Find payment modes where total revenue is greater than ₹2000.

select payment_mode,
sum(order_amount) as total_revenue
from orderrs
group by payment_mode
having sum(order_amount) >2000;


# 33) Find cities where the average order amount is less than ₹400.

select city,
avg(order_amount) as Average_orderAmount
from orderrs
group by city
having avg(order_amount) < 400;

# 34) Find restaurants that have received exactly 2 orders.

select restaurant,
count(order_id) as Received_orders
from orderrs
group by restaurant
having count(order_id) = 2;

# 35) Find food categories whose total revenue is greater than ₹1000.

select foods,
sum(order_amount) as Total_Revenue
from orderrs
group by foods
having sum(order_amount) > 1000;

# 36) Display the user's name along with the restaurant they ordered from.

SELECT users.name,
       orderrs.restaurant
FROM users
INNER JOIN orderrs
ON users.user_id = orderrs.user_id;

# In Alias :
select u.name,
	   o.restaurant
from users as u
inner join orderrs as o
on u.user_id = o.user_id;

# 37) Display the user's name, city, and payment mode for every order.

SELECT users.name,
       users.city,
       orderrs.payment_mode
FROM users
INNER JOIN orderrs
ON users.user_id = orderrs.user_id;

# In Alias :
select u.name,
	   u.city,
       o.payment_mode
from users as u
inner join orderrs as o
on u.user_id = o.user_id;

# 38) Display each user's name, restaurant, and order date.

SELECT users.name,
       orderrs.restaurant,
       orderrs.order_date
FROM users
INNER JOIN orderrs
ON users.user_id = orderrs.user_id;

# In Alias :
select u.name,
	   o.restaurant,
       o.order_date
from users as u
inner join orderrs as o
on u.user_id = o.user_id;

# 39) Display the user's name, city, restaurant, and order amount for orders placed in Delhi.

SELECT users.name,
       users.city,
       orderrs.restaurant,
       orderrs.order_amount
FROM users
INNER JOIN orderrs
ON users.user_id = orderrs.user_id
WHERE users.city = 'Delhi';

# In Alias :
select u.name,
	   u.city,
       o.restaurant,
       o.order_amount
from users as u
inner join orderrs as o
on u.user_id = o.user_id
where u.city = 'Mumbai';

# 40) Display the names of users who placed orders above ₹500.

SELECT users.name,
       orderrs.order_amount
FROM users
INNER JOIN orderrs
ON users.user_id = orderrs.user_id
WHERE orderrs.order_amount > 500;

# In Alias :
select u.name,
	   o.order_amount
from users as u
inner join orderrs as o
on u.user_id = o.user_id
where o.order_amount > 500;

# 41) Display the names of users who placed orders using UPI and show their order amount.

SELECT users.name,
	   orderrs.payment_mode,
       orderrs.order_amount
FROM users
INNER JOIN orderrs
ON users.user_id = orderrs.user_id
WHERE orderrs.payment_mode = 'UPI';

# In Alias :
select u.name,
	   o.payment_mode,
       o.order_amount
from users as u
inner join orderrs as o
on u.user_id = o.user_id
where o.payment_mode = 'UPI';       

# 42) Find the total amount spent by each user.

select users.name,
	   sum(orderrs.order_amount) as total_spent
from users
inner join orderrs
on users.user_id = orderrs.user_id
group by users.name;       

# In Alias :
select u.name,
	   sum(o.order_amount) as total_spent
from users as u
inner join orderrs as o
on u.user_id = o.user_id
group by u.name;
       
# 43) Find the total number of orders placed by each city.

select users.city,
	 count(orderrs.order_id) as total_numbers_of_orders
from users
inner join orderrs 
on users.user_id = orderrs.user_id
group by users.city;     
     
# In Alias :
select u.city,
       count(o.order_id) as total_numbers_of_orders
from users as u
inner join orderrs as o
on u.user_id = o.user_id
group by u.city;

# 44) Find the total revenue generated by each restaurant in each city.

select users.city,
	   orderrs.restaurant,
sum(orderrs.order_amount) as total_revenue
from users
inner join orderrs 
on users.user_id = orderrs.user_id
group by users.city,
orderrs.restaurant;     

# In Alias :
select u.city,
	   o.restaurant,
sum(o.order_amount) as total_revenue
from users as u
inner join orderrs as o
on u.user_id = o.user_id
group by u.city,
	     o.restaurant;
         
# 45) Find users whose total spending is greater than ₹800.

select users.name,
sum(orderrs.order_amount) as total_spending
from users
inner join orderrs
on users.user_id = orderrs.user_id
group by users.name
having sum(orderrs.order_amount) > 800;

# In Alias :
select u.name,
sum(o.order_amount) as total_spending
from users as u
inner join orderrs as o
on u.user_id = o.user_id
group by u.name
having sum(o.order_amount) > 800;

# 46) Find cities where the total order revenue is greater than ₹1,500.

select users.city,
sum(orderrs.order_amount) as total_order_revenue
from users 
inner join orderrs
on users.user_id = orderrs.user_id
group by users.city
having sum(orderrs.order_amount) > 1500;
	   
# In Alias :
select u.city,
sum(o.order_amount) as total_order_revenue
from users as u 
inner join orderrs as o
on u.user_id = o.user_id
group by u.city
having sum(o.order_amount) > 1500;

# 47) Find users who have placed more than 1 order.

select users.name,
count(orderrs.order_id) as Placed_orders
from users
inner join orderrs
on users.user_id = orderrs.user_id
group by users.name
having count(orderrs.order_id) >1;

# In Alias :
select u.name,
count(o.order_id) as Placed_orders
from users as u
inner join orderrs as o
on u.user_id = o.user_id
group by u.name
having count(o.order_id) >1;

# 48) Find restaurants whose total revenue is greater than ₹1,000.

select orderrs.restaurant,
sum(orderrs.order_amount) as total_revenue
from orderrs
group by orderrs.restaurant
having sum(orderrs.order_amount) > 1000;

# 49) Find the average order amount for each user and display only users whose average order amount is greater than ₹400.

select users.name,
avg(orderrs.order_amount) as Average_Order_Amount_for_each_user
from orderrs
inner join users
on users.user_id = orderrs.user_id
group by users.name
having avg(orderrs.order_amount) > 400 ;

# In Alias :
select u.name,
avg(o.order_amount) as Average_Order_Amount_for_each_user
from orderrs as o
inner join users as u
on u.user_id = o.user_id
group by u.name
having avg(o.order_amount) > 400 ;

# 50) Find the city with the highest total revenue.

select users.city,
sum(orderrs.order_amount) as Highest_Total_Revenue
from users
inner join orderrs
on users.user_id = orderrs.user_id
group by users.city
order by Highest_Total_Revenue desc
limit 1;

# In Alias :
select u.city,
sum(o.order_amount) as Highest_Total_Revenue
from users as u
inner join orderrs as o
on u.user_id = o.user_id
group by u.city
order by Highest_Total_Revenue desc
limit 1;

# 51) Find the restaurant with the highest average order amount.

select orderrs.restaurant,
avg(orderrs.order_amount) as Highest_Average_order_amount
from orderrs
group by orderrs.restaurant
order by Highest_Average_order_amount desc
limit 1;

# 52) Display the names of users who placed orders after 1 March 2024, along with the restaurant name and order date.

select users.name,
	   orderrs.restaurant,
       orderrs.order_date
from users
inner join orderrs
on users.user_id = orderrs.user_id
where order_date > '2024-03-01';

# 53) Display the names of users who placed Biryani orders using UPI. Also show the restaurant and order amount.
       
SELECT users.name,
       orderrs.restaurant,
       orderrs.order_amount
FROM users
INNER JOIN orderrs
ON users.user_id = orderrs.user_id
WHERE orderrs.foods = 'Biryani'
AND orderrs.payment_mode = 'UPI';

# 54) Display the names of users who ordered either Biryani or Pizza. Also show the restaurant and order amount.

select users.name,
	   orderrs.restaurant,
       orderrs.order_amount
from users
inner join orderrs
on users.user_id = orderrs.user_id
where orderrs.foods = 'Biryani' or 'Pizza';
 
# 55) Display the names of users who placed orders between ₹300 and ₹600. Also show the restaurant and order amount.

select users.name,
	   orderrs.restaurant,
       orderrs.order_amount
from users
inner join orderrs
on users.user_id = orderrs.user_id
where order_amount between 300 and 600;

# 56) Display the names of users from Delhi who placed orders above ₹400. Also show the restaurant and order amount.

select users.name,
	   users.city,
       orderrs.restaurant,
       orderrs.order_amount
from users
inner join orderrs
on users.user_id = orderrs.user_id
where users.city = 'Delhi' and orderrs.order_amount > 400;

# 57) Find users who have never placed an order.

select users.name
from users
left join orderrs
on users.user_id = orderrs.user_id
where orderrs.order_id is null;

# 58) Find the highest spending customer.

select users.name,
sum(orderrs.order_amount) as Highest_spending_customer
from users
inner join orderrs
on users.user_id = orderrs.user_id
group by  users.name
order by Highest_spending_customer desc
limit 1;

# 59) Display each user's first order date.

select users.name,
min(orderrs.order_date)  as first_date_orders
from users
inner join orderrs
on users.user_id = orderrs.user_id
group by users.name;

# 60) Display each user's latest order date.

select users.name,
max(orderrs.order_date) as lastest_order_date
from users
inner join orderrs
on users.user_id = orderrs.user_id
group by users.name
HAVING MAX(orderrs.order_date) > '2024-06-01';

# 61) Find users city who ordered from Domino's.

select users.name,
	   users.city,
	   orderrs.restaurant
from users
inner join orderrs
on users.user_id = orderrs.user_id
where orderrs.restaurant = 'Domino''s';

# 62) Find the names of users who have ordered from more than one different restaurant.

SELECT users.name,
       COUNT(DISTINCT orderrs.restaurant) AS different_restaurants
FROM users
INNER JOIN orderrs
ON users.user_id = orderrs.user_id
GROUP BY users.name
HAVING COUNT(DISTINCT orderrs.restaurant) > 1;

# 63) Find the users and City who have placed the maximum number of orders.

select orderrs.user_id,
	   orderrs.city,
count(orderrs.order_id) as Max_Orders
from orderrs
group by orderrs.user_id, orderrs.city
order by Max_orders desc
limit 1;

# 64) Find the restaurant that received the highest number of orders.

SELECT orderrs.restaurant,
       COUNT(orderrs.order_id) AS Highest_No_of_orders
FROM orderrs
GROUP BY orderrs.restaurant
ORDER BY Highest_No_of_orders DESC
LIMIT 5;

# 65) Find the user who has spent the most money on order.

select users.name,
sum(orderrs.order_Amount) as most_money_spent_by
from orderrs
inner join users
on users.user_id = orderrs.user_id
group by users.name
order by most_money_spent_by desc
limit 5;	

# 66) Find the users whose total order amount is greater than the average order amount of all orders.

select * from orderrs
where order_Amount > (select avg(order_amount)
from orderrs );

# 67) Find all orders whose order amount is equal to the highest order amount in the entire orders table

select * from orderrs
where order_amount - (select max(order_amount)
from orderrs);

# 68) Find the users who have placed at least one order from "KFC".

select * from users
where user_id in (select(user_id)
from orderrs
where restaurant = 'KFC');

# 69) Find the users who have NEVER ordered from KFC.

select * from users
where user_id not in (select(user_id)
from orderrs
where restaurant = 'KFC');

# 70) Find all orders where the order amount is greater than the average order amount of that particular user.

select * from orderrs o1
where o1.order_amount > (select avg(o2.order_amount) from orderrs o2
where o1.user_id = o2.user_id );

# 71) Find users who have placed more than 1 orders.

select * from users
where (select count(orderrs.order_id)
from orderrs
where users.user_id = orderrs.user_id ) > 1;

SELECT user_id, COUNT(order_id) AS total_orders
FROM orderrs
GROUP BY user_id;

# 72) Find the Restaurant Revenue Classification using CASE WHEN

SELECT restaurant,
SUM(order_amount) AS total_revenue,
CASE WHEN SUM(order_amount) > 1000 THEN 'High Revenue' WHEN SUM(order_amount) >= 500 THEN 'Medium Revenue'ELSE 'Low Revenue'
END AS revenue_category
FROM orderrs
GROUP BY restaurant;


# 73) Write an SQL query to combine the city names from the users and orderrs tables and display each city only once.
# UNION

SELECT city
FROM users
UNION
SELECT city
FROM orderrs;

# 74) Write an SQL query to find pairs of different users living in the same city. Display both users' names and their common city.
# SELF JOIN
# IN Alias

SELECT u1.name AS user_1, u2.name AS user_2, u1.city
FROM users u1
JOIN users u2
ON u1.city = u2.city
AND u1.user_id < u2.user_id;
    
# 75) Find users whose names start with the letter 'A'.
# : LIKE operator
    
SELECT *
FROM users
WHERE name LIKE 'A%';

# 76) Write an SQL query to calculate the total number of orders placed in each month.
# MONTH() and MONTHNAME() date functions

SELECT
MONTHNAME(order_date) AS month_name,
COUNT(order_id) AS total_orders
FROM orderrs
GROUP BY MONTH(order_date), MONTHNAME(order_date)
ORDER BY MONTH(order_date);

# 77) Display each user's name, signup date, first order date, and the number of days taken to place their first order.
# DATEDIFF() + Subquery

SELECT name,
signup_date,
(SELECT MIN(orderrs.order_date)
FROM orderrs
WHERE orderrs.user_id = users.user_id) AS first_order_date,
DATEDIFF((SELECT MIN(orderrs.order_date)
FROM orderrs
WHERE orderrs.user_id = users.user_id ), signup_date) AS days_to_first_order
FROM users
WHERE user_id IN (SELECT user_id
FROM orderrs);

# 78) Write an SQL query to display all restaurant names in uppercase and lowercase formats.
# String Functions – UPPER() and LOWER()

SELECT DISTINCT restaurant,
UPPER(restaurant) AS uppercase_name,
LOWER(restaurant) AS lowercase_name
FROM orderrs;

# 79) Write an SQL query to display each unique restaurant name and its character length.
# String Function – LENGTH()

SELECT DISTINCT restaurant,
LENGTH(restaurant) AS restaurant_name_length
FROM orderrs
ORDER BY restaurant_name_length DESC;

# 80) Write an SQL query to display each unique food item and its first three characters.
# String Function – LEFT()

SELECT DISTINCT Foods,
LEFT(Foods, 3) AS first_three_characters
FROM orderrs;

# 81) Write an SQL query to display each unique food item and its last three characters.
# String Function – RIGHT()

SELECT DISTINCT Foods,
RIGHT(Foods, 3) AS last_three_characters
FROM orderrs;

# 82) Write an SQL query to display food names after removing leading and trailing spaces. 
# String Function – TRIM()

SELECT DISTINCT Foods,
TRIM(Foods) AS cleaned_food_name
FROM orderrs;

# 83) Write an SQL query to display each unique food item after replacing spaces with hyphens (-).
# String Function – REPLACE()

SELECT DISTINCT Foods,
REPLACE(Foods, ' ', '-') AS modified_food_name
FROM orderrs;

# 84) Write an SQL query to calculate total order revenue for each quarter of every year.
# Date Functions – QUARTER()

SELECT YEAR(order_date) AS order_year,
QUARTER(order_date) AS order_quarter,
    SUM(order_amount) AS total_revenue
FROM orderrs
GROUP BY YEAR(order_date),
      QUARTER(order_date)
ORDER BY order_year, order_quarter;
    
# 85) Write an SQL query to display each day of the week and the total number of orders placed on that day.
# Date Function – DAYNAME()

SELECT DAYNAME(order_date) AS day_name,
		COUNT(order_id) AS total_orders
FROM orderrs
GROUP BY DAYOFWEEK(order_date),DAYNAME(order_date)
ORDER BY DAYOFWEEK(order_date);
    
# 86) Write an SQL query to calculate the highest order amount for each payment mode, but display the maximum amount only for orders above ₹500. Otherwise, display 0.
# Conditional Aggregation using CASE WHEN

SELECT payment_mode,
MAX(CASE WHEN order_amount > 500 THEN order_amount ELSE 0 END) AS highest_order_above_500
FROM orderrs
GROUP BY payment_mode;

# 87) Write an SQL query to display each order's ID, restaurant, order amount, and rank based on order amount from highest to lowest.
# RANK() Window Function

SELECT order_id, restaurant, order_amount,
RANK() OVER (ORDER BY order_amount DESC) AS order_rank
FROM orderrs;

# 88) Write an SQL query to rank orders separately within each city and display the top 3 ranks.
# DENSE_RANK() with PARTITION BY

SELECT order_id, city, restaurant, order_amount,
DENSE_RANK() OVER (PARTITION BY city ORDER BY order_amount DESC) AS city_rank
FROM orderrs
QUALIFY city_rank <= 3;

# 89) Write an SQL query to display each order's ID, order date, order amount, and cumulative revenue up to that order date.
# SUM() OVER() – Running Total

SELECT order_id, order_date, order_amount,
SUM(order_amount) OVER (ORDER BY order_date, order_id) AS running_total
FROM orderrs;

# 90) Write an SQL query to display each order's ID, order date, order amount, and the previous order's amount based on order date.
# LAG() Window Function

SELECT order_id, order_date, order_amount,
LAG(order_amount) OVER (ORDER BY order_date, order_id) AS previous_order_amount
FROM orderrs;

# 91) Write an SQL query to display each order's ID, order date, order amount, and the next order's amount based on order date.
# LEAD() Window Function

SELECT order_id, order_date, order_amount,
LEAD(order_amount) OVER (ORDER BY order_date, order_id) AS next_order_amount
FROM orderrs;

# 92) Write an SQL query to calculate each user's total spending and display only users whose total spending exceeds ₹1,000.
# CTE – WITH Clause

WITH user_spending AS (
SELECT user_id,
SUM(order_amount) AS total_spending
FROM orderrs
GROUP BY user_id
)
SELECT users.name, user_spending.total_spending
FROM users
JOIN user_spending
ON users.user_id = user_spending.user_id
WHERE user_spending.total_spending > 1000;

# 93) Write an SQL query to display each user's highest-value order, including user name, restaurant, order amount and order ID.
# CTE + ROW_NUMBER() Window Function

WITH ranked_orders AS (
SELECT user_id, order_id, restaurant, order_amount,
ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY order_amount DESC, order_id) AS row_num
FROM orderrs
)
SELECT users.name, ranked_orders.order_id, ranked_orders.restaurant, ranked_orders.order_amount
FROM users
JOIN ranked_orders
ON users.user_id = ranked_orders.user_id
WHERE ranked_orders.row_num = 1;

# 94) Write an SQL query to display every user's name and total spending. If a user has not placed any order, display 0 instead of NULL.
# CTE + LEFT JOIN + COALESCE()

WITH user_spending AS (
SELECT user_id, 
SUM(order_amount) AS total_spending
FROM orderrs
GROUP BY user_id
)
SELECT users.user_id, users.name,
COALESCE(user_spending.total_spending, 0) AS total_spending
FROM users
LEFT JOIN user_spending
ON users.user_id = user_spending.user_id;
    
# 95) Write an SQL query to calculate the revenue generated by each payment mode and its percentage contribution to the overall revenue.
# Aggregate Subquery + Percentage Calculation

SELECT payment_mode,
SUM(order_amount) AS payment_revenue,
ROUND(SUM(order_amount) * 100.0 / (SELECT SUM(order_amount) FROM orderrs),2) AS revenue_percentage
FROM orderrs
GROUP BY payment_mode
ORDER BY revenue_percentage DESC;

# 96) Write an SQL query to display restaurant names and their average order value, but only include restaurants whose average order value is greater than the overall average order value.
# Subquery + Aggregate Functions

SELECT restaurant,
ROUND(AVG(order_amount), 2) AS average_order_value
FROM orderrs
GROUP BY restaurant
HAVING AVG(order_amount) > (
SELECT AVG(order_amount)
FROM orderrs
)
ORDER BY average_order_value DESC;

# 97) Write an SQL query to display each user's name, total spending, and percentage contribution to the overall revenue.
# Window Function – SUM() OVER() + Percentage Calculation

WITH user_revenue AS (
SELECT user_id,
SUM(order_amount) AS total_spending
FROM orderrs
GROUP BY user_id
)
SELECT users.name, user_revenue.total_spending,
ROUND(user_revenue.total_spending * 100.0 / SUM(user_revenue.total_spending) OVER (),2) AS revenue_percentage
FROM users
JOIN user_revenue
ON users.user_id = user_revenue.user_id
ORDER BY revenue_percentage DESC;

# 98) Write an SQL query to find users who have placed orders from multiple cities. Display their user ID, name, and number of distinct cities.
# COUNT(DISTINCT) + GROUP BY + HAVING    

SELECT users.user_id, users.name,
COUNT(DISTINCT orderrs.city) AS total_cities
FROM users
JOIN orderrs
ON users.user_id = orderrs.user_id
GROUP BY users.user_id, users.name
HAVING COUNT(DISTINCT orderrs.city) > 1;

# 99) Write an SQL query to find the most frequently ordered food item in every city. Display city, food item and order count.
# CTE + COUNT() + RANK() Window Function

WITH food_ranking AS (
SELECT city,Foods,
COUNT(*) AS total_orders,
RANK() OVER (PARTITION BY city
ORDER BY COUNT(*) DESC) AS food_rank
FROM orderrs
GROUP BY city, Foods
)
SELECT city, Foods, total_orders
FROM food_ranking
WHERE food_rank = 1;

# 100) Write an SQL query to generate a restaurant performance report showing:
# Multiple CTEs + JOIN + Aggregate Functions + CASE WHEN

WITH restaurant_summary AS (
SELECT restaurant,
COUNT(order_id) AS total_orders,
SUM(order_amount) AS total_revenue,
AVG(order_amount) AS average_order_value,
MAX(order_amount) AS highest_order
FROM orderrs
GROUP BY restaurant
)
SELECT restaurant, total_orders, total_revenue,
ROUND(average_order_value, 2) AS average_order_value,
highest_order,
CASE WHEN total_revenue > 1000 THEN 'High Revenue'
	 WHEN total_revenue >= 500 THEN 'Medium Revenue'
	 ELSE 'Low Revenue'
	 END AS performance_category
FROM restaurant_summary
ORDER BY total_revenue DESC;

# -------------------------------------------------------{COMPLETE}-----------------------------------------------------------------------
#---------------------------------------------------------{SWIGGY}------------------------------------------------------------------------
#--------------------------------------------------------{DATABASE}-----------------------------------------------------------------------
#-------------------------------------------------------{CASE STUDY}----------------------------------------------------------------------
#----------------------------------------------------{WITH 100 QUERIES}-------------------------------------------------------------------
#--------------------------------------------------------{PRACTICE}-----------------------------------------------------------------------