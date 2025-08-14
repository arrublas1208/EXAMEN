-- CONSULTAS

--  Encuentra el empleado que ha generado la mayor cantidad de ventas en el último trimestre.



SELECT e.EmployeeId, e.LastName, count(i.InvoiceId) as Cantidad_ventas 
FROM Employee e 
JOIN Customer c ON 	e.ReportsTo = c.CustomerId 
JOIN Invoice i ON i.CustomerId = i.CustomerId
GROUP BY e.EmployeeId
ORDER by Cantidad_ventas desc
limit 1;

--  Lista los cinco artistas con más canciones vendidas en el último año.

select a2.Name, count(t.TrackId) as Caciones, YEAR(i.InvoiceDate) as Año_Actual
FROM Invoice i 
join InvoiceLine il on i.InvoiceId = il.InvoiceLineId 
join Track t on il.TrackId = t.TrackId
join Album a on t.AlbumId = a.AlbumId 
join Artist a2 on a.ArtistId =  a2.ArtistId
where YEAR(i.InvoiceDate) = YEAR(CURRENT_DATE())
group by a2.Name,YEAR(i.InvoiceDate); 


--  Obtén el total de ventas y la cantidad de canciones vendidas por país .

select i.BillingCountry, SUM(t.TrackId) as Caciones, COUNT(i.InvoiceId) as Total_ventas
FROM Invoice i 
join InvoiceLine il on i.InvoiceId = il.InvoiceLineId 
join Track t on il.TrackId = t.TrackId
join Album a on t.AlbumId = a.AlbumId 
join Artist a2 on a.ArtistId =  a2.ArtistId
group by i.BillingCountry;



--  Calcula el número total de clientes que realizaron compras por cada género en un mes específico.

select count(c.CustomerId) as Total_Clientes, t.GenreId
FROM Invoice i 
join InvoiceLine il on i.InvoiceId = il.InvoiceLineId 
join Track t on il.TrackId = t.TrackId
join Album a on t.AlbumId = a.AlbumId 
join Artist a2 on a.ArtistId =  a2.ArtistId
join Customer c on i.CustomerId = c.CustomerId 
group by t.GenreId;



--  Encuentra a los clientes que han comprado todas las canciones de un mismo álbum .


select count(t.TrackId), t.AlbumId
FROM Invoice i 
join InvoiceLine il on i.InvoiceId = il.InvoiceLineId 
join Track t on il.TrackId = t.TrackId
join Album a on t.AlbumId = a.AlbumId 
join Artist a2 on a.ArtistId =  a2.ArtistId
join Customer c on i.CustomerId = c.CustomerId
GROUP by t.AlbumId;



--  Lista los tres países con mayores ventas durante el último semestre.


select i.BillingCountry, i.InvoiceId
FROM Invoice i 
join InvoiceLine il on i.InvoiceId = il.InvoiceLineId 
join Track t on il.TrackId = t.TrackId
join Album a on t.AlbumId = a.AlbumId 
join Artist a2 on a.ArtistId =  a2.ArtistId
WHERE i.InvoiceDate  = now() - interval 6 month
limit 3;



--  Muestra los cinco géneros menos vendidos en el último año.


select i.InvoiceId, t.GenreId 
FROM Invoice i 
join InvoiceLine il on i.InvoiceId = il.InvoiceLineId 
join Track t on il.TrackId = t.TrackId
join Album a on t.AlbumId = a.AlbumId 
join Artist a2 on a.ArtistId =  a2.ArtistId
where YEAR(i.InvoiceDate) = '2025'
limit 5;



--  Encuentra los cinco empleados que realizaron más ventas de Rock .

SELECT e.EmployeeId, e.LastName, g.Name 
FROM Employee e 
JOIN Customer c ON 	e.ReportsTo = c.CustomerId 
JOIN Invoice i ON i.CustomerId = i.CustomerId
join InvoiceLine il on i.InvoiceId = il.InvoiceId 
join Track t on il.TrackId = t.TrackId 
join Genre g on t.GenreId = g.Name
where g.Name = 'Rock'
limit 5;


--  Genera un informe de los clientes con más compras recurrentes .

SELECT 
    c.,
    c.Nombre,
    c.Apellido,
    COUNT(DISTINCT DATE_FORMAT(v.Fecha_Venta, '%Y-%m')) AS Meses_Con_Compras,
    COUNT(v.ID_Venta) AS Total_Compras,
    ROUND(COUNT(v.ID_Venta) / COUNT(DISTINCT DATE_FORMAT(v.Fecha_Venta, '%Y-%m')), 2) AS Frecuencia_Compras
FROM Customer c 
JOIN Invoice i  v ON c.CustomerId = i.CustomerId
GROUP BY c.ID_Cliente, c.Nombre, c.Apellido
HAVING COUNT(DISTINCT DATE_FORMAT(v.Fecha_Venta, '%Y-%m')) > 3
ORDER BY Frecuencia_Compras DESC;



