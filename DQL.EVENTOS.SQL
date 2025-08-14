-- EVENTOS

-- ReporteVentasMensual : Genera un informe mensual de ventas y lo almacena automáticamente.
--  ActualizarSaldosCliente : Actualiza los saldos de cuenta de clientes al final de cada mes.
--  AlertaAlbumNoVendidoAnual : Envía una alerta cuando un álbum no ha registrado ventas en el último año.
--  LimpiarAuditoriaCada6Meses : Borra los registros antiguos de auditoría cada seis meses.
--  ActualizarListaDeGenerosPopulares : Actualiza la lista de géneros más vendidos al final de cada mes.

-- EVENTOS

-- ReporteVentasMensual : Genera un informe mensual de ventas y lo almacena automáticamente.
--  ActualizarSaldosCliente : Actualiza los saldos de cuenta de clientes al final de cada mes.
--  AlertaAlbumNoVendidoAnual : Envía una alerta cuando un álbum no ha registrado ventas en el último año.
--  LimpiarAuditoriaCada6Meses : Borra los registros antiguos de auditoría cada seis meses.
--  ActualizarListaDeGenerosPopulares : Actualiza la lista de géneros más vendidos al final de cada mes.


-- EVENTOS

-- ReporteVentasMensual : Genera un informe mensual de ventas y lo almacena automáticamente.
DELIMITER //
CREATE EVENT IF NOT EXISTS ReporteVentasMensual
ON SCHEDULE EVERY 1 MONTH
STARTS '2025-09-01 00:00:00'
DO
BEGIN
    INSERT INTO ReporteVentas (Mes, Anio, TotalVentas, TotalCanciones)
    SELECT MONTH(i.InvoiceDate), YEAR(i.InvoiceDate), SUM(i.Total), COUNT(il.InvoiceLineId)
    FROM Invoice i
    JOIN InvoiceLine il ON i.InvoiceId = il.InvoiceId
    WHERE MONTH(i.InvoiceDate) = MONTH(CURDATE() - INTERVAL 1 MONTH)
      AND YEAR(i.InvoiceDate) = YEAR(CURDATE() - INTERVAL 1 MONTH)
    GROUP BY MONTH(i.InvoiceDate), YEAR(i.InvoiceDate);
END//
DELIMITER ;

-- ActualizarSaldosCliente : Actualiza los saldos de cuenta de clientes al final de cada mes.
DELIMITER //
CREATE EVENT IF NOT EXISTS ActualizarSaldosCliente
ON SCHEDULE EVERY 1 MONTH
STARTS '2025-09-01 00:05:00'
DO
BEGIN
    UPDATE ClienteSaldos cs
    JOIN (
        SELECT c.CustomerId, SUM(i.Total) AS NuevoSaldo
        FROM Customer c
        LEFT JOIN Invoice i ON c.CustomerId = i.CustomerId
        WHERE MONTH(i.InvoiceDate) = MONTH(CURDATE() - INTERVAL 1 MONTH)
          AND YEAR(i.InvoiceDate) = YEAR(CURDATE() - INTERVAL 1 MONTH)
        GROUP BY c.CustomerId
    ) t ON cs.CustomerId = t.CustomerId
    SET cs.Saldo = cs.Saldo + IFNULL(t.NuevoSaldo,0);
END//
DELIMITER ;

-- AlertaAlbumNoVendidoAnual : Envía una alerta cuando un álbum no ha registrado ventas en el último año.
DELIMITER //
CREATE EVENT IF NOT EXISTS AlertaAlbumNoVendidoAnual
ON SCHEDULE EVERY 1 YEAR
DO
BEGIN
    INSERT INTO AlertasAlbum (AlbumId, Fecha_Alerta)
    SELECT a.AlbumId, NOW()
    FROM Album a
    LEFT JOIN Track t ON a.AlbumId = t.AlbumId
    LEFT JOIN InvoiceLine il ON t.TrackId = il.TrackId
    LEFT JOIN Invoice i ON il.InvoiceId = i.InvoiceId
    WHERE i.InvoiceId IS NULL
       OR i.InvoiceDate < CURDATE() - INTERVAL 1 YEAR;
END//
DELIMITER ;

-- LimpiarAuditoriaCada6Meses : Borra los registros antiguos de auditoría cada seis meses.
DELIMITER //
CREATE EVENT IF NOT EXISTS LimpiarAuditoriaCada6Meses
ON SCHEDULE EVERY 6 MONTH
DO
BEGIN
    DELETE FROM Auditoria
    WHERE Fecha < CURDATE() - INTERVAL 1 YEAR;
END//
DELIMITER ;

-- ActualizarListaDeGenerosPopulares : Actualiza la lista de géneros más vendidos al final de cada mes.
DELIMITER //
CREATE EVENT IF NOT EXISTS ActualizarListaDeGenerosPopulares
ON SCHEDULE EVERY 1 MONTH
DO
BEGIN
    TRUNCATE TABLE GenerosPopulares;
    INSERT INTO GenerosPopulares (GeneroId, VentasMes)
    SELECT g.GenreId, COUNT(il.TrackId)
    FROM Invoice i
    JOIN InvoiceLine il ON i.InvoiceId = il.InvoiceId
    JOIN Track t ON il.TrackId = t.TrackId
    JOIN Genre g ON t.GenreId = g.GenreId
    WHERE MONTH(i.InvoiceDate) = MONTH(CURDATE() - INTERVAL 1 MONTH)
      AND YEAR(i.InvoiceDate) = YEAR(CURDATE() - INTERVAL 1 MONTH)
    GROUP BY g.GenreId
    ORDER BY COUNT(il.TrackId) DESC;
END//
DELIMITER ;
