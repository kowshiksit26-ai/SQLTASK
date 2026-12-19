use  task2;
create table foodorders (orderid INT PRIMARY KEY,customername VARCHAR(15),restaurant VARCHAR(20),amount INT,deliveryfee INT,status VARCHAR(10),rating decimal(2,1))
select * from foodorders;
INSERT INTO foodorders VALUES
(301, 'Arun', 'Pizza Hub', 850, 40, 'Delivered', 4.5),
(302, 'Priya', 'Burger King', 450, 30, 'Delivered', 4.2),
(303, 'Kavin', 'Spice Kitchen', 1200, 50, 'Cancelled', NULL),
(304, 'Divya', 'Pizza Hub', 950, 40, 'Delivered', 4.8),
(305, 'Ravi', 'Royal Biryani', 650, 35, 'Pending', NULL),
(306, 'Meena', 'Burger King', 300, 25, 'Delivered', 3.8),
(307, 'Suresh', 'Spice Kitchen', 1500, 60, 'Delivered', 4.9),
(308, 'Kavya', 'Royal Biryani', 750, 35, 'Cancelled', NULL),
(309, 'Rajesh', 'Pizza Hub', 1800, 70, 'Delivered', 4.7),
(310, 'Anitha', 'Spice Kitchen', 550, 30, 'Pending', NULL);
select *from foodorders;
select * from foodorders WHERE amount BETWEEN 500 AND 1500 
AND status="delivered"
AND rating >=4.5
AND restaurant !="Burger King";

select customername,restaurant,(amount+deliveryfee) as Total_payable 
from foodorders
 WHERE status="Delivered"
 ORDER BY total_payable DESC LIMIT 3;
 
 select sum(amount+deliveryfee) as Total_revenue,
 avg(amount) as AVgamount,
  MAX(Amount) AS Maximum_Order_Amount,
    COUNT(*) AS Delivered_Order_Count 
    from foodorders
    WHERE status = "Delivered"
    AND (restaurant="Pizza Hub" OR restaurant="Spice Kitchen");
 
 SELECT * from foodorders  
 WHERE (restaurant LIKE "P%" or restaurant LIKE "%Kitchen")
 AND rating is NOT NULL 
 AND deliveryfee > 30
 ORDER BY rating DESC ,amount ASC;
 
 SET sql_safe_updates=0;
 
 update foodorders set deliveryfee=0 WHERE status="Delivered" 
 AND amount>1000
 AND rating >4.5;
 
 DELETE FROM foodorders WHERE status="Cancelled"
 AND rating is NULL 
 AND amount <1000;
 