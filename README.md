PROYECTO FINAL: ROSYNIK BEAUTY

1. ¿De qué trata mi proyecto?

Para este proyecto decidí trabajar con Rosynik Beauty, un salón de belleza que ofrece diferentes servicios de cuidado personal, además de la venta de productos.

La idea de crear esta base de datos es tener toda la información del negocio mejor organizada y poder llevar un control de los clientes, empleados, citas, servicios, productos y ventas.

2. ¿Qué contiene mi base de datos?

Mi base de datos está formada por 8 tablas:

- CLIENTES: guardo los datos de las personas que visitan el salón.
- EMPLEADOS: tengo la información de las personas que trabajan en el negocio.
- SERVICIOS: registro los diferentes servicios que ofrece Rosynik Beauty.
- CITAS: guardo las citas que realizan los clientes.
- DETALLECITA: relaciono las citas con los servicios que se van a realizar y los empleados encargados.
- PRODUCTOS: registro los productos que se venden y la cantidad disponible.
- VENTAS: guardo la información de las ventas realizadas.
- DETALLEVENTA: registro los productos que forman parte de cada venta.

También utilicé las tablas DETALLECITA y DETALLEVENTA para relacionar información que puede tener una relación de muchos a muchos.

3. Archivos del proyecto

Para organizar mejor el trabajo, dividí el proyecto en seis archivos SQL:

- 01_ddl.sql: aquí creo la base de datos, las tablas y sus relaciones.
- 02_datos.sql: agrego los datos de prueba para trabajar con la información.
- 03_consultas.sql: realizo consultas para obtener información sobre clientes, citas, servicios y ventas.
- 04_objetos.sql: creo una vista, un procedimiento almacenado y un trigger que actualiza automáticamente el inventario cuando se registra una venta.
- 05_seguridad.sql: creo un rol y un usuario para probar los permisos dentro de la base de datos.
- 06_indices.sql: creo índices para facilitar la búsqueda de información en algunas tablas.

También agregué el archivo der.png, donde se puede observar el diagrama entidad-relación y cómo están conectadas las tablas.

4. Orden para ejecutar los archivos

Para que todo funcione correctamente, los archivos deben ejecutarse en este orden:

1. 01_ddl.sql
2. 02_datos.sql
3. 03_consultas.sql
4. 04_objetos.sql
5. 05_seguridad.sql
6. 06_indices.sql

5. Herramientas utilizadas

Para realizar este proyecto utilicé:

- SQL Server.
- SQL Server Management Studio (SSMS).
- Lenguaje SQL.

 6. Lo que aprendí con este proyecto

Con este proyecto pude poner en práctica lo aprendido sobre el diseño de bases de datos, la creación de tablas, las relaciones entre ellas, las consultas y el uso de procedimientos almacenados y triggers.

También aprendí la importancia de organizar correctamente la información para evitar datos repetidos y mantener un mejor control de las operaciones de un negocio.

En general, este proyecto me permitió crear una base de datos que puede ayudar a Rosynik Beauty a llevar un mejor control de sus actividades diarias.