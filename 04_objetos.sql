
-- PROYECTO FINAL: ROSYNIK BEAUTY
-- ARCHIVO: 04_objetos.sql
-- DESCRIPCION: Vista, procedimiento y trigger

USE RosynikBeautyDB;
GO

-- =============================================
-- 1. CREO MI VISTA
-- Pregunta: ¿Que productos se han vendido
-- y cuanto dinero se ha generado?
-- =============================================

CREATE OR ALTER VIEW VW_VentasDetalle
AS
SELECT
    V.VentaID,
    V.FechaVenta,
    CL.Nombre + ' ' + CL.Apellido AS Cliente,
    E.Nombre + ' ' + E.Apellido AS Empleado,
    V.MetodoPago,
    P.NombreProducto AS Producto,
    DV.Cantidad,
    DV.PrecioUnitario,
    DV.Cantidad * DV.PrecioUnitario AS Subtotal
FROM VENTAS V
INNER JOIN CLIENTES CL
    ON V.ClienteID = CL.ClienteID
INNER JOIN EMPLEADOS E
    ON V.EmpleadoID = E.EmpleadoID
INNER JOIN DETALLEVENTA DV
    ON V.VentaID = DV.VentaID
INNER JOIN PRODUCTOS P
    ON DV.ProductoID = P.ProductoID;
GO

-- Esto es para probar mi vista

SELECT *
FROM VW_VentasDetalle;
GO


-- =============================================
-- 2. AQUI CREO UN PROCEDIMIENTO ALMACENADO
-- Permite registrar una venta y sus productos.
-- Valida los datos antes de realizar la venta.
-- =============================================

CREATE OR ALTER PROCEDURE SP_RegistrarVenta
    @ClienteID INT,
    @EmpleadoID INT,
    @ProductoID INT,
    @Cantidad INT,
    @MetodoPago NVARCHAR(30)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY

        -- Valido la cantidad
        IF @Cantidad <= 0
            THROW 50001, 'La cantidad debe ser mayor que cero.', 1;

        -- Valido mi cliente
        IF NOT EXISTS (
            SELECT 1
            FROM CLIENTES
            WHERE ClienteID = @ClienteID
        )
            THROW 50002, 'El cliente no existe.', 1;

        -- Valido el empleado
        IF NOT EXISTS (
            SELECT 1
            FROM EMPLEADOS
            WHERE EmpleadoID = @EmpleadoID
        )
            THROW 50003, 'El empleado no existe.', 1;

        -- Valido el producto
        IF NOT EXISTS (
            SELECT 1
            FROM PRODUCTOS
            WHERE ProductoID = @ProductoID
        )
            THROW 50004, 'El producto no existe.', 1;

        BEGIN TRANSACTION;

        DECLARE @VentaID INT;
        DECLARE @Precio DECIMAL(10,2);

        -- Obtengo el precio del producto
        SELECT @Precio = PrecioVenta
        FROM PRODUCTOS
        WHERE ProductoID = @ProductoID;

        -- Registro encabezado de venta
        INSERT INTO VENTAS
        (ClienteID, EmpleadoID, MetodoPago)
        VALUES
        (@ClienteID, @EmpleadoID, @MetodoPago);

        SET @VentaID = SCOPE_IDENTITY();

        -- Registro el detalle de venta
        -- El trigger descontara el inventario.
        INSERT INTO DETALLEVENTA
        (VentaID, ProductoID, Cantidad, PrecioUnitario)
        VALUES
        (@VentaID, @ProductoID, @Cantidad, @Precio);

        COMMIT TRANSACTION;

        PRINT 'Venta registrada correctamente.';
        PRINT 'Numero de venta:';
        PRINT @VentaID;

    END TRY
    BEGIN CATCH

        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        THROW;

    END CATCH;
END;
GO


-- =============================================
-- 3. CREO UN TRIGGER
-- Aqui descuento automaticamente los productos
-- vendidos del inventario.
-- Soporta inserciones de varias filas.
-- =============================================

CREATE OR ALTER TRIGGER TR_ActualizarInventario
ON DETALLEVENTA
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    -- Agrupar cantidades por producto.
    DECLARE @Consumo TABLE (
        ProductoID INT PRIMARY KEY,
        CantidadTotal INT
    );

    INSERT INTO @Consumo (ProductoID, CantidadTotal)
    SELECT
        ProductoID,
        SUM(Cantidad)
    FROM inserted
    GROUP BY ProductoID;

    -- Validar que exista inventario suficiente.
    IF EXISTS (
        SELECT 1
        FROM PRODUCTOS P WITH (UPDLOCK, HOLDLOCK)
        INNER JOIN @Consumo C
            ON P.ProductoID = C.ProductoID
        WHERE P.Existencia < C.CantidadTotal
    )
    BEGIN
        THROW 50005,
        'Inventario insuficiente para completar la venta.',
        1;
    END;

    -- Descontar todas las cantidades.
    UPDATE P
    SET P.Existencia = P.Existencia - C.CantidadTotal
    FROM PRODUCTOS P
    INNER JOIN @Consumo C
        ON P.ProductoID = C.ProductoID;

    PRINT 'Inventario actualizado correctamente.';

END;
GO


-- =============================================
-- 4. AQUI HAGO UNA PRUEBA DEL PROCEDIMIENTO
-- Registra una venta de prueba.
-- =============================================

EXEC SP_RegistrarVenta
    @ClienteID = 1,
    @EmpleadoID = 10,
    @ProductoID = 1,
    @Cantidad = 2,
    @MetodoPago = N'Efectivo';
GO


-- =============================================
-- 5. COMPROBAR MI INVENTARIO
-- =============================================

SELECT
    ProductoID,
    NombreProducto,
    Existencia
FROM PRODUCTOS
WHERE ProductoID = 1;
GO

