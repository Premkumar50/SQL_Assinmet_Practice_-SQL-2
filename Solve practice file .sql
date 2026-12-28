CREATE TABLE online_store (
    order_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    customer_email VARCHAR(100) UNIQUE,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    quantity INT CHECK (quantity > 0),
    unit_price DECIMAL(10, 2) CHECK (unit_price > 0),
    discount_percent DECIMAL(5, 2) DEFAULT 0,
    payment_method VARCHAR(30),
    order_status VARCHAR(30) DEFAULT 'Pending',
    order_date DATE NOT NULL,
    delivery_date DATE,
    city VARCHAR(50),
    state VARCHAR(50),
    customer_age INT CHECK (customer_age >= 18),
    rating INT CHECK (rating BETWEEN 1 AND 5),
    is_returned BOOLEAN DEFAULT FALSE,
    seller_name VARCHAR(100)
);

INSERT INTO online_store
(customer_name, customer_email, product_name, category,
 quantity, unit_price, discount_percent, payment_method,
 order_status, order_date, delivery_date, city, state,
 customer_age, rating, is_returned, seller_name)
VALUES
('Aarav Sharma', 'aarav@gmail.com', 'Laptop', 'Electronics',
 1, 65000, 10, 'UPI', 'Delivered', '2025-01-10', '2025-01-14',
 'Bhopal', 'Madhya Pradesh', 25, 5, FALSE, 'TechWorld'),

('Priya Verma', 'priya@gmail.com', 'Smartphone', 'Electronics',
 2, 22000, 5, 'Credit Card', 'Delivered', '2025-02-15', '2025-02-18',
 'Indore', 'Madhya Pradesh', 28, 4, FALSE, 'MobileHub'),

('Rahul Patel', 'rahul@gmail.com', 'Office Chair', 'Furniture',
 1, 8500, 15, 'Cash', 'Shipped', '2025-03-05', NULL,
 'Surat', 'Gujarat', 32, 4, FALSE, 'HomeStyle'),

('Sneha Gupta', 'sneha@gmail.com', 'Headphones', 'Electronics',
 3, 2500, 0, 'UPI', 'Delivered', '2025-03-20', '2025-03-23',
 'Jaipur', 'Rajasthan', 24, 5, FALSE, 'SoundZone'),

('Vikas Singh', 'vikas@gmail.com', 'Running Shoes', 'Fashion',
 2, 3200, 10, 'Debit Card', 'Cancelled', '2025-04-01', NULL,
 'Satna', 'Madhya Pradesh', 30, 3, FALSE, 'FitWear'),

('Ananya Das', 'ananya@gmail.com', 'Study Table', 'Furniture',
 1, 12000, 20, 'Credit Card', 'Delivered', '2025-04-12', '2025-04-17',
 'Kolkata', 'West Bengal', 22, 5, FALSE, 'HomeStyle'),

('Rohit Kumar', 'rohit@gmail.com', 'Wrist Watch', 'Accessories',
 2, 4500, 5, 'UPI', 'Returned', '2025-05-08', '2025-05-12',
 'Patna', 'Bihar', 35, 2, TRUE, 'TimeZone'),

('Kavya Nair', 'kavya@gmail.com', 'Mixer Grinder', 'Appliances',
 1, 3800, 0, 'Cash', 'Delivered', '2025-05-19', '2025-05-22',
 'Kochi', 'Kerala', 27, 4, FALSE, 'KitchenPlus'),

('Manish Yadav', 'manish@gmail.com', 'Backpack', 'Accessories',
 4, 1500, 10, 'UPI', 'Pending', '2025-06-03', NULL,
 'Rewa', 'Madhya Pradesh', 29, NULL, FALSE, 'BagWorld'),

('Pooja Mishra', 'pooja@gmail.com', 'Tablet', 'Electronics',
 1, 28000, 8, 'Credit Card', 'Delivered', '2025-06-15', '2025-06-19',
 'Lucknow', 'Uttar Pradesh', 26, 5, FALSE, 'TechWorld'),

('Deepak Joshi', 'deepak@gmail.com', 'Bookshelf', 'Furniture',
 2, 7000, 12, 'Debit Card', 'Shipped', '2025-07-01', NULL,
 'Dehradun', 'Uttarakhand', 38, 4, FALSE, 'HomeStyle'),

