WITH JOINALL AS (
    SELECT 
        c.clientid, 
        c.clientname, 
        c.email, 
        o.orderid, 
        c2.categoryname, 
        p2.amount, 
        p2.paymentmethod 
    FROM orders o
    JOIN clients c ON c.clientid = o.clientid 
    JOIN products p ON p.productid = o.productid 
    JOIN categories c2 ON c2.categoryid = p.categoryid 
    JOIN payments p2 ON p2.orderid = o.orderid
)

SELECT 
    clientid,
    clientname,
    email,
    COUNT(orderid) AS total_orders,
    SUM(amount) AS total_spent
FROM JOINALL
WHERE paymentmethod = 'Credit Card'
GROUP BY 
    clientid, 
    clientname, 
    email
ORDER BY 
    total_spent DESC;
