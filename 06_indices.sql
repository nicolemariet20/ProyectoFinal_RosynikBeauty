
-- PROYECTO FINAL: ROSYNIK BEAUTY
-- ARCHIVO: 06_indices.sql
-- DESCRIPCION: Creacion de indices para mejorar las consultas.

USE RosynikBeautyDB;
GO

-- 1. CREO UN INDICE PARA LAS CITAS
-- Me ayudara a buscar mas rapido las citas
-- de un cliente y ordenarlas por fecha.

IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_Citas_Cliente_Fecha'
      AND object_id = OBJECT_ID('CITAS')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_Citas_Cliente_Fecha
    ON CITAS (ClienteID, FechaCita);
END;
GO

-- 2. CREO UN INDICE PARA EL DETALLE DE CITAS
-- Me ayudara a encontrar mas rapido las citas
-- en las que se solicita un servicio especifico.

IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_DetalleCita_Servicio'
      AND object_id = OBJECT_ID('DETALLECITA')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_DetalleCita_Servicio
    ON DETALLECITA (ServicioID);
END;
GO
-- 3. CREO UN INDICE PARA LAS VENTAS
-- Me permitira buscar las ventas por fecha,
-- por ejemplo, para consultar las ventas del mes.

IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_Ventas_FechaVenta'
      AND object_id = OBJECT_ID('VENTAS')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_Ventas_FechaVenta
    ON VENTAS (FechaVenta);
END;
GO
-- 4. CREO UN INDICE PARA LOS PRODUCTOS VENDIDOS
-- Me ayudara a consultar mas rapido que productos
-- aparecen en los detalles de las ventas.

IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_DetalleVenta_Producto'
      AND object_id = OBJECT_ID('DETALLEVENTA')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_DetalleVenta_Producto
    ON DETALLEVENTA (ProductoID);
END;
GO

-- 5. CREO UN INDICE PARA LOS EMPLEADOS
-- Me permitira buscar las ventas realizadas
-- por un empleado especifico.

IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_Ventas_Empleado'
      AND object_id = OBJECT_ID('VENTAS')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_Ventas_Empleado
    ON VENTAS (EmpleadoID);
END;
GO

-- 6. COMPRUEBO LOS INDICES CREADOS
-- Aqui puedo ver los indices que tiene
-- cada una de mis tablas.

SELECT
    T.name AS Tabla,
    I.name AS Indice,
    I.type_desc AS TipoIndice
FROM sys.indexes I
INNER JOIN sys.tables T
    ON I.object_id = T.object_id
WHERE I.name IS NOT NULL
ORDER BY T.name, I.name;
GO

PRINT 'Indices creados y comprobados correctamente.';
GO


