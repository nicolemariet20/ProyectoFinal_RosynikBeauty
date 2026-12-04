
-- PROYECTO FINAL: ROSYNIK BEAUTY
-- ARCHIVO: 03_consultas.sql
-- DESCRIPCION: Consultas de informacion

USE RosynikBeautyDB;
GO


-- EN MIS CONSULTAS CON JOIN TENGO

-- 1. ¿Que clientes tienen citas y que servicios
-- han reservado?

SELECT
    C.CitaID,
    CL.Nombre + ' ' + CL.Apellido AS Cliente,
    S.NombreServicio AS Servicio,
    C.FechaCita,
    C.HoraCita,
    C.Estado
FROM CITAS C
INNER JOIN CLIENTES CL
    ON C.ClienteID = CL.ClienteID
INNER JOIN DETALLECITA DC
    ON C.CitaID = DC.CitaID
INNER JOIN SERVICIOS S
    ON DC.ServicioID = S.ServicioID
ORDER BY C.FechaCita;


-- 2. ¿Que empleados atendieron cada servicio
-- reservado por los clientes?

SELECT
    CL.Nombre + ' ' + CL.Apellido AS Cliente,
    S.NombreServicio AS Servicio,
    E.Nombre + ' ' + E.Apellido AS Empleado,
    DC.PrecioAplicado
FROM DETALLECITA DC
INNER JOIN CITAS C
    ON DC.CitaID = C.CitaID
INNER JOIN CLIENTES CL
    ON C.ClienteID = CL.ClienteID
INNER JOIN SERVICIOS S
    ON DC.ServicioID = S.ServicioID
INNER JOIN EMPLEADOS E
    ON DC.EmpleadoID = E.EmpleadoID;


-- 3. ¿Que productos se vendieron,
-- en que cantidad y a que precio?

SELECT
    V.VentaID,
    CL.Nombre + ' ' + CL.Apellido AS Cliente,
    P.NombreProducto AS Producto,
    DV.Cantidad,
    DV.PrecioUnitario,
    DV.Cantidad * DV.PrecioUnitario AS Subtotal
FROM VENTAS V
INNER JOIN CLIENTES CL
    ON V.ClienteID = CL.ClienteID
INNER JOIN DETALLEVENTA DV
    ON V.VentaID = DV.VentaID
INNER JOIN PRODUCTOS P
    ON DV.ProductoID = P.ProductoID
ORDER BY V.VentaID;



-- EN MIS CONSULTAS CON AGREGACION TENGO:


-- 4. ¿Cuanto dinero se ha vendido
-- por cada metodo de pago?

SELECT
    MetodoPago,
    COUNT(*) AS CantidadVentas,
    SUM(TotalVenta) AS TotalRecaudado
FROM (
    SELECT
        V.VentaID,
        V.MetodoPago,
        SUM(DV.Cantidad * DV.PrecioUnitario) AS TotalVenta
    FROM VENTAS V
    INNER JOIN DETALLEVENTA DV
        ON V.VentaID = DV.VentaID
    GROUP BY V.VentaID, V.MetodoPago
) AS VentasCalculadas
GROUP BY MetodoPago
ORDER BY TotalRecaudado DESC;


-- 5. ¿Cuales son los servicios mas solicitados?

SELECT
    S.NombreServicio,
    COUNT(DC.DetalleCitaID) AS VecesSolicitado,
    SUM(DC.PrecioAplicado) AS IngresosGenerados
FROM SERVICIOS S
INNER JOIN DETALLECITA DC
    ON S.ServicioID = DC.ServicioID
GROUP BY S.ServicioID, S.NombreServicio
ORDER BY VecesSolicitado DESC;


-- 6. ¿Cuales clientes han realizado compras
-- superiores a 500 pesos?

SELECT
    CL.ClienteID,
    CL.Nombre + ' ' + CL.Apellido AS Cliente,
    SUM(DV.Cantidad * DV.PrecioUnitario) AS TotalComprado
FROM CLIENTES CL
INNER JOIN VENTAS V
    ON CL.ClienteID = V.ClienteID
INNER JOIN DETALLEVENTA DV
    ON V.VentaID = DV.VentaID
GROUP BY CL.ClienteID, CL.Nombre, CL.Apellido
HAVING SUM(DV.Cantidad * DV.PrecioUnitario) > 500
ORDER BY TotalComprado DESC;


