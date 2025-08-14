-- ActualizarTotalVentasEmpleado : Al realizar una venta, actualiza el total de ventas acumuladas por el empleado correspondiente.
--  AuditarActualizacionCliente : Cada vez que se modifica un cliente, registra el cambio en una tabla de auditoría.
--  RegistrarHistorialPrecioCancion : Guarda el historial de cambios en el precio de las canciones.
--  NotificarCancelacionVenta : Registra una notificación cuando se elimina un registro de venta.
--  RestringirCompraConSaldoDeudor : Evita que un cliente con saldo deudor realice nuevas compras.


-- ActualizarTotalVentasEmpleado : Al realizar una venta, actualiza el total de ventas acumuladas por el empleado correspondiente.
--  AuditarActualizacionCliente : Cada vez que se modifica un cliente, registra el cambio en una tabla de auditoría.
--  RegistrarHistorialPrecioCancion : Guarda el historial de cambios en el precio de las canciones.
--  NotificarCancelacionVenta : Registra una notificación cuando se elimina un registro de venta.
--  RestringirCompraConSaldoDeudor : Evita que un cliente con saldo deudor realice nuevas compras.


-- ActualizarTotalVentasEmpleado
DELIMITER //
CREATE TRIGGER ActualizarTotalVentasEmpleado
AFTER INSERT ON Invoice
FOR EACH ROW
BEGIN
    UPDATE TotalVentasEmpleado
    SET TotalVentas = TotalVentas + NEW.Total
    WHERE EmployeeId = (
        SELECT SupportRepId FROM Customer WHERE CustomerId = NEW.CustomerId
    );
END//
DELIMITER ;

-- AuditarActualizacionCliente
DELIMITER //
CREATE TRIGGER AuditarActualizacionCliente
AFTER UPDATE ON Customer
FOR EACH ROW
BEGIN
    INSERT INTO AuditoriaCliente (CustomerId, FechaCambio, DatosAnteriores, DatosNuevos)
    VALUES (OLD.CustomerId, NOW(), CONCAT(OLD.FirstName,' ',OLD.LastName), CONCAT(NEW.FirstName,' ',NEW.LastName));
END//
DELIMITER ;

-- RegistrarHistorialPrecioCancion
DELIMITER //
CREATE TRIGGER RegistrarHistorialPrecioCancion
BEFORE UPDATE ON Track
FOR EACH ROW
BEGIN
    IF OLD.UnitPrice <> NEW.UnitPrice THEN
        INSERT INTO HistorialPrecio (TrackId, PrecioAnterior, PrecioNuevo, FechaCambio)
        VALUES (OLD.TrackId, OLD.UnitPrice, NEW.UnitPrice, NOW());
    END IF;
END//
DELIMITER ;

-- NotificarCancelacionVenta
DELIMITER //
CREATE TRIGGER NotificarCancelacionVenta
AFTER DELETE ON Invoice
FOR EACH ROW
BEGIN
    INSERT INTO NotificacionesCancelacion (InvoiceId, FechaCancelacion)
    VALUES (OLD.InvoiceId, NOW());
END//
DELIMITER ;

-- RestringirCompraConSaldoDeudor
DELIMITER //
CREATE TRIGGER RestringirCompraConSaldoDeudor
BEFORE INSERT ON Invoice
FOR EACH ROW
BEGIN
    DECLARE saldo DECIMAL(10,2);
    SELECT Saldo INTO saldo FROM ClienteSaldos WHERE CustomerId = NEW.CustomerId;
    IF saldo < 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Cliente con saldo deudor no puede realizar compras';
    END IF;
END//
DELIMITER ;