SELECT c.FirstName, c.LastName, COUNT(DISTINCT date_format(i.d)  
FROM Customer c 
join Invoice i on c.CustomerId = i.CustomerId 
join InvoiceLine il on il.



-- Calcula el precio promedio de venta por género
SELECT g.Name AS Genero, 
       AVG(il.UnitPrice) AS Precio_Promedio
FROM InvoiceLine il
JOIN Track t ON il.TrackId = t.TrackId
JOIN Genre g ON t.GenreId = g.GenreId
GROUP BY g.Name;

-- Lista las cinco canciones más largas vendidas en el último año
SELECT t.Name AS Cancion, 
       t.Milliseconds/60000 AS Duracion_Minutos
FROM Invoice i
JOIN InvoiceLine il ON i.InvoiceId = il.InvoiceId
JOIN Track t ON il.TrackId = t.TrackId
WHERE YEAR(i.InvoiceDate) = YEAR(CURDATE())
ORDER BY t.Milliseconds DESC
LIMIT 5;

-- Muestra los clientes que compraron más canciones de Jazz
SELECT c.FirstName, c.LastName, COUNT(il.TrackId) AS Canciones_Jazz
FROM Customer c
JOIN Invoice i ON c.CustomerId = i.CustomerId
JOIN InvoiceLine il ON i.InvoiceId = il.InvoiceId
JOIN Track t ON il.TrackId = t.TrackId
JOIN Genre g ON t.GenreId = g.GenreId
WHERE g.Name = 'Jazz'
GROUP BY c.CustomerId
ORDER BY Canciones_Jazz DESC;

-- Encuentra la cantidad total de minutos comprados por cada cliente en el último mes
SELECT c.FirstName, c.LastName, 
       SUM(t.Milliseconds) / 60000 AS Minutos_Totales
FROM Customer c
JOIN Invoice i ON c.CustomerId = i.CustomerId
JOIN InvoiceLine il ON i.InvoiceId = il.InvoiceId
JOIN Track t ON il.TrackId = t.TrackId
WHERE MONTH(i.InvoiceDate) = MONTH(CURDATE())
  AND YEAR(i.InvoiceDate) = YEAR(CURDATE())
GROUP BY c.CustomerId;

-- Muestra el número de ventas diarias de canciones en cada mes del último trimestre
SELECT YEAR(i.InvoiceDate) AS Año, 
       MONTH(i.InvoiceDate) AS Mes, 
       DAY(i.InvoiceDate) AS Dia, 
       COUNT(il.InvoiceLineId) AS Ventas_Diarias
FROM Invoice i
JOIN InvoiceLine il ON i.InvoiceId = il.InvoiceId
WHERE i.InvoiceDate >= DATE_SUB(CURDATE(), INTERVAL 3 MONTH)
GROUP BY Año, Mes, Dia
ORDER BY Año, Mes, Dia;

-- Calcula el total de ventas por cada vendedor en el último semestre
SELECT e.EmployeeId, e.FirstName, e.LastName, 
       SUM(i.Total) AS Total_Ventas
FROM Employee e
JOIN Customer c ON e.EmployeeId = c.SupportRepId
JOIN Invoice i ON c.CustomerId = i.CustomerId
WHERE i.InvoiceDate >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH)
GROUP BY e.EmployeeId
ORDER BY Total_Ventas DESC;

-- Encuentra el cliente que ha realizado la compra más cara en el último año
SELECT c.FirstName, c.LastName, i.Total, i.InvoiceDate
FROM Customer c
JOIN Invoice i ON c.CustomerId = i.CustomerId
WHERE YEAR(i.InvoiceDate) = YEAR(CURDATE())
ORDER BY i.Total DESC
LIMIT 1;

-- Lista los cinco álbumes con más canciones vendidas durante los últimos tres meses
SELECT a.Title AS Album, ar.Name AS Artista, COUNT(il.TrackId) AS Canciones_Vendidas
FROM Invoice i
JOIN InvoiceLine il ON i.InvoiceId = il.InvoiceId
JOIN Track t ON il.TrackId = t.TrackId
JOIN Album a ON t.AlbumId = a.AlbumId
JOIN Artist ar ON a.ArtistId = ar.ArtistId
WHERE i.InvoiceDate >= DATE_SUB(CURDATE(), INTERVAL 3 MONTH)
GROUP BY a.AlbumId
ORDER BY Canciones_Vendidas DESC
LIMIT 5;

-- Obtén la cantidad de canciones vendidas por cada género en el último mes
SELECT g.Name AS Genero, COUNT(il.TrackId) AS Canciones_Vendidas
FROM Invoice i
JOIN InvoiceLine il ON i.InvoiceId = il.InvoiceId
JOIN Track t ON il.TrackId = t.TrackId
JOIN Genre g ON t.GenreId = g.GenreId
WHERE MONTH(i.InvoiceDate) = MONTH(CURDATE())
  AND YEAR(i.InvoiceDate) = YEAR(CURDATE())
GROUP BY g.GenreId
ORDER BY Canciones_Vendidas DESC;

-- Lista los clientes que no han comprado nada en el último año
SELECT c.FirstName, c.LastName
FROM Customer c
WHERE c.CustomerId NOT IN (
    SELECT DISTINCT i.CustomerId
    FROM Invoice i
    WHERE i.InvoiceDate >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR)
);
