
-- PROYECTO FINAL: ROSYNIK BEAUTY
-- ARCHIVO: 02_datos.sql
-- DESCRIPCION: Insercion de datos en mis tablas

USE RosynikBeautyDB;
GO

    -- 1. EN MI TABLA DE CLIENTES PUSE 10 REGISTROS

    INSERT INTO CLIENTES
    (Nombre, Apellido, Telefono, Correo, FechaRegistro)
    VALUES
    (N'Ana', N'Martinez', '8095551001', 'ana@gmail.com', '2026-01-05'),
    (N'Laura', N'Rodriguez', '8095551002', 'laura@gmail.com', '2026-01-08'),
    (N'Carolina', N'Perez', '8095551003', 'carolina@gmail.com', '2026-01-10'),
    (N'Maria', N'Gonzalez', '8095551004', 'maria@gmail.com', '2026-01-12'),
    (N'Paola', N'Fernandez', '8095551005', 'paola@gmail.com', '2026-01-15'),
    (N'Gabriela', N'Sanchez', '8095551006', 'gabriela@gmail.com', '2026-01-18'),
    (N'Valentina', N'Lopez', '8095551007', 'valentina@gmail.com', '2026-01-20'),
    (N'Camila', N'Ramirez', '8095551008', 'camila@gmail.com', '2026-01-22'),
    (N'Isabella', N'Torres', '8095551009', 'isabella@gmail.com', '2026-01-25'),
    (N'Sofia', N'Castillo', '8095551010', 'sofia@gmail.com', '2026-01-28');

    -- 2.EN MI TABLA DE EMPLEADOS IGUAL 

    INSERT INTO EMPLEADOS
    (Nombre, Apellido, Telefono, Cargo, Salario)
    VALUES
    (N'Rosa', N'Martinez', '8095552001', N'Administradora', 35000),
    (N'Elena', N'Perez', '8095552002', N'Estilista', 22000),
    (N'Lucia', N'Gomez', '8095552003', N'Manicurista', 20000),
    (N'Andrea', N'Ramirez', '8095552004', N'Pedicurista', 19000),
    (N'Natalia', N'Lopez', '8095552005', N'Colorista', 25000),
    (N'Beatriz', N'Torres', '8095552006', N'Estilista', 22000),
    (N'Claudia', N'Sanchez', '8095552007', N'Manicurista', 20000),
    (N'Patricia', N'Diaz', '8095552008', N'Asistente', 18000),
    (N'Adriana', N'Castillo', '8095552009', N'Pedicurista', 19000),
    (N'Juliana', N'Fernandez', '8095552010', N'Encargada de ventas', 21000);

    -- 3. EN MI TABLA DE SERVICIOS 

    INSERT INTO SERVICIOS
    (NombreServicio, Descripcion, Precio, DuracionMinutos)
    VALUES
    (N'Manicura', N'Arreglo y cuidado de las uñas de las manos', 500, 45),
    (N'Pedicura', N'Cuidado y embellecimiento de los pies', 700, 60),
    (N'Uñas acrilicas', N'Aplicacion de extensiones de uñas acrilicas', 1500, 120),
    (N'Gel semipermanente', N'Esmaltado de larga duracion', 900, 60),
    (N'Corte de cabello', N'Corte y estilizado del cabello', 600, 45),
    (N'Lavado y secado', N'Lavado y secado profesional', 450, 40),
    (N'Tinte de cabello', N'Aplicacion de coloracion capilar', 2500, 150),
    (N'Tratamiento capilar', N'Hidratacion y reparacion del cabello', 1200, 90),
    (N'Peinado', N'Peinado para ocasiones especiales', 1000, 60),
    (N'Cejas', N'Diseño y depilacion de cejas', 350, 30);

    -- 4. MI TABLAS DE PRODUCTOS 

    INSERT INTO PRODUCTOS
    (NombreProducto, Descripcion, PrecioVenta, Existencia)
    VALUES
    (N'Shampoo hidratante', N'Shampoo para cabello seco', 450, 30),
    (N'Acondicionador', N'Acondicionador nutritivo', 400, 25),
    (N'Mascarilla capilar', N'Mascarilla reparadora', 650, 20),
    (N'Aceite capilar', N'Aceite para brillo y nutricion', 350, 40),
    (N'Esmalte rojo', N'Esmalte de uñas color rojo', 180, 50),
    (N'Esmalte rosado', N'Esmalte de uñas color rosado', 180, 45),
    (N'Crema para manos', N'Crema hidratante para manos', 300, 30),
    (N'Removedor de esmalte', N'Liquido removedor de esmalte', 150, 35),
    (N'Protector termico', N'Protector para herramientas de calor', 550, 18),
    (N'Gel fijador', N'Gel para fijacion de peinados', 320, 22);

    -- 5. MI TABLA DE CITAS 

    INSERT INTO CITAS
    (ClienteID, FechaCita, HoraCita, Estado)
    VALUES
    (1, '2026-12-01', '09:00', N'Confirmada'),
    (2, '2026-12-01', '10:00', N'Confirmada'),
    (3, '2026-12-02', '09:30', N'Pendiente'),
    (4, '2026-12-02', '11:00', N'Completada'),
    (5, '2026-12-03', '12:00', N'Confirmada'),
    (6, '2026-12-03', '14:00', N'Pendiente'),
    (7, '2026-12-04', '09:00', N'Completada'),
    (8, '2026-12-04', '10:30', N'Confirmada'),
    (9, '2026-12-05', '13:00', N'Pendiente'),
    (10, '2026-12-05', '15:00', N'Confirmada');

    -- 6. MI TABLA DE VENTAS 

    INSERT INTO VENTAS
    (ClienteID, EmpleadoID, FechaVenta, MetodoPago)
    VALUES
    (1, 10, '2026-11-01T09:15:00', N'Efectivo'),
    (2, 10, '2026-11-02T10:20:00', N'Tarjeta'),
    (3, 1, '2026-11-03T11:30:00', N'Transferencia'),
    (4, 10, '2026-11-04T12:00:00', N'Efectivo'),
    (5, 1, '2026-11-05T13:15:00', N'Tarjeta'),
    (6, 10, '2026-11-06T14:30:00', N'Transferencia'),
    (7, 1, '2026-11-07T09:45:00', N'Efectivo'),
    (8, 10, '2026-11-08T10:50:00', N'Tarjeta'),
    (9, 1, '2026-11-09T11:10:00', N'Efectivo'),
    (10, 10, '2026-11-10T15:00:00', N'Transferencia');

    -- 7. MI TABLA DE DETALLECITA (10 REGISTROS)

    INSERT INTO DETALLECITA
    (CitaID, ServicioID, EmpleadoID, PrecioAplicado)
    VALUES
    (1, 1, 3, 500),
    (2, 2, 4, 700),
    (3, 3, 3, 1500),
    (4, 4, 7, 900),
    (5, 5, 2, 600),
    (6, 6, 6, 450),
    (7, 7, 5, 2500),
    (8, 8, 2, 1200),
    (9, 9, 6, 1000),
    (10, 10, 9, 350);

    -- 8. MI TABLA DE DETALLEVENTA 

    INSERT INTO DETALLEVENTA
    (VentaID, ProductoID, Cantidad, PrecioUnitario)
    VALUES
    (1, 1, 2, 450),
    (2, 2, 1, 400),
    (3, 3, 2, 650),
    (4, 4, 1, 350),
    (5, 5, 3, 180),
    (6, 6, 2, 180),
    (7, 7, 1, 300),
    (8, 8, 2, 150),
    (9, 9, 1, 550),
    (10, 10, 2, 320);



