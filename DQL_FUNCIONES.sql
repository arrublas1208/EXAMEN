-- FUNCIONES

-- TotalGastoCliente(ClienteID, Anio) : Calcula el gasto total de un cliente en un año específico.
--  PromedioPrecioPorAlbum(AlbumID) : Retorna el precio promedio de las canciones de un álbum.
--  DuracionTotalPorGenero(GeneroID) : Calcula la duración total de todas las canciones vendidas de un género específico.
--  DescuentoPorFrecuencia(ClienteID) : Calcula el descuento a aplicar basado en la frecuencia de compra del cliente.
--  VerificarClienteVIP(ClienteID) : Verifica si un cliente es "VIP" basándose en sus gastos anuales.


-- FUNCIONES

-- TotalGastoCliente(ClienteID, Anio) : Calcula el gasto total de un cliente en un año específico.
--  PromedioPrecioPorAlbum(AlbumID) : Retorna el precio promedio de las canciones de un álbum.
--  DuracionTotalPorGenero(GeneroID) : Calcula la duración total de todas las canciones vendidas de un género específico.
--  DescuentoPorFrecuencia(ClienteID) : Calcula el descuento a aplicar basado en la frecuencia de compra del cliente.
--  VerificarClienteVIP(ClienteID) : Verifica si un cliente es "VIP" basándose en sus gastos anuales.


-- FUNCIONES

-- TotalGastoCliente(ClienteID, Anio)
DELIMITER //
CREATE FUNCTION TotalGastoCliente(ClienteID INT, Anio INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE total DECIMAL(10,2);
    SELECT IFNULL(SUM(Total),0) INTO total
    FROM Invoice
    WHERE CustomerId = ClienteID
      AND YEAR(InvoiceDate) = Anio;
    RETURN total;
END//
DELIMITER ;

-- PromedioPrecioPorAlbum(AlbumID)
DELIMITER //
CREATE FUNCTION PromedioPrecioPorAlbum(AlbumID INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE promedio DECIMAL(10,2);
    SELECT AVG(UnitPrice) INTO promedio
    FROM Track
    WHERE AlbumId = AlbumID;
    RETURN promedio;
END//
DELIMITER ;

-- DuracionTotalPorGenero(GeneroID)
DELIMITER //
CREATE FUNCTION DuracionTotalPorGenero(GeneroID INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE total DECIMAL(10,2);
    SELECT SUM(Milliseconds)/60000 INTO total
    FROM Track
    WHERE GenreId = GeneroID;
    RETURN total;
END//
DELIMITER ;

-- DescuentoPorFrecuencia(ClienteID)
DELIMITER //
CREATE FUNCTION DescuentoPorFrecuencia(ClienteID INT)
RETURNS DECIMAL(5,2)
DETERMINISTIC
BEGIN
    DECLARE compras INT;
    DECLARE descuento DECIMAL(5,2);
    SELECT COUNT(*) INTO compras
    FROM Invoice
    WHERE CustomerId = ClienteID
      AND InvoiceDate >= CURDATE() - INTERVAL 1 YEAR;
    IF compras >= 20 THEN
        SET descuento = 0.15;
    ELSEIF compras >= 10 THEN
        SET descuento = 0.10;
    ELSE
        SET descuento = 0.05;
    END IF;
    RETURN descuento;
END//
DELIMITER ;

-- VerificarClienteVIP(ClienteID)
DELIMITER //
CREATE FUNCTION VerificarClienteVIP(ClienteID INT)
RETURNS BOOLEAN
DETERMINISTIC
BEGIN
    DECLARE total_gasto DECIMAL(10,2);
    SELECT SUM(Total) INTO total_gasto
    FROM Invoice
    WHERE CustomerId = ClienteID
      AND InvoiceDate >= CURDATE() - INTERVAL 1 YEAR;
    RETURN total_gasto > 1000;
END//
DELIMITER ;