('Isha Roy', 'isha@gmail.com', 'Bluetooth Speaker', 'Electronics',
 2, 4000, 5, 'UPI', 'Delivered', '2025-07-11', '2025-07-14',
 'Ranchi', 'Jharkhand', 23, 5, FALSE, 'SoundZone'),

('Karan Mehta', 'karan@gmail.com', 'Formal Shirt', 'Fashion',
 3, 1800, 0, 'Cash', 'Pending', '2025-08-04', NULL,
 'Mumbai', 'Maharashtra', 31, NULL, FALSE, 'StyleMart'),

('Ritu Sahu', 'ritu@gmail.com', 'Air Fryer', 'Appliances',
 1, 9000, 15, 'Credit Card', 'Delivered', '2025-08-17', '2025-08-21',
 'Raipur', 'Chhattisgarh', 34, 4, FALSE, 'KitchenPlus'),

('Arjun Reddy', 'arjun@gmail.com', 'Gaming Mouse', 'Electronics',
 2, 2200, 10, 'UPI', 'Returned', '2025-09-02', '2025-09-06',
 'Hyderabad', 'Telangana', 21, 2, TRUE, 'GameGear'),

('Meera Iyer', 'meera@gmail.com', 'Yoga Mat', 'Fitness',
 3, 1200, 5, 'Debit Card', 'Delivered', '2025-09-14', '2025-09-17',
 'Chennai', 'Tamil Nadu', 29, 5, FALSE, 'FitWear'),

('Sahil Khan', 'sahil@gmail.com', 'Microwave Oven', 'Appliances',
 1, 14000, 10, 'Credit Card', 'Shipped', '2025-10-05', NULL,
 'Delhi', 'Delhi', 36, 4, FALSE, 'KitchenPlus'),

('Nidhi Jain', 'nidhi@gmail.com', 'Sunglasses', 'Accessories',
 2, 2800, 20, 'UPI', 'Delivered', '2025-10-19', '2025-10-22',
 'Udaipur', 'Rajasthan', 25, 3, FALSE, 'StyleMart'),

('Varun Rao', 'varun@gmail.com', 'Monitor', 'Electronics',
 1, 18000, 5, 'Debit Card', 'Pending', '2025-11-08', NULL,
 'Bengaluru', 'Karnataka', 33, NULL, FALSE, 'TechWorld'),

('Tanya Bose', 'tanya@gmail.com', 'Electric Kettle', 'Appliances',
 2, 1800, 0, 'Cash', 'Delivered', '2025-12-01', '2025-12-04',
 'Guwahati', 'Assam', 27, 4, FALSE, 'KitchenPlus');


 --Basic SQL Queries (Q1–Q20)........................

 -- Q1: Retrieve all records from the online_store table.

    SELECT * FROM online_store;

-- Q2: Retrieve only customer_name and product_name of all orders.

   SELECT customer_name, product_name
   FROM online_store;

-- Q3: Display customer_name, product_name, and unit_price.

     SELECT customer_name, product_name, unit_price
	 FROM online_store;

-- Q4: Retrieve all orders where the category is 'Electronics'.

      SELECT customer_name, product_name
	  FROM online_store
	  WHERE category = 'Electronics';
  -- OR................
		 SELECT customer_name, product_name, category
	     FROM online_store
   	     WHERE category = 'Electronics';

-- Q5: Display all customers who live in 'Madhya Pradesh'.

       SELECT customer_name, state
	   FROM online_store
	   WHERE state = 'Madhya Pradesh';
	   
-- Q6: Retrieve all orders where unit_price is greater than 5000.

     SELECT customer_name, product_name, unit_price
	 FROM online_store
	 WHERE unit_price > 5000;

-- Q7: Display all orders where quantity is greater than 2.

     SELECT * FROM online_store
	 WHERE quantity>2;

-- Q8: Retrieve customers whose age is less than 30.

      SELECT customer_name, customer_age
	  FROM online_store
	  WHERE customer_age>30;

-- Q9: Display all orders whose order_status is 'Delivered'.

       SELECT * FROM online_store
	   WHERE order_status = 'Delivered';

