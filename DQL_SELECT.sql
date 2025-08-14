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



--  Calcula el precio promedio de venta por género .
--  Lista las cinco canciones más largas vendidas en el último año.

	
--  Muestra los clientes que compraron más canciones de Jazz .
--  Encuentra la cantidad total de minutos comprados por cada cliente en el último mes.
--  Muestra el número de ventas diarias de canciones en cada mes del último trimestre.
--  Calcula el total de ventas por cada vendedor en el último semestre.
--  Encuentra el cliente que ha realizado la compra más cara en el último año.
--  Lista los cinco álbumes con más canciones vendidas durante los últimos tres meses.
--  Obtén la cantidad de canciones vendidas por cada género en el último mes.
--  Lista los clientes que no han comprado nada en el último año .