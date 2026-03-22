set1:

SELECT * FROM Employee ORDER BY levels DESC LIMIT 1;
SELECT billing_country, COUNT(*) AS total_invoices FROM invoice GROUP BY billing_country ORDER BY total_invoices DESC;
SELECT total FROM  invoice ORDER BY total DESC LIMIT 3;
SELECT billing_city, SUM(total) AS total_revenue FROM invoice GROUP BY billing_city ORDER BY total_revenue DESC LIMIT 1;
SELECT c.customer_id, c.first_name, c.last_name, SUM(i.total) AS total_spent FROM customer c JOIN invoice i ON c.customer_id=i.customer_id GROUP BY 
c.customer_id, c.first_name, c.last_name ORDER BY total_spent DESC LIMIT 1;

Set:2

SELECT DISTINCT c.email, c.first_name, c.last_name, g.name AS genre FROM customer c 
JOIN invoice i ON c.customer_id=i.customer_id 
JOIN invoice_line i1 ON i.invoice_id=i1.invoice_id 
JOIN track t ON i1.track_id = t.track_id
JOIN genre g ON t.genre_id = g.genre_id WHERE g.name = 'Rock' ORDER BY c.email ASC;

SELECT ar.name AS artist_name, COUNT(t.track_id) AS total_rock_tracks FROM track t 
JOIN album al ON t.album_id = al.album_id
JOIN artist ar ON al.artist_id = ar.artist_id
JOIN genre g ON t.genre_id = g.genre_id
WHERE g.name = 'Rock' GROUP BY ar.name ORDER BY total_rock_tracks DESC LIMIT 10;

SELECT name, milliseconds FROM track WHERE milliseconds > ( SELECT AVG(milliseconds) FROM track) ORDER BY milliseconds DESC;

SET:3

SELECT c.first_name || ' ' || c.last_name AS customer_name, ar.name AS artist_name, SUm(i1.unit_price * i1.quantity) AS total_spent FROM customer c
JOIN invoice i ON c.customer_id = i.customer_id
JOIN invoice_line i1 ON i.invoice_id = i1.invoice_id
JOIN track t ON i1.track_id = t.track_id
JOIN album al ON t.album_id = al.album_id
JOIN artist ar ON al.artist_id = ar.artist_id GROUP BY customer_name, ar.name ORDER BY total_spent DESC;

WITH genre_sales AS (
    SELECT i.billing_country, g.name AS genre, COUNT(il.quantity) AS purchases FROM invoice i
    JOIN invoice_line il ON i.invoice_id = il.invoice_id
    JOIN track t ON il.track_id = t.track_id
    JOIN genre g ON t.genre_id = g.genre_id
    GROUP BY i.billing_country, g.name )
SELECT * FROM genre_sales gs1 WHERE purchases = (SELECT MAX(purchases) FROM genre_sales gs2 WHERE gs1.billing_country = gs2.billing_country )ORDER BY billing_country;

WITH customer_spending AS (
    SELECT i.billing_country, c.customer_id, c.first_name || ' ' || c.last_name AS customer_name,
        SUM(i.total) AS total_spent FROM invoice i JOIN customer c ON i.customer_id = c.customer_id GROUP BY i.billing_country, c.customer_id, customer_name)
SELECT * FROM customer_spending cs1 WHERE total_spent = (
    SELECT MAX(total_spent) FROM customer_spending cs2 WHERE cs1.billing_country = cs2.billing_country) ORDER BY billing_country;