-- Q10: Retrieve all orders where payment_method is 'UPI'.

        SELECT * FROM online_store
		WHERE payment_method = 'UPI';
		
-- Q11: Display all orders placed after '2025-06-01'.

    SELECT * FROM online_store
    WHERE order_date > '2025-06-01';

-- Q12: Retrieve all orders placed before '2025-05-01'.

    SELECT * FROM online_store
	WHERE order_date < '2025-05-01';
   
-- Q13: Display customers whose rating is 5.

     SELECT * FROM online_store
	 WHERE rating = 5;

-- Q14: Retrieve all orders where is_returned is TRUE.

      SELECT * FROM online_store
	  WHERE is_returned = 'true';

-- Q15: Display all orders where delivery_date IS NULL.   

    SELECT * FROM online_store
	WHERE delivery_date IS NULL;

-- Q16: Retrieve all orders where customer_email IS NOT NULL.

    SELECT * FROM online_store
	WHERE customer_email IS NOT NULL;

-- Q17: Display all orders whose category is either 'Furniture' or 'Fashion'

   SELECT * FROM online_store
   WHERE category = 'Fueniture'
   OR category = 'Fashion';

-- Q18: Retrieve orders where unit_price is between 2000 and 10000.

   SELECT * FROM online_store
   WHERE unit_price BETWEEN 2000 AND 10000;
   
-- Q19: Display all customers whose age is between 25 and 35.

	SELECT customer_name, customer_age FROM online_store
	WHERE customer_age BETWEEN 25 AND 35;

-- Q20: Retrieve all orders where order_status is not 'Delivered'.

       SELECT * FROM online_store
	   WHERE  order_status <> 'Delivered';

--  Filtering and Sorting (Q21–Q40).....................................................

-- Q21: Display all orders in ascending order of unit_price.

	SELECT * FROM online_store
	ORDER BY unit_price ASC;

-- Q22: Display all orders in descending order of unit_price.
   
   SELECT * FROM online_store
	ORDER BY unit_price DESC;

-- Q23: Retrieve the five most expensive orders based on unit_price.
      
    SELECT * FROM online_store
	ORDER BY unit_price DESC
	LIMIT 5;
	
-- Q24: Display the three youngest customers.

   SELECT * FROM online_store
   ORDER BY customer_age ASC
   LIMIT 3;

-- Q25: Retrieve all orders sorted by order_date in descending order.
  
   SELECT * FROM online_store
   ORDER BY order_date DESC;

-- Q26: Display all orders sorted by customer_name alphabetically.

   SELECT * FROM online_store
   ORDER BY customer_name ASC;

-- Q27: Retrieve orders where unit_price is greater than 3000
-- and quantity is greater than 1.

    SELECT * FROM online_store
	WHERE unit_price > 3000 AND quantity > 1;

-- Q28: Display orders where category is 'Electronics'
-- and order_status is 'Delivered'.

    SELECT * FROM online_store
	WHERE category = 'Electronics' AND order_status = 'Delivered';


-- Q29: Retrieve orders where payment_method is 'UPI'
-- or payment_method is 'Cash'.

    SELECT * FROM online_store
	WHERE payment_method = 'UPI' OR payment_method = 'Cash';
	
-- Q30: Display orders where customer_age is greater than 25
-- and rating is greater than or equal to 4.

   SELECT * FROM online_store
   WHERE customer_age>25 AND rating>=4;
   
-- Q31: Retrieve orders where product_name starts with the letter 'S'.

	SELECT * FROM online_store
	WHERE product_name LIKE 'S%';

-- Q32: Display customers whose names start with 'A'.

	SELECT * FROM online_store
	WHERE 	customer_name LIKE 'A%';

-- Q33: Retrieve products whose names contain the word 'Oven'.

    SELECT * FROM online_store
	WHERE  product_name LIKE '%Oven%';

-- Q34: Display customers whose names end with the letter 'a'.
    
	 SELECT * FROM online_store 
	 WHERE customer_name LIKE '%a';

-- Q35: Retrieve orders where category is not 'Electronics'.

	   SELECT *FROM online_store
       WHERE category <> 'Electronics';
       
	
		SELECT *FROM online_store
        WHERE category NOT IN ('Electronics');
		
