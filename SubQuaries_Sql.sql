SELECT 
    c.CustomerID,
    c.name,
    (SELECT COUNT(*) 
     FROM orders o 
     WHERE o.CustomerID = c.CustomerID) AS total_orders
FROM 
    customers c;

SELECT 
    name
FROM 
    customers
WHERE 
    CustomerID IN (
        SELECT CustomerID 
        FROM orders 
        WHERE TotalAmount > 100
        );
        
SELECT name
FROM customers c
WHERE (
    SELECT COUNT(*)
    FROM orders o
    WHERE o.customerID= c.customerID
) > 1; 

SELECT 
    c.name,
    order_summary.avg_order_value
FROM 
    customers c
JOIN (
    SELECT 
        CustomerID, 
        AVG(TotalAmount) AS avg_order_value
    FROM 
        orders
    GROUP BY 
        CustomerID
) AS order_summary ON c.CustomerID = order_summary.CustomerID; 

SELECT 
    c.CustomerID,
    c.name,
    (SELECT MAX(TotalAmount) 
     FROM orders o 
     WHERE o.CustomerID = c.CustomerID) AS highest_order
FROM 
    customers c;




