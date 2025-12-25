--Who is the senior most employee based on job title?
SELECT TOP 1
*
From employee
Order by levels DESC

--Which countries have the most invoices?
SELECT billing_country, COUNT(*) AS c
FROM invoice
GROUP BY billing_country
ORDER BY c DESC

--What are top 3 values of total invoice?
SELECT TOP 3 ROUND(total,2)
FROM invoice
ORDER BY total DESC
/*Which city has the best customers? Write a query that returns one city that has the highest sum of invoice totals.*/
SELECT TOP 1
SUM(total) AS inovice_total, billing_city
FROM invoice
GROUP BY billing_city
ORDER BY inovice_total DESC
-- Who is the best customer? Best customer is who has spent the most money. Write a query that returns the person who has spent the most money?
SELECT TOP 1 cus.customer_id,cus.first_name,cus.last_name,SUM(inv.total) AS total_inv
FROM customer cus
JOIN invoice inv
ON cus.customer_id = inv.customer_id
GROUP BY cus.customer_id,cus.first_name,cus.last_name
ORDER BY total_inv DESC

/*Write a query to return the email,first_name,last_name & genre of all Rock music listeners.
Return your list ordered alphabetically by email starting with A.*/
SELECT cus.email,cus.first_name,cus.last_name
FROM customer cus
JOIN invoice i
ON cus.customer_id = i.customer_id
JOIN invoice_line il
ON i.invoice_id = il.invoice_id
JOIN track t
ON il.track_id = t.track_id
JOIN genre g
ON g.genre_id = t.genre_id
WHERE g.name = 'Rock'
ORDER BY cus.email 
SELECT *
FROM genre
SELECT DISTINCT
    cus.email,
    cus.first_name,
    cus.last_name
FROM customer cus
JOIN invoice i
    ON cus.customer_id = i.customer_id
JOIN invoice_line il
    ON i.invoice_id = il.invoice_id
JOIN track t
    ON il.track_id = t.track_id
JOIN genre g
    ON t.genre_id = g.genre_id
WHERE g.name = 'Rock'
ORDER BY cus.email;


/* Let's invite the artists who have written the most rock music in our dataset. Write a query that
returns the Artist name and total track count of the top 10 rock bands.*/
SELECT TOP 10
a.name,a.artist_id, COUNT(a.artist_id) AS number_of_songs
FROM artist a
JOIN album ab
ON a.artist_id = ab.artist_id
JOIN track t
ON t.album_id = ab.album_id
JOIN genre g
ON g.genre_id = t.genre_id
WHERE g.name = 'Rock' 
GROUP BY a.name,a.artist_id
ORDER BY number_of_songs DESC

/* Return all the track names that have a song length greater than the average song length. 
Return the Name and milliseconds each track. Order by the song length with the longest songs listed first.*/
SELECT name,milliseconds
FROM track 
WHERE milliseconds > (
SELECT 
 AVG(milliseconds)
 FROM track)
 ORDER BY milliseconds DESC

 
 
 