-- Q36: Display orders where discount_percent is greater than 10.

	 SELECT * FROM online_store
	 WHERE discount_percent > 10;
	 
-- Q37: Retrieve orders where rating is NULL.
     
     SELECT * FROM online_store
	 WHERE rating IS NULL ;
	 
-- Q38: Display orders where rating is NOT NULL.

	SELECT * FROM online_store
	 WHERE rating IS NOT NULL ;

-- Q39: Retrieve orders where delivery_date is available
-- and order_status is 'Delivered'.

      SELECT * FROM online_store
	  WHERE  delivery_date IS NOT NULL
	  AND order_status ='Delivered';

-- Q40: Display orders where unit_price is greater than 10000
-- but discount_percent is less than 10. 

    SELECT * FROM online_store
    WHERE unit_price > 10000 
	AND discount_percent < 10 ;
	
--  Aggregate Functions (Q41–Q55)..............................................................

-- Q41: Count the total number of orders.

    SELECT COUNT(*) AS total_orders
    FROM online_store;
	
	--SELECT customer_name, product_name, unit_price    
	--FROM online_store
	--COUNT product_name AS Total_order;  

	SELECT customer_name, product_name, unit_price,
    COUNT(product_name) AS Total_order
    FROM online_store
    GROUP BY customer_name, product_name, unit_price;
	

-- Q42: Find the average unit_price of all products. 

	 SELECT AVG(unit_price) AS average_price
     FROM online_store;

-- Q43: Find the maximum unit_price.

	SELECT MAX(unit_price) AS maximum_unit_price
	FROM online_store;

-- Q44: Find the minimum unit_price.
    
	SELECT MIN(unit_price) AS minimum_unit_price
	FROM online_store;

-- Q45: Calculate the total quantity of products ordered.

    SELECT SUM(quantity) AS total_quantity
    FROM online_store;
	
-- Q46: Calculate the total revenue before discounts
-- using quantity * unit_price for all orders.

    SELECT SUM(quantity*unit_price) AS total_revenue
    FROM online_store;

-- Q47: Count the number of orders in the 'Electronics' category.

	SELECT COUNT(category) AS Electronics_category
	FROM online_store
	WHERE category= 'Electronics';

-- Q48: Find the average age of all customers.

   SELECT AVG(customer_age) AS average_age
   FROM online_store;


-- Q49: Find the average rating of products, ignoring NULL ratings.

     SELECT AVG(rating) AS average_rating
     FROM online_store;

-- Q50: Calculate the total discount percentage values
-- using SUM(discount_percent).

    SELECT SUM(discount_percent) AS total_discount_percent
    FROM online_store;

-- Q51: Count how many orders have been returned.

	SELECT COUNT(order_status) AS returned_order
	FROM online_store
	WHERE order_status = 'Returned';

-- Q52: Count the number of orders for each category.

    SELECT COUNT(*) FILTER (WHERE category = 'Electronics') AS electronics,
    COUNT(*) FILTER (WHERE category = 'Furniture') AS furniture,
    COUNT(*) FILTER (WHERE category = 'Fashion') AS fashion,
    COUNT(*) FILTER (WHERE category = 'Accessories') AS accessories,
    COUNT(*) FILTER (WHERE category = 'Appliances') AS appliances,
    COUNT(*) FILTER (WHERE category = 'Fitness') AS fitness
    FROM online_store;

-- Q53: Calculate the average unit_price for each category.

   SELECT category, AVG(unit_price) AS average_price
   FROM online_store
   GROUP BY category;

-- Q54: Find the total quantity sold for each product category.

     SELECT category, SUM(quantity) AS total_quantity
     FROM online_store
     GROUP BY category;

-- Q55: Find the maximum unit_price in each category.

   SELECT category, MAX(unit_price) AS maximum_price
   FROM online_store
   GROUP BY category;

-- GROUP BY and HAVING (Q56–Q65)................................................

-- Q56: Display the number of orders for each order_status.

    SELECT order_status, COUNT(*) AS total_orders
    FROM online_store
    GROUP BY order_status;

-- Q57: Find the total number of orders for each payment_method.

    SELECT payment_method, COUNT(*) AS total_orders
    FROM online_store
    GROUP BY payment_method;

