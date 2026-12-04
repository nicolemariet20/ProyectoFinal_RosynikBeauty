
-- PROYECTO FINAL: ROSYNIK BEAUTY
-- ARCHIVO: 05_seguridad.sql
-- DESCRIPCION: Creacion y prueba de permisos para un usuario.

USE RosynikBeautyDB;
GO

-- 1. CREO UN ROL PARA CONSULTAR LAS VENTAS
-- Este rol tendra permisos limitados dentro
-- de mi base de datos.

IF NOT EXISTS (
    SELECT 1
    FROM sys.database_principals
    WHERE name = 'ROL_ConsultaVentas'
)
BEGIN
    CREATE ROLE ROL_ConsultaVentas;
END;
GO

-- 2. CREO UN USUARIO PARA HACER LAS PRUEBAS
-- Este usuario no tendra permisos para entrar
-- directamente a todas las tablas.

IF NOT EXISTS (
    SELECT 1
    FROM sys.database_principals
    WHERE name = 'USR_RosynikConsulta'
)
BEGIN
    CREATE USER USR_RosynikConsulta WITHOUT LOGIN;
END;
GO

-- 3. AGREGO EL USUARIO AL ROL
-- De esta manera recibe los permisos que
-- le asigne al rol.

IF NOT EXISTS (
    SELECT 1
    FROM sys.database_role_members RM
    INNER JOIN sys.database_principals R
        ON RM.role_principal_id = R.principal_id
    INNER JOIN sys.database_principals U
        ON RM.member_principal_id = U.principal_id
    WHERE R.name = 'ROL_ConsultaVentas'
      AND U.name = 'USR_RosynikConsulta'
)
BEGIN
    ALTER ROLE ROL_ConsultaVentas
    ADD MEMBER USR_RosynikConsulta;
END;
GO

-- 4. LE DOY PERMISOS AL ROL
-- Permitire consultar mi vista de ventas
-- y ejecutar el procedimiento almacenado.
-- No le dare acceso directo a las tablas.

GRANT SELECT ON OBJECT::VW_VentasDetalle
TO ROL_ConsultaVentas;
GO

GRANT EXECUTE ON OBJECT::SP_RegistrarVenta
TO ROL_ConsultaVentas;
GO

-- 5. COMPRUEBO LOS PERMISOS DEL USUARIO
-- Verifico que pueda consultar la vista
-- y que tenga permiso para ejecutar el SP.

EXECUTE AS USER = 'USR_RosynikConsulta';

-- Pruebo si puede consultar las ventas.
SELECT TOP 5 *
FROM VW_VentasDetalle;

-- Compruebo si puede ejecutar el procedimiento.
SELECT HAS_PERMS_BY_NAME(
    'SP_RegistrarVenta',
    'OBJECT',
    'EXECUTE'
) AS TienePermisoEjecutar;

-- Compruebo que no tenga acceso directo
-- a la tabla de productos.
SELECT HAS_PERMS_BY_NAME(
    'PRODUCTOS',
    'OBJECT',
    'SELECT'
) AS TienePermisoConsultarProductos;

-- Regreso a mi usuario normal.
REVERT;
GO

PRINT 'Prueba de seguridad finalizada.';
GO
