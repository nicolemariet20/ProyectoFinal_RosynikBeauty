

-- PROYECTO FINAL: ROSYNIK BEAUTY
-- ARCHIVO: 01_ddl.sql
-- DESCRIPCION: Creacion de mi base de datos

USE master;
GO

-- Crear mi base de datos 
CREATE DATABASE RosynikBeautyDB;
GO

USE RosynikBeautyDB;
GO

-- 1. MI TABLA CLIENTES


CREATE TABLE CLIENTES (
    ClienteID INT IDENTITY(1,1) NOT NULL,
    Nombre NVARCHAR(50) NOT NULL,
    Apellido NVARCHAR(50) NOT NULL,
    Telefono VARCHAR(15) NOT NULL,
    Correo VARCHAR(100) NOT NULL,
    FechaRegistro DATE NOT NULL
        CONSTRAINT DF_Clientes_FechaRegistro DEFAULT (CONVERT(DATE, GETDATE())),

    CONSTRAINT PK_Clientes PRIMARY KEY (ClienteID),
    CONSTRAINT UQ_Clientes_Correo UNIQUE (Correo)
);
GO


-- 2. MI TABLA EMPLEADOS


CREATE TABLE EMPLEADOS (
    EmpleadoID INT IDENTITY(1,1) NOT NULL,
    Nombre NVARCHAR(50) NOT NULL,
    Apellido NVARCHAR(50) NOT NULL,
    Telefono VARCHAR(15) NOT NULL,
    Cargo NVARCHAR(50) NOT NULL,
    Salario DECIMAL(10,2) NOT NULL,

    CONSTRAINT PK_Empleados PRIMARY KEY (EmpleadoID),
    CONSTRAINT CK_Empleados_Salario CHECK (Salario > 0)
);
GO


-- 3. MI TABLA SERVICIOS


CREATE TABLE SERVICIOS (
    ServicioID INT IDENTITY(1,1) NOT NULL,
    NombreServicio NVARCHAR(100) NOT NULL,
    Descripcion NVARCHAR(250),
    Precio DECIMAL(10,2) NOT NULL,
    DuracionMinutos INT NOT NULL,

    CONSTRAINT PK_Servicios PRIMARY KEY (ServicioID),
    CONSTRAINT CK_Servicios_Precio CHECK (Precio > 0),
    CONSTRAINT CK_Servicios_Duracion CHECK (DuracionMinutos > 0)
);
GO


-- 4. MI TABLA CITAS


CREATE TABLE CITAS (
    CitaID INT IDENTITY(1,1) NOT NULL,
    ClienteID INT NOT NULL,
    FechaCita DATE NOT NULL,
    HoraCita TIME NOT NULL,
    Estado NVARCHAR(20) NOT NULL
        CONSTRAINT DF_Citas_Estado DEFAULT ('Pendiente'),

    CONSTRAINT PK_Citas PRIMARY KEY (CitaID),

    CONSTRAINT FK_Citas_Clientes
        FOREIGN KEY (ClienteID)
        REFERENCES CLIENTES(ClienteID),

    CONSTRAINT CK_Citas_Estado
        CHECK (Estado IN ('Pendiente', 'Confirmada', 'Completada', 'Cancelada'))
);
GO


-- 5. MI TABLA DETALLECITA


CREATE TABLE DETALLECITA (
    DetalleCitaID INT IDENTITY(1,1) NOT NULL,
    CitaID INT NOT NULL,
    ServicioID INT NOT NULL,
    EmpleadoID INT NOT NULL,
    PrecioAplicado DECIMAL(10,2) NOT NULL,

    CONSTRAINT PK_DetalleCita PRIMARY KEY (DetalleCitaID),

    CONSTRAINT FK_DetalleCita_Citas
        FOREIGN KEY (CitaID)
        REFERENCES CITAS(CitaID),

    CONSTRAINT FK_DetalleCita_Servicios
        FOREIGN KEY (ServicioID)
        REFERENCES SERVICIOS(ServicioID),

    CONSTRAINT FK_DetalleCita_Empleados
        FOREIGN KEY (EmpleadoID)
        REFERENCES EMPLEADOS(EmpleadoID),

    CONSTRAINT CK_DetalleCita_Precio
        CHECK (PrecioAplicado > 0),

    CONSTRAINT UQ_DetalleCita_CitaServicio
        UNIQUE (CitaID, ServicioID)
);
GO


-- 6. MI TABLA PRODUCTOS


CREATE TABLE PRODUCTOS (
    ProductoID INT IDENTITY(1,1) NOT NULL,
    NombreProducto NVARCHAR(100) NOT NULL,
    Descripcion NVARCHAR(250),
    PrecioVenta DECIMAL(10,2) NOT NULL,
    Existencia INT NOT NULL
        CONSTRAINT DF_Productos_Existencia DEFAULT (0),

    CONSTRAINT PK_Productos PRIMARY KEY (ProductoID),
    CONSTRAINT CK_Productos_Precio CHECK (PrecioVenta > 0),
    CONSTRAINT CK_Productos_Existencia CHECK (Existencia >= 0)
);
GO


-- 7. MI TABLA VENTAS


CREATE TABLE VENTAS (
    VentaID INT IDENTITY(1,1) NOT NULL,
    ClienteID INT NOT NULL,
    EmpleadoID INT NOT NULL,
    FechaVenta DATETIME2 NOT NULL
        CONSTRAINT DF_Ventas_FechaVenta DEFAULT (SYSDATETIME()),
    MetodoPago NVARCHAR(30) NOT NULL,

    CONSTRAINT PK_Ventas PRIMARY KEY (VentaID),

    CONSTRAINT FK_Ventas_Clientes
        FOREIGN KEY (ClienteID)
        REFERENCES CLIENTES(ClienteID),

    CONSTRAINT FK_Ventas_Empleados
        FOREIGN KEY (EmpleadoID)
        REFERENCES EMPLEADOS(EmpleadoID),

    CONSTRAINT CK_Ventas_MetodoPago
        CHECK (MetodoPago IN ('Efectivo', 'Tarjeta', 'Transferencia'))
);
GO


-- 8. MI TABLA DETALLEVENTA


CREATE TABLE DETALLEVENTA (
    DetalleVentaID INT IDENTITY(1,1) NOT NULL,
    VentaID INT NOT NULL,
    ProductoID INT NOT NULL,
    Cantidad INT NOT NULL,
    PrecioUnitario DECIMAL(10,2) NOT NULL,

    CONSTRAINT PK_DetalleVenta PRIMARY KEY (DetalleVentaID),

    CONSTRAINT FK_DetalleVenta_Ventas
        FOREIGN KEY (VentaID)
        REFERENCES VENTAS(VentaID),

    CONSTRAINT FK_DetalleVenta_Productos
        FOREIGN KEY (ProductoID)
        REFERENCES PRODUCTOS(ProductoID),

    CONSTRAINT CK_DetalleVenta_Cantidad
        CHECK (Cantidad > 0),

    CONSTRAINT CK_DetalleVenta_Precio
        CHECK (PrecioUnitario > 0),

    CONSTRAINT UQ_DetalleVenta_VentaProducto
        UNIQUE (VentaID, ProductoID)
);
GO