-- Q58: Display the average customer age for each state.

     SELECT state, AVG(customer_age) AS avg_age
	 FROM online_store
	 GROUP BY state;

-- Q59: Find states having more than one order.

SELECT state, COUNT(*) AS total_orders
FROM online_store
GROUP BY state
HAVING COUNT(*) > 1;

-- Q60: Display categories having an average unit_price greater than 5000.
   
     SELECT category, AVG(unit_price) AS average_price
     FROM online_store
     GROUP BY category
     HAVING AVG(unit_price) > 5000;

-- Q61: Find payment methods used in at least three orders.

-- Q62: Display product categories whose total quantity is greater than 3.

-- Q63: Find sellers who have more than one order.

-- Q64: Display order_status groups having more than two orders.

-- Q65: Find states whose average customer rating is greater than 4.


-- UPDATE, DELETE and ALTER TABLE (Q66–Q80)........................................................

-- Q66: Increase the unit_price of all 'Electronics' products by 5%.

-- Q67: Increase the discount_percent by 5 for all orders
-- whose order_status is 'Pending'.

-- Q68: Change the order_status to 'Delivered'
-- for the order belonging to 'Manish Yadav'.

-- Q69: Update the rating to 5 for the order belonging to 'Karan Mehta'.

-- Q70: Change the payment_method to 'UPI'
-- for all orders where payment_method is 'Cash'.

-- Q71: Update the city of 'Vikas Yadav' to 'Satna'.
-- (First check whether this customer exists.)

-- Q72: Set is_returned to TRUE for the order belonging to 'Arjun Reddy'.

-- Q73: Increase customer_age by 1 for all customers.

-- Q74: Delete all orders whose order_status is 'Cancelled'.

-- Q75: Delete orders where is_returned is TRUE.

-- Q76: Add a new column named shipping_cost of type DECIMAL(10,2).

-- Q77: Add a new column named customer_phone of type VARCHAR(15).

-- Q78: Rename the column seller_name to vendor_name.

-- Q79: Change the data type of customer_age to SMALLINT.

-- Q80: Rename the table online_store to online_store_backup.


-- Advanced SQL Queries (Q81–Q100).............................................................

-- Q81: Calculate the final amount of each order after applying
-- discount_percent to quantity * unit_price.

-- Q82: Display customer_name, product_name, and a calculated column
-- named total_amount = quantity * unit_price.

-- Q83: Display customer_name and classify customers into age groups:
-- 'Young' for age below 25,
-- 'Adult' for age between 25 and 35,
-- 'Senior' for age above 35.

-- Q84: Display product_name and a column named price_category:
-- 'Budget' if unit_price is below 2000,
-- 'Mid-Range' if unit_price is between 2000 and 10000,
-- 'Premium' if unit_price is above 10000.

-- Q85: Display customer_name and order_status.
-- If delivery_date is NULL, display 'Not Delivered';
-- otherwise display 'Delivery Date Available'.

-- Q86: Find the order with the highest total amount
-- calculated as quantity * unit_price.

-- Q87: Find the second-highest distinct unit_price.

-- Q88: Display all orders whose unit_price is greater than
-- the average unit_price of all orders.

-- Q89: Find customers who ordered products costing more than
-- the overall average unit_price.

-- Q90: Find the most expensive product in each category.

-- Q91: Display each order's unit_price and the overall average price
-- using a window function.

-- Q92: Rank all orders by unit_price from highest to lowest
-- using RANK().

-- Q93: Rank all orders by unit_price within each category
-- using DENSE_RANK().

-- Q94: Calculate a running total of quantity ordered
-- in ascending order of order_date.

-- Q95: Display each product category and its percentage
-- contribution to the total pre-discount sales amount.

-- Q96: Find orders whose total_amount is greater than 10000
-- after applying the discount.

-- Q97: Display customer_name, product_name, and the number of
-- days between order_date and delivery_date for delivered orders.

-- Q98: Find the number of days taken to deliver each delivered order
-- and display only orders delivered within 4 days.

-- Q99: Display customer_name, product_name, and a column named
-- order_month containing the month name of order_date.

-- Q100: Generate a report showing each category's total orders,
-- total quantity, average unit_price, maximum unit_price,
-- and total pre-discount sales amount, sorted by total sales
-- amount from highest to lowest.
