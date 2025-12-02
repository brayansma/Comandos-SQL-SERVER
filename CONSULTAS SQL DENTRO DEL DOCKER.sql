--CREATE DATABASE prueba2;

 -- DROP DATABASE prueba2;

SELECT * FROM sys.databases;

-- Modificar el nombre de la Base de datos
ALTER DATABASE pruebaSteven modify name = Principal;

CREATE TABLE Empleados(
idempleado int,
nombre varchar(20),
apellido varchar(30),
edad numeric(2),
telefono numeric(10),
direccion varchar(100),
fecha_nacimiento date,
salario decimal(18,2),
activo char(2)
);

exec sp_help empleados;

INSERT INTO Empleados values(1,'José','Feliciano',35,3219037735,
'calle primera no 1', '1980-06-03',30000.00, 'SI'
);
INSERT INTO Empleados values(2,'Manuel','Gonzales',25,3238887736,
'calle primera no 2', '1977-06-02',45000.00, 'NO'
);
SELECT * FROM Empleados;

SELECT * FROM SYS.TABLES;

-- RENOMBRAR UNA TABLA 
exec sp_rename 'Empleados', 'Usuarios';
SELECT * FROM Usuarios;

-- RENOMBRAR UNA TABLA 
exec sp_rename 'Usuarios', 'Empleados';
SELECT * FROM Empleados;
----------------------------------------------
-- CREA UAN BD 
CREATE DATABASE Prueba2;
-- SELECCIONA LA BD
USE Prueba2;
create table prueba(
campo int
);
-- CONSULTA LAS TABLAS EN LA BD
SELECT * FROM SYS.tables;
DROP TABLE prueba;
----------------------------------------------
USE Principal;
DELETE FROM Empleados;
-- https://www.mediafire.com/file/r3ni3k7r0az83bw/inserts_empleados.txt/file 
insert into empleados values (1, 'Juan', 'Pérez', 25, 1234567890, 'Calle 123', '1978-06-15', 2500.00, 'NO');
  insert into empleados values (2, 'María', 'López', 30, 9876543210, 'Avenida 456', '1980-03-20', 3000.00, 'SI');
  insert into empleados values (3, 'Carlos', 'González', 28, 5555555555, 'Calle 789', '1979-11-10', 2800.00, 'SI');
  insert into empleados values (4, 'Ana', 'Martínez', 35, 9998887770, 'Avenida 012', '1977-09-05', 3500.00, 'SI');
  insert into empleados values (5, 'Pedro', 'Sánchez', 22, 1112223334, 'Calle 567', '1980-01-25', 2000.00, 'SI');
  insert into empleados values (6, 'Laura', 'Ramírez', 31, 4444444444, 'Avenida 890', '1978-07-12', 3200.00, 'NO');
  insert into empleados values (7, 'Luis', 'Torres', 29, 7777777777, 'Calle 345', '1979-04-18', 2700.00, 'NO');
  insert into empleados values (8, 'Carmen', 'Hernández', 27, 6666666666, 'Avenida 678', '1980-02-03', 2600.00, 'SI');
  insert into empleados values (9, 'Jorge', 'García', 33, 2223334445, 'Calle 901', '1977-12-27', 3400.00, 'NO');
  insert into empleados values (10, 'Silvia', 'Lara', 24, 8889990000, 'Avenida 234', '1980-05-09', 2200.00, 'SI');
  insert into empleados values (11, 'Roberto', 'Rojas', 26, 3334445556, 'Calle 567', '1979-02-14', 2400.00, 'NO');
  insert into empleados values (12, 'Patricia', 'Cruz', 32, 2223334444, 'Avenida 890', '1978-08-21', 3100.00, 'SI');
  insert into empleados values (13, 'Daniel', 'Gómez', 29, 5556667778, 'Calle 123', '1979-06-06', 2800.00, 'SI');
  insert into empleados values (14, 'Sara', 'Vargas', 34, 6667778889, 'Avenida 456', '1977-04-01', 3300.00, 'SI');
  insert into empleados values (15, 'Hugo', 'Orozco', 23, 9998887776, 'Calle 789', '1980-03-16', 2100.00, 'SI');

  SELECT * FROM EMPLEADOS;
  SELECT * FROM EMPLEADOS WHERE NOMBRE = 'Jorge';
  SELECT * FROM EMPLEADOS WHERE EDAD = 29;

  -- TRUNCATE TABLE VACIAR LA TABLA
TRUNCATE TABLE EMPLEADOS;

-- ELIMINAR REGISTRO ESPECIFICO
DELETE FROM EMPLEADOS WHERE idempleado = 7;

-- ALTERAR LA TABLA
-- AGREGAR UNA COLUMNA A LA TABLA
ALTER TABLE EMPLEADOS ADD sexo CHAR(1);

-- ELIMINAR UNA COLUMNA A LA TABLA
ALTER TABLE EMPLEADOS DROP COLUMN sexo; 

-- OPERADORES RELACIONALES
SELECT * FROM Empleados WHERE idempleado = 3;
SELECT * FROM Empleados WHERE EDAD != 25;
SELECT * FROM Empleados WHERE EDAD <> 25;
SELECT * FROM Empleados WHERE  SALARIO > 2000;
SELECT * FROM Empleados WHERE SALARIO < 3000;
SELECT * FROM Empleados WHERE SALARIO <= 2500;
SELECT * FROM Empleados WHERE SALARIO >= 2500;
/*
ESTO ES PARA COMENTAR LINEAS
DE CODIGO PARA 
VARIAS LINEAS
*/
-- CAMBIAR NOMBRE DEL CAMPO
EXEC SP_RENAME 'Empleados.idempleado','id';
SELECT * FROM Empleados;
EXEC SP_RENAME 'Empleados.id','ID';
EXEC SP_RENAME 'Empleados.nombre','NOMBRE';
EXEC SP_RENAME 'Empleados.apellido','APELLIDO';
EXEC SP_RENAME 'Empleados.edad','EDAD';
EXEC SP_RENAME 'Empleados.telefono','TELEFONO';
EXEC SP_RENAME 'Empleados.direccion','DIRECCION';
EXEC SP_RENAME 'Empleados.fecha_nacimiento','FECHA_NACIMINETO';
EXEC SP_RENAME 'Empleados.salario','SALARIO';
EXEC SP_RENAME 'Empleados.activo','ACTIVO';


-- ACTUALIZAR REGISTROS DE UNA TABLA
UPDATE Empleados SET TELEFONO = 800333444
WHERE ID = 3;

SELECT * FROM EMPLEADOS;
UPDATE Empleados SET ACTIVO = 'SI';
UPDATE EMPLEADOS SET ACTIVO = 'NO' WHERE ID IN(1,3,5,7,9);

CREATE TABLE salarios(
nombre varchar(20),
apellido varchar(30),
salario decimal(18,2)
);
SELECT * FROM SALARIOS;
-- INSERTAR REGISTROS DESDE OTRA TABLA
INSERT INTO salarios (nombre, apellido, salario) 
SELECT nombre, apellido, salario FROM Empleados;

TRUNCATE TABLE salarios;

INSERT INTO salarios (nombre, apellido, salario) 
SELECT nombre, apellido, salario FROM Empleados
WHERE salario > 2500;

-- LISTAR UNA CANTIDAD DE REGISTROS
SELECT TOP 5 * FROM EMPLEADOS;
--LISTAR UN 50% DE LOS REGISTROS DE LA TABLA
SELECT TOP 50 PERCENT * FROM EMPLEADOS;
-- LISTAR LOS PRIMEROS 3 REGISTROS ACTIVOS 
SELECT TOP 3 * FROM EMPLEADOS WHERE ACTIVO = 'NO';

CREATE TABLE clientes(
idcliente int,
nombre varchar(10),
apellido varchar(20),
direccion varchar(100)
); 

-- link de los registros
-- https://www.mediafire.com/file/3px5u32tzvtrw9j/VALORES_NULL.txt.sql/file

insert into clientes values(1,'Juan','Perez','Calle A, Ciudad');
insert into clientes values(2, 'Maria', NULL, 'Calle B Ciudad');
insert into clientes values(3,'Carlos','Lopez', NULL);
insert into clientes values(4, NULL, 'Rodriguez', 'Calle D Ciudad');
insert into clientes values(5,'Pedro', NULL, NULL);
insert into clientes values(6,NULL ,NULL,  'Calle D Ciudad');
insert into clientes values(7,'Luis','Gonzales', 'Calle G Ciudad');
insert into clientes values(8, NULL, 'Díaz', NULL);
insert into clientes values(9,'Jorge', NULL,' Calle I Ciudad');
insert into clientes values(10,NULL, NULL, NULL);
insert into clientes values(11,'Ana', 'Hernandez', 'Calle M Ciudad');
insert into clientes values(12,NULL, NULL, 'Calle M Ciudad'); 
insert into clientes values(13,NULL, 'Sanchez', NULL);
insert into clientes values(14,'Sofía', NULL, 'Calle M Ciudad');
insert into clientes values(15,NULL, NULL,  'Calle P Ciudad');
insert into clientes values(16,'Daniel', 'Garcia', NULL);
insert into clientes values(17,'Martha','Fernandez', NULL);
insert into clientes values(18,NULL, 'Martinez',  'Calle Q Ciudad');
insert into clientes values(19,'Pablo', NULL, NULL);
insert into clientes values(20, NULL, 'Lopez', 'Calle S Ciudad');

SELECT * FROM CLIENTES;
TRUNCATE TABLE CLIENTES;
SELECT * FROM CLIENTES WHERE NOMBRE IS NULL;
SELECT * FROM CLIENTES WHERE NOMBRE IS NOT NULL;

UPDATE clientes SET direccion = 'no tiene' 
where direccion IS NULL;

DELETE FROM clientes WHERE NOMBRE IS NULL;
DROP TABLE clientes;

CREATE TABLE clientes(
idcliente int NOT NULL,
nombre varchar(10) NOT NULL,
direccion varchar(100) NOT NULL,
telefono numeric(10) NULL,
email varchar(50) NULL
); 

INSERT INTO clientes 
VALUES(1,'Jose','calle primera', null, 'email@.com');

INSERT INTO clientes 
VALUES(1,'Manuel','calle segunda', null, null);
------------------------------------------------------------
-- CONSTRAINTS - PRIMARY KEY
--FORMA 1 DE CREAR TABLA
CREATE TABLE Personas(
idpersona int primary key,
nombre varchar(10) not null,
edad int not null
);
INSERT INTO personas values(1, 'Jose',50);
INSERT INTO personas values(2, 'Tomas',40);

SELECT * FROM PERSONAS;
DROP TABLE Personas;
--FORMA 2 DE CREAR TABLA
CREATE TABLE Personas(
idpersona int,
nombre varchar(10) not null,
edad int not null,
PRIMARY KEY(idpersona)
);
--FORMA 3 DE CREAR TABLA
CREATE TABLE Personas(
idpersona int,
nombre varchar(10) not null,
edad int not null,
CONSTRAINT PK_enlace_persona PRIMARY KEY(idpersona)
);
--FORMA 4 DE CREAR TABLA
CREATE TABLE Personas(
idpersona int not null,
nombre varchar(10) not null,
edad int not null
);
-- Agregar la llave primaria
ALTER TABLE Personas add constraint PK_enlace_persona PRIMARY KEY (idpersona);
exec sp_help Personas;

-- eliminar una llave primaria
ALTER TABLE Personas DROP CONSTRAINT PK_enlace_persona;
-----------------------------------------------------------------
--USO DEL UNIQUE
DROP TABLE Personas;
CREATE TABLE Personas(
idpersona int not null unique,
nombre varchar(10),
edad int
);
INSERT INTO personas values(1, 'Alberto',30);
INSERT INTO personas values(1, 'Ana',50);

--  CREAR UNIQUE ESPECIFICO
CREATE TABLE Personas(
idpersona int not null,
nombre varchar(10),
edad int,
CONSTRAINT UQ_idpersona unique(idpersona)
);
exec sp_help Personas;
INSERT INTO personas values(1, 'Alberto',30);
INSERT INTO personas values(2, 'Ana',50);

-- CREAR UNIQUE PARA PERSONAS V2
CREATE TABLE Personas(
idpersona int not null,
clave varchar(10),
nombre varchar(10),
edad int,
CONSTRAINT UQ_idpersona unique(idpersona),
CONSTRAINT UQ_clave unique(clave)
);
INSERT INTO personas values(1,'clave1' ,'Alberto',30);
INSERT INTO personas values(2,'clave2' ,'Ana',50);

-- CREAR UNIQUE PARA PERSONAS V3
DROP TABLE Personas;
CREATE TABLE Personas(
idpersona int not null,
clave varchar(10),
nombre varchar(10),
edad int
);
ALTER TABLE personas ADD CONSTRAINT UQ_idpersona UNIQUE(idpersona);
ALTER TABLE personas ADD CONSTRAINT UQ_clave UNIQUE(clave);

-- borrar el unique
ALTER TABLE personas DROP CONSTRAINT UQ_clave;

----------------------------------------------------------------
-- CONSTRAINT CHECK
DROP TABLE personas;
CREATE TABLE personas(
id int not null,
nombre varchar(10),
edad int,
check (edad >= 18)
);

INSERT INTO personas VALUES (1,'Juan',18);
INSERT INTO personas VALUES (2,'Jose',12);
SELECT * FROM personas;

-- VERSION 2 DEL CHECK
DROP TABLE personas;
CREATE TABLE personas(
id int not null,
nombre varchar(10),
edad int check (edad >= 18)
);
-- VERSION 3 DEL CHECK
DROP TABLE personas;
CREATE TABLE personas(
id int not null,
nombre varchar(10),
edad int,
CONSTRAINT CK_edad CHECK (edad >= 18)
);
INSERT INTO personas VALUES (1,'Juan',18);
INSERT INTO personas VALUES (2,'Jose',12);

-- VERSION 4 DEL CHECK
DROP TABLE personas;
CREATE TABLE personas(
id int not null,
nombre varchar(10),
edad int
);
-- CREAR UN CHECK
ALTER TABLE personas ADD CHECK(edad >= 18);
-- BORRAR UN CHECK

INSERT INTO personas VALUES (1,'Juan',18);
INSERT INTO personas VALUES (2,'Jose',12);
EXEC sp_help personas;
ALTER TABLE personas DROP CONSTRAINT CK__personas__edad__5812160E;

-- USO DE LA PALABRA DEFAULT
DROP TABLE personas;
CREATE TABLE personas(
idpersonas int not null,
nombre varchar(10),
edad int not null,
ciudad varchar(50) default 'No tiene'
);
INSERT INTO personas VALUES(1,'Pedro',30, default);
SELECT * FROM personas;

-- VERSION 2 DE LA TABLA CON DEFAULT
DROP TABLE personas;
CREATE TABLE personas(
idpersonas int not null,
nombre varchar(10),
edad int not null,
ciudad varchar(50)
);

ALTER TABLE personas
ADD CONSTRAINT DF_ciudad
DEFAULT 'No tiene' for ciudad;

INSERT INTO personas VALUES(1,'Pedro',30, default);
SELECT * FROM personas;
--BORRAR LA REGLA
ALTER TABLE personas
DROP CONSTRAINT DF_ciudad;
INSERT INTO personas VALUES(1,'Pedro',30, default);

-- USO DEL IDENTITY
CREATE TABLE libros(
codigo INT IDENTITY,
titulo VARCHAR(60) NOT NULL,
autor VARCHAR(60) NOT NULL
);

INSERT INTO libros VALUES ('Cien anios de soledad','Gabriel Garcia Marquez');
INSERT INTO libros VALUES ('Harry Potter','J.K ROwling');
INSERT INTO libros VALUES ('Matar a un ruiseñor','Harper Lee');
SELECT * FROM libros; 

-------IDENTITY CON INCREMENTO -------------
DROP TABLE libros;
CREATE TABLE libros(
codigo INT IDENTITY(10,5),
titulo VARCHAR(60) NOT NULL,
autor VARCHAR(60) NOT NULL
);

-- SABER EL VALOR INICIAL DEL CODIGO DE LA TABLA LIBROS
SELECT IDENT_SEED('libros'); -- 10

--SABER EL VALOR DEL INCREMENTO EN LA TABLA LIBROS
SELECT IDENT_INCR('libros'); -- 5

-- HABILITAR LA INSERCION EN LA TABLA PARA EL CAMPO IDENTITY
SET IDENTITY_INSERT libros ON;
INSERT INTO libros(codigo,titulo,autor) 
VALUES (18,'Orgullo y prejuicio','Jane Austen');


SET IDENTITY_INSERT libros OFF;
INSERT INTO libros VALUES ('Pepa pig','una fulana');

-- FOREIGN KEY -- LLAVES FORANEAS 
USE Principal;
DROP TABLE clientes;
CREATE TABLE clientes(
id_cliente INT,
nombre VARCHAR(20) NOT NULL,
apellido VARCHAR(30) NOT NULL,
edad INT NOT NULL,
CONSTRAINT PK_clientes PRIMARY KEY (id_cliente)
);

DROP TABLE ordenes;
CREATE TABLE ordenes(
id_orden INT NOT NULL,
articulo VARCHAR(50) NOT NULL,
id_cliente INT
CONSTRAINT FK_ordenes_clientes FOREIGN KEY REFERENCES clientes(id_cliente)
ON DELETE CASCADE
);

INSERT INTO clientes VALUES(1,'Juan','Perez', 30);
SELECT * FROM clientes;

INSERT INTO ordenes VALUES(1, 'Martillo',1);
INSERT INTO ordenes VALUES(2, 'Sierra',NULL);
SELECT * FROM ordenes;
DELETE FROM clientes WHERE id_cliente = 1;
DELETE FROM ordenes WHERE id_cliente is NULL;

-- BORRAR LA LLAVE FORANEA
ALTER TABLE ordenes
DROP CONSTRAINT FK_ordenes_clientes;

-------CREAR VISTAS O VIEWS
-- link https://www.mediafire.com/file/otzl3atp7h5lpbz/CLIENTES.txt/file
DROP TABLE clientes;
--crear la tabla clientes

CREATE TABLE clientes (
    id INT,
    nombre VARCHAR(30),
    apellido VARCHAR(30),
    direccion VARCHAR(50),
    edad INT,
    telefono VARCHAR(20),
    fecha_nacimiento DATE
);


--insertar estos registros en la tabla clientes
    insert into clientes values(1, 'Juan', 'Perez', 'Calle 123', 25, '555-1234', '2000-01-01');
    insert into clientes values(2, 'Maria', 'Lopez', 'Avenida 456', 30, '555-5678', '1995-05-10');
    insert into clientes values(3, 'Carlos', 'Gomez', 'Carrera 789', 40, '555-9012', '1983-12-15');
    insert into clientes values(4, 'Ana', 'Rodriguez', 'Plaza 789', 32, '555-4321', '1989-08-20');
    insert into clientes values(5, 'Pedro', 'Martinez', 'Avenida 987', 45, '555-6789', '1978-03-05');
    insert into clientes values(6, 'Laura', 'Sanchez', 'Calle 456', 27, '555-0987', '1996-11-12');
    insert into clientes values(7, 'Luis', 'Hernandez', 'Calle 654', 38, '555-3456', '1984-07-25');
    insert into clientes values(8, 'Carolina', 'Torres', 'Avenida 321', 29, '555-8765', '1992-09-03');
    insert into clientes values(9, 'Diego', 'Gonzalez', 'Carrera 246', 42, '555-6543', '1979-06-18');
    insert into clientes values(10, 'Sofia', 'Rojas', 'Plaza 135', 31, '555-2109', '1990-04-14');
    insert into clientes values(11, 'Andres', 'Fernandez', 'Calle 789', 37, '555-1092', '1985-02-28');
    insert into clientes values(12, 'Valentina', 'Morales', 'Calle 246', 26, '555-5432', '1997-10-23');
    insert into clientes values(13, 'Roberto', 'Gutierrez', 'Avenida 753', 43, '555-4321', '1978-12-09');
    insert into clientes values(14, 'Daniela', 'Navarro', 'Plaza 159', 33, '555-6789', '1988-06-14');
    insert into clientes values(15, 'Jorge', 'Paz', 'Carrera 357', 44, '555-0987', '1977-01-30');
    insert into clientes values(16, 'Catalina', 'Silva', 'Calle 852', 28, '555-3456', '1995-11-05');
    insert into clientes values(17, 'Gonzalo', 'Luna', 'Avenida 951', 39, '555-8765', '1982-08-12');
    insert into clientes values(18, 'Camila', 'Vargas', 'Carrera 753', 30, '555-6543', '1993-03-28');
    insert into clientes values(19, 'Felipe', 'Cortes', 'Calle 357', 35, '555-2109', '1986-09-13');
    insert into clientes values(20, 'Marcela', 'Ortega', 'Plaza 852', 37, '555-1092', '1985-02-28');

SELECT * FROM CLIENTES;

-- CREAR VISTA-------------------------------------
CREATE VIEW Clientes_Nacionales
as
SELECT * FROM clientes;
---------------------------------------------------
SELECT * FROM Clientes_Nacionales;
---------------------------------------------------
CREATE VIEW Mayores_30
as
SELECT nombre, apellido, telefono, edad
FROM clientes WHERE edad > 30;
---------------------------------------------------
SELECT * FROM Mayores_30;
---------------------------------------------------
ALTER VIEW Mayores_30
as
SELECT nombre, apellido, telefono, edad, fecha_nacimiento
FROM clientes WHERE edad > 30;

------ ELIMINAR UNA VISTA -------------
DROP VIEW Mayores_30;

--------------------------------------------------------------------------
--------------- CREAR INDICES --------------------------------------------
SELECT * FROM Empleados;

CREATE CLUSTERED INDEX I_idempleado
ON empleados (id);

CREATE NONCLUSTERED INDEX I_edad_empleado
ON empleados (edad);

---- RENOMBRAR UN INDEX ------
EXEC sp_rename 'Empleados.I_idempleado', 'I_id', 'INDEX';

---- BORRAR UN INDEX -------
DROP INDEX I_id ON Empleados;

-- CREAR UN INDICE PARA 2 CAMPOS
CREATE CLUSTERED INDEX I_id_sal
ON empleados(id,salario);

----------------------------------------------------------------------------
--FUNCION DISTINCT
DROP TABLE clientes;
CREATE TABLE clientes (
  id_cliente INT NOT NULL PRIMARY KEY,
  nombre VARCHAR(20) NOT NULL,
  apellido VARCHAR(20) NOT NULL,
  pais VARCHAR(50) NOT NULL,
  compras INT NULL
);
  -- LINK DE LOS DAROS https://www.mediafire.com/file/vgrb8ywp8gr6ddy/clientes2.txt/file
  insert into Clientes values(1, 'Juan', 'Pérez', 'Estados Unidos', 1);
  insert into Clientes values(2, 'María', 'Gómez', 'Argentina', 2);
  insert into Clientes values(3, 'Carlos', 'López', 'Brasil', NULL);
  insert into Clientes values(4, 'Laura', 'Martínez', 'Canadá', 4);
  insert into Clientes values(5, 'Pedro', 'Hernández', 'China', 5);
  insert into Clientes values(6, 'Ana', 'Ruiz', 'Colombia', NULL);
  insert into Clientes values(7, 'Luis', 'Torres', 'Egipto', 7);
  insert into Clientes values(8, 'Marta', 'Sánchez', 'España', 8);
  insert into Clientes values(9, 'Roberto', 'García', 'Francia', 9);
  insert into Clientes values(10, 'Sofía', 'López', 'Alemania', 10);
  insert into Clientes values(11, 'David', 'Hernández', 'Argentina', NULL);
  insert into Clientes values(12, 'Andrea', 'Gómez', 'Brasil', 12);
  insert into Clientes values(13, 'Fernando', 'Pérez', 'Canadá', 13);
  insert into Clientes values(14, 'Patricia', 'Martínez', 'China', 14);
  insert into Clientes values(15, 'Javier', 'López', 'Colombia', 15);
  insert into Clientes values(16, 'Carmen', 'Ruiz', 'Egipto', NULL);
  insert into Clientes values(17, 'Ricardo', 'Torres', 'España', 17);
  insert into Clientes values(18, 'Marina', 'Sánchez', 'Francia', 18);
  insert into Clientes values(19, 'Alejandro', 'García', 'Alemania', 19);
  insert into Clientes values(20, 'Claudia', 'López', 'Argentina', 20);
  insert into Clientes values(21, 'Fernanda', 'Gómez', 'Brasil', 21);
  insert into Clientes values(22, 'Rodrigo', 'Pérez', 'Canadá', 22);
  insert into Clientes values(23, 'Luisa', 'Martínez', 'China', 23);
  insert into Clientes values(24, 'Emilio', 'Hernández', 'Colombia', 24);
  insert into Clientes values(25, 'Valeria', 'Ruiz', 'Egipto', 25);
  insert into Clientes values(26, 'Rafael', 'Torres', 'España', 26);
  insert into Clientes values(27, 'Camila', 'Sánchez', 'Francia', 27);
  insert into Clientes values(28, 'Gabriel', 'García', 'Alemania', NULL);
  insert into Clientes values(29, 'Isabella', 'López', 'Argentina', NULL);
  insert into Clientes values(30, 'Santiago', 'Pérez', 'Brasil', 30);

SELECT * FROM clientes;
-- USO DEL DISTINCT
SELECT DISTINCT pais FROM clientes;
SELECT DISTINCT id_cliente FROM clientes WHERE pais = 'Argentina';
SELECT DISTINCT(pais) FROM clientes WHERE compras IS NULL;

--------------------------------------------------------------------------
-- ALIAS EN CAMPO DE LA TABLA
SELECT  id as Identificador, 
		nombre as "Primer nombre", 
		apellido as "Primer Apellido",
		salario  FROM empleados WHERE salario < 3000;

-- CONCATENACION DE CAMPOS CON ALIAS
SELECT nombre + ' ' + apellido as "Nombre Completo" FROM Empleados;

-- UNIR CON CAMPO EDAD TOCA CAST Y CONVERTIRLO A VARCHAR con ALIAS Datos
SELECT 
	nombre + ' ' + 
	apellido  + ' ' + 
	cast(edad as varchar(2)) as "Datos de empleados"  FROM Empleados;

-------------------------------------------------------------------------
--OPERADORES MATEMATICOS 
-- link https://www.mediafire.com/file/ba72febfnh6bptw/articulos.txt/file
SELECT (10+10);

drop table articulos;

CREATE TABLE articulos (
  codigo INT IDENTITY,
  nombre VARCHAR(30),
  descripcion VARCHAR(100),
  precio SMALLMONEY,
  cantidad INT DEFAULT 0,
  vendidos INT DEFAULT 0,
  PRIMARY KEY (codigo)
);

  insert into articulos values('Laptop Acer', 'Portátil con procesador i5, 8GB RAM, 256GB SSD', 899.99, 10, 2);
  insert into articulos values('Monitor Samsung', 'Monitor LED de 24 pulgadas con resolución Full HD', 179.99, 20, 5);
  insert into articulos values('Impresora HP', 'Impresora láser multifuncional con conexión Wi-Fi', 249.99, 15, 3);
  insert into articulos values('Teclado Logitech', 'Teclado inalámbrico con retroiluminación y teclas programables', 59.99, 30, 8);
  insert into articulos values('Mouse Microsoft', 'Mouse óptico ergonómico con 6 botones programables', 19.99, 40, 12);
  insert into articulos values('Disco Duro Externo', 'Almacenamiento portátil de 1TB con conexión USB 3.0', 79.99, 25, 6);
  insert into articulos values('Laptop HP', 'Portátil con procesador i7, 16GB RAM, 512GB SSD', 1299.99, 8, 1);
  insert into articulos values('Monitor LG', 'Monitor LED de 27 pulgadas con resolución 4K', 299.99, 12, 3);
  insert into articulos values('Impresora Epson', 'Impresora de inyección de tinta con escáner incorporado', 159.99, 18, 4);
  insert into articulos values('Teclado Razer', 'Teclado mecánico con iluminación personalizable', 99.99, 22, 7);
  insert into articulos values('Mouse Logitech', 'Mouse inalámbrico con sensor de alta precisión', 29.99, 35, 10);
  insert into articulos values('Disco Duro SSD', 'Unidad de estado sólido de 500GB con velocidad de transferencia rápida', 109.99, 30, 9);
  insert into articulos values('Laptop Dell', 'Portátil con procesador i7, 16GB RAM, 1TB HDD', 1199.99, 6, 1);
  insert into articulos values('Monitor BenQ', 'Monitor LED de 32 pulgadas con tecnología HDR', 399.99, 9, 2);
  insert into articulos values('Impresora Canon', 'Impresora láser en color de alta velocidad', 199.99, 14, 4);
  insert into articulos values('Teclado Corsair', 'Teclado mecánico para juegos con retroiluminación RGB', 79.99, 28, 9);
  insert into articulos values('Mouse Gaming', 'Mouse para juegos con botones programables y DPI ajustable', 49.99, 42, 15);
  insert into articulos values('Disco Duro Externo SSD', 'Almacenamiento portátil de 2TB con conexión USB-C', 159.99, 20, 8);
  insert into articulos values('Laptop Lenovo', 'Portátil con procesador Ryzen 7, 12GB RAM, 512GB SSD', 999.99, 10, 2);
  insert into articulos values('Monitor ASUS', 'Monitor LED de 29 pulgadas ultrapanorámico', 249.99, 16, 3);
  insert into articulos values('Impresora Brother', 'Impresora láser monocromática de alta capacidad', 179.99, 20, 6);

  SELECT * FROM articulos;

SELECT nombre, descripcion, precio + (precio * 0.1) as "Nuevo precio" FROM
  articulos;

SELECT nombre, descripcion, precio - (precio * 0.1) as "descuento" FROM
articulos;

SELECT nombre, descripcion, cantidad - vendidos as Existencias from articulos;
-------------------------------------------------------------------------------
------------------ CREACION DE ESQUEMAS--------------------------
USE Principal;
CREATE SCHEMA Ventas;
CREATE SCHEMA Cobros;

CREATE TABLE ventas.clientes(
idcliente int,
nombre varchar(20),
direccion varchar(30)
);

CREATE TABLE cobros.clientes(
idcliente int,
nombre varchar(20),
direccion varchar(30)
);

SELECT * FROM clientes;
SELECT * FROM ventas.clientes;
SELECT * FROM Cobros.clientes;
DROP TABLE Cobros.clientes;
CREATE TABLE cobros.clientes(
campo1 int,
campo2 int
);

------------------------------------------------------------------------------
--------------- CARGAR BD DE MANERA EXTERNA ----------------------------------
--- ADVENTUREWORKS BASE DE DATOS solo es restaurar la BD con la respecta BD 
-- LINK https://learn.microsoft.com/es-es/sql/samples/adventureworks-install-configure?view=sql-server-ver17&tabs=ssms
USE AdventureWorks2019;
SELECT * FROM HumanResources.Employee;
-----------------------------------------------------------------------------
-------------- ORDER BY -------------------
USE Principal;
SELECT * FROM Empleados ORDER BY edad;
------------- FUNCIONES DE AGRUPACION ------------------
-- LINK https://www.mediafire.com/file/ua5t58k9yz688b6/empleados3.txt/file
USE Principal;
DROP TABLE empleados;

create table empleados(
 id_empleado int not null primary key,
  nombre varchar(30),
  apellido varchar(30),
  direccion varchar(30),
  puesto varchar(50),
  sueldo decimal(6,2),
  cant_hijos tinyint
 );

  insert into empleados values(1, 'Juan', 'Pérez', 'Calle A, Ciudad', 'Gerente', 5000.00, 2);
  insert into empleados values(2, 'María', 'López', 'Calle B, Ciudad', 'Asistente', 3000.00, 0);
  insert into empleados values(3, 'Pedro', 'González', 'Calle C, Ciudad', 'Técnico', 2500.00, 1);
  insert into empleados values(4, 'Laura', 'García', 'Calle D, Ciudad', 'Analista', 3500.00, 0);
  insert into empleados values(5, 'Carlos', 'Martínez', 'Calle E, Ciudad', 'Desarrollador', 4000.00, 2);
  insert into empleados values(6, 'Ana', 'Sánchez', 'Calle F, Ciudad', 'Contadora', 4500.00, 1);
  insert into empleados values(7, 'Luis', 'Rodríguez', 'Calle G, Ciudad', 'Asistente', 3000.00, 0);
  insert into empleados values(8, 'Patricia', 'Torres', 'Calle H, Ciudad', 'Técnico', 2500.00, 1);
  insert into empleados values(9, 'Javier', 'Hernández', 'Calle I, Ciudad', 'Gerente', 5000.00, 3);
  insert into empleados values(10, 'Sofía', 'Flores', 'Calle J, Ciudad', 'Analista', 3500.00, 0);
  insert into empleados values(11, 'Alejandro', 'Luna', 'Calle K, Ciudad', 'Desarrollador', 4000.00, 1);
  insert into empleados values(12, 'Elena', 'Vargas', 'Calle L, Ciudad', 'Contadora', 4500.00, 2);
  insert into empleados values(13, 'Diego', 'Rojas', 'Calle M, Ciudad', 'Asistente', 3000.00, 0);
  insert into empleados values(14, 'Carmen', 'Navarro', 'Calle N, Ciudad', 'Técnico', 2500.00, 1);
  insert into empleados values(15, 'Gabriel', 'Soto', 'Calle O, Ciudad', 'Gerente', 5000.00, 2);
  insert into empleados values(16, 'Valeria', 'Gómez', 'Calle P, Ciudad', 'Analista', 3500.00, 0);
  insert into empleados values(17, 'Hugo', 'Silva', 'Calle Q, Ciudad', 'Desarrollador', 4000.00, 1);
  insert into empleados values(18, 'Mónica', 'Mendoza', 'Calle R, Ciudad', 'Contadora', 4500.00, 3);
  insert into empleados values(19, 'Fernando', 'Chávez', 'Calle S, Ciudad', 'Asistente', 3000.00, 0);
  insert into empleados values(20, 'Adriana', 'Ortega', 'Calle T, Ciudad', 'Técnico', 2500.00, 1);
  insert into empleados values(21, 'Ricardo', 'Castro', 'Calle U, Ciudad', 'Gerente', 5000.00, 2);
  insert into empleados values(22, 'Camila', 'Morales', 'Calle V, Ciudad', 'Asistente', 3000.00, 0);
  insert into empleados values(23, 'Andrés', 'Ríos', 'Calle W, Ciudad', 'Técnico', 2500.00, 1);
  insert into empleados values(24, 'Isabella', 'Vega', 'Calle X, Ciudad', 'Analista', 3500.00, 0);
  insert into empleados values(25, 'David', 'Herrera', 'Calle Y, Ciudad', 'Desarrollador', 4000.00, 2);
  insert into empleados values(26, 'Carolina', 'Santos', 'Calle Z, Ciudad', 'Contadora', 4500.00, 1);
  insert into empleados values(27, 'Raúl', 'Mendoza', 'Calle A1, Ciudad', 'Asistente', 3000.00, 0);
  insert into empleados values(28, 'Gabriela', 'Campos', 'Calle B1, Ciudad', 'Técnico', 2500.00, 1);
  insert into empleados values(29, 'Óscar', 'Delgado', 'Calle C1, Ciudad', 'Gerente', 5000.00, 3);
  insert into empleados values(30, 'Daniela', 'Castillo', 'Calle D1, Ciudad', 'Analista', 3500.00, 0);
  insert into empleados values(31, 'Eduardo', 'Fuentes', 'Calle E1, Ciudad', 'Desarrollador', 4000.00, 1);
  insert into empleados values(32, 'Gabriela', 'Lara', 'Calle F1, Ciudad', 'Contadora', 4500.00, 2);
  insert into empleados values(33, 'Lorenzo', 'Ortiz', 'Calle G1, Ciudad', 'Asistente', 3000.00, 0);
  insert into empleados values(34, 'Valentina', 'Guerra', 'Calle H1, Ciudad', 'Técnico', 2500.00, 1);
  insert into empleados values(35, 'Héctor', 'Vargas', 'Calle I1, Ciudad', 'Gerente', 5000.00, 2);
  insert into empleados values(36, 'Daniela', 'Paredes', 'Calle J1, Ciudad', 'Analista', 3500.00, 0);
  insert into empleados values(37, 'Santiago', 'Castañeda', 'Calle K1, Ciudad', 'Desarrollador', 4000.00, 1);
  insert into empleados values(38, 'Valeria', 'Cruz', 'Calle L1, Ciudad', 'Contadora', 4500.00, 3);
  insert into empleados values(39, 'Gustavo', 'Mejía', 'Calle M1, Ciudad', 'Asistente', 3000.00, 0);
  insert into empleados values(40, 'Alejandra', 'Rojas', 'Calle N1, Ciudad', 'Técnico', 2500.00, 1);

SELECT COUNT(*) AS Cantidad FROM empleados;
SELECT COUNT(sueldo) FROM Empleados WHERE puesto = 'Asistente';
-------------------------------------------------------------------------------
--------------------- OPERADORES AND, OR NOT ----------------------------------
-- https://www.mediafire.com/file/hb4scnvyiwh9a4w/clientes_3.txt/file

DROP TABLE clientes;
create table clientes(
idcliente int not null primary key,
nombre varchar(20) not null,
apellido varchar(20) not null,
direccion varchar(100) not null,
pais varchar(50) not null,
ciudad varchar(30) not null);


  insert into clientes values(1, 'Juan', 'Pérez', 'Calle Principal 123', 'México', 'Ciudad de México');
  insert into clientes values(2, 'María', 'Gómez', 'Avenida Central 456', 'España', 'Madrid');
  insert into clientes values(3, 'Carlos', 'López', 'Rua Principal 789', 'Brasil', 'Río de Janeiro');
  insert into clientes values(4, 'Ana', 'Rodríguez', '123 Main Street', 'Estados Unidos', 'Nueva York');
  insert into clientes values(5, 'Luis', 'Fernández', 'Rue Principale 456', 'Francia', 'París');
  insert into clientes values(6, 'Laura', 'García', 'Hauptstrasse 789', 'Alemania', 'Berlín');
  insert into clientes values(7, 'Pedro', 'Martínez', 'Via Roma 123', 'Italia', 'Roma');
  insert into clientes values(8, 'Sofía', 'Hernández', 'Rua Principal 456', 'Portugal', 'Lisboa');
  insert into clientes values(9, 'Diego', 'Torres', 'Calle Mayor 789', 'Argentina', 'Buenos Aires');
  insert into clientes values(10, 'Valentina', 'Luna', '123 First Street', 'Canadá', 'Toronto');
  insert into clientes values(11, 'Andrés', 'Silva', 'Rue Principale 456', 'Suiza', 'Zúrich');
  insert into clientes values(12, 'Camila', 'Chavez', 'Hauptstrasse 789', 'Austria', 'Viena');
  insert into clientes values(13, 'Miguel', 'Vargas', 'Via Roma 123', 'Italia', 'Roma');
  insert into clientes values(14, 'Paula', 'Castillo', 'Rua Principal 456', 'Portugal', 'Lisboa');
  insert into clientes values(15, 'Gustavo', 'Mendoza', 'Calle Mayor 789', 'Chile', 'Santiago');
  insert into clientes values(16, 'Fernanda', 'Paz', '123 Main Street', 'Australia', 'Sídney');
  insert into clientes values(17, 'Roberto', 'Ruíz', 'Rue Principale 456', 'Bélgica', 'Bruselas');
  insert into clientes values(18, 'Lucía', 'Sanchez', 'Hauptstrasse 789', 'Holanda', 'Ámsterdam');
  insert into clientes values(19, 'Javier', 'Gallardo', 'Via Roma 123', 'Italia', 'Roma');
  insert into clientes values(20, 'Isabella', 'Ortega', 'Rua Principal 456', 'Portugal', 'Lisboa');
  insert into clientes values(21, 'Manuel', 'Santos', 'Avenida Central 789', 'España', 'Barcelona');
  insert into clientes values(22, 'Julia', 'Herrera', 'Rua Principal 123', 'Brasil', 'São Paulo');
  insert into clientes values(23, 'Fernando', 'González', '123 Main Street', 'Estados Unidos', 'Los Ángeles');
  insert into clientes values(24, 'Carolina', 'Navarro', 'Rue Principale 456', 'Francia', 'Marsella');
  insert into clientes values(25, 'Gabriel', 'López', 'Hauptstrasse 789', 'Alemania', 'Hamburgo');
  insert into clientes values(26, 'Valeria', 'Rojas', 'Via Roma 123', 'Italia', 'Venecia');
  insert into clientes values(27, 'Ricardo', 'Montes', 'Rua Principal 456', 'Portugal', 'Oporto');
  insert into clientes values(28, 'Marcela', 'Chávez', 'Calle Mayor 789', 'Argentina', 'Córdoba');
  insert into clientes values(29, 'Jorge', 'Figueroa', '123 First Street', 'Canadá', 'Montreal');
  insert into clientes values(30, 'Renata', 'Vargas', 'Rue Principale 456', 'Suiza', 'Ginebra');
  insert into clientes values(31, 'Mateo', 'Castro', 'Hauptstrasse 789', 'Austria', 'Salzburgo');
  insert into clientes values(32, 'Daniela', 'Peña', 'Via Roma 123', 'Italia', 'Florencia');
  insert into clientes values(33, 'Sebastián', 'Lara', 'Rua Principal 456', 'Portugal', 'Lisboa');
  insert into clientes values(34, 'Valentina', 'Salazar', 'Calle Mayor 789', 'Chile', 'Valparaíso');
  insert into clientes values(35, 'Martín', 'Ortiz', '123 Main Street', 'Australia', 'Melbourne');
  insert into clientes values(36, 'Catalina', 'Soto', 'Rue Principale 456', 'Bélgica', 'Lieja');
  insert into clientes values(37, 'Alejandro', 'Ríos', 'Hauptstrasse 789', 'Holanda', 'Róterdam');
  insert into clientes values(38, 'Isabel', 'Silva', 'Via Roma 123', 'Italia', 'Roma');
  insert into clientes values(39, 'Leonardo', 'Guerrero', 'Rua Principal 456', 'Portugal', 'Lisboa');
  insert into clientes values(40, 'Renata', 'Molina', 'Calle Mayor 789', 'Argentina', 'Rosario');

SELECT * FROM clientes WHERE pais = 'Italia' AND ciudad = 'Roma';
SELECT * FROM clientes WHERE ciudad = 'Roma' OR ciudad = 'Venecia';
SELECT * FROM clientes WHERE NOT pais = 'Alemania';
-------------------------------------------------------------------------
-- CLAUSULA BETWEEN ------------------
SELECT * FROM empleados WHERE id_empleado 
BETWEEN 1 AND 7 OR cant_hijos BETWEEN 1 AND 3;

SELECT * FROM empleados
WHERE  sueldo BETWEEN 2000 AND 4000
AND puesto NOT IN ('Desarrollador','Técnico');

SELECT * FROM clientes
WHERE PAIS BETWEEN 'Alemania' AND 'México'
ORDER BY pais;

SELECT * FROM clientes WHERE nombre LIKE 'A%';
SELECT * FROM clientes WHERE nombre LIKE '%AR%';
SELECT * FROM clientes WHERE nombre LIKE '%A';
SELECT * FROM clientes WHERE nombre LIKE '_a%';
-------------------------------------------------------------------------------
-------------------  INNER JOIN -------------------
-- LINK https://www.mediafire.com/file/yi15ci4zvixv0v1/enlaces_.txt/file
/* borrar antigua tabla de clientes
   drop table clientes*/
   drop table clientes;
create table clientes (
idcliente int not null primary key,
nombre varchar(20) not null,
apellido varchar(30) not null,
direccion varchar(100) not null,
ciudad varchar(50) not null,
telefono numeric(10) null,
);

INSERT INTO clientes (idcliente, nombre, apellido, direccion, ciudad, telefono)
VALUES
(1, 'Juan', 'Pérez', 'Calle 123', 'Ciudad A', 1234567890),
(2, 'María', 'González', 'Avenida 456', 'Ciudad B', 2345678901),
(3, 'Pedro', 'López', 'Calle Principal', 'Ciudad C', 3456789012),
(4, 'Laura', 'Martínez', 'Avenida Central', 'Ciudad A', 4567890123),
(5, 'Carlos', 'Hernández', 'Calle 789', 'Ciudad B', 5678901234),
(6, 'Ana', 'Sánchez', 'Avenida Secundaria', 'Ciudad C', 6789012345),
(7, 'Luis', 'Rodríguez', 'Calle 321', 'Ciudad A', 7890123456),
(8, 'Sofía', 'Fernández', 'Avenida 654', 'Ciudad B', 8901234567),
(9, 'Andrés', 'Gómez', 'Calle Secundaria', 'Ciudad C', 9012345678),
(10, 'Marta', 'Torres', 'Avenida Principal', 'Ciudad A', 1234567890),
(11, 'Alejandro', 'Vargas', 'Calle Central', 'Ciudad B', 2345678901),
(12, 'Patricia', 'Ortega', 'Avenida 123', 'Ciudad C', 3456789012),
(13, 'Roberto', 'Jiménez', 'Calle 456', 'Ciudad A', 4567890123),
(14, 'Elena', 'Ruíz', 'Avenida 789', 'Ciudad B', 5678901234),
(15, 'Javier', 'Navarro', 'Calle Secundaria', 'Ciudad C', 6789012345),
(16, 'Carolina', 'Lara', 'Avenida 321', 'Ciudad A', 7890123456),
(17, 'Diego', 'Silva', 'Calle 654', 'Ciudad B', 8901234567),
(18, 'Lucía', 'Romero', 'Avenida Central', 'Ciudad C', 9012345678),
(19, 'Gabriel', 'Flores', 'Calle Principal', 'Ciudad A', 1234567890),
(20, 'Valentina', 'Mendoza', 'Avenida Secundaria', 'Ciudad B', 2345678901),
(21, 'Mario', 'López', 'Calle 789', 'Ciudad A', 3456789012),
(22, 'Camila', 'García', 'Avenida 456', 'Ciudad B', 4567890123),
(23, 'José', 'Hernández', 'Calle Principal', 'Ciudad C', 5678901234),
(24, 'Isabel', 'Rojas', 'Avenida Central', 'Ciudad A', 6789012345),
(25, 'Fernando', 'Gómez', 'Calle 123', 'Ciudad B', 7890123456),
(26, 'Ana', 'Lara', 'Avenida Secundaria', 'Ciudad C', 8901234567),
(27, 'Pedro', 'Fuentes', 'Calle 321', 'Ciudad A', 9012345678),
(28, 'Sara', 'Martínez', 'Avenida 654', 'Ciudad B', 1234567890),
(29, 'Gabriel', 'Sánchez', 'Calle Secundaria', 'Ciudad C', 2345678901),
(30, 'Valeria', 'Ortega', 'Avenida Principal', 'Ciudad A', 3456789012),
(31, 'Luisa', 'Vargas', 'Calle Central', 'Ciudad B', 4567890123),
(32, 'Daniel', 'Silva', 'Avenida 123', 'Ciudad C', 5678901234),
(33, 'Carolina', 'Torres', 'Calle 456', 'Ciudad A', 6789012345),
(34, 'Andrés', 'Guzmán', 'Avenida 789', 'Ciudad B', 7890123456),
(35, 'María', 'Romero', 'Calle Secundaria', 'Ciudad C', 8901234567),
(36, 'Alejandro', 'Mendoza', 'Avenida 321', 'Ciudad A', 9012345678),
(37, 'Valentina', 'Pérez', 'Calle 654', 'Ciudad B', 1234567890),
(38, 'Roberto', 'Fernández', 'Avenida Central', 'Ciudad C', 2345678901),
(39, 'Laura', 'González', 'Calle Principal', 'Ciudad A', 3456789012),
(40, 'Javier', 'Soto', 'Avenida Secundaria', 'Ciudad B', 4567890123);

/* borrar antigua tabla de ordenes
   drop table ordenes*/
drop table ordenes;

create table ordenes(
id_orden int not null primary key,
idcliente int foreign key references clientes(idcliente),
fecha_orden date default getdate(),
id_vendedor int not null
);

insert into ordenes values(1, 1, '2020-01-12' ,1);
insert into ordenes values(2, 2, '2021-03-20', 2);
insert into ordenes values(3, 3, '2021-06-10', 3);
insert into ordenes values(4, 4, '2021-09-05', 4);
insert into ordenes values(5, 5, GETDATE(),5);
insert into ordenes values(6, 1, '2022-02-28', 1);
insert into ordenes values(7, 2, '2022-05-14', 2);
insert into ordenes values(8, 3, '2022-07-29', 3);
insert into ordenes values(9, 4, GETDATE(), 4);
insert into ordenes values(10, 5, '2022-12-23', 5);
insert into ordenes values(11, 1, '2023-02-14', 1);
insert into ordenes values(12, 2, '2023-04-30', 2);
insert into ordenes values(13, 3, GETDATE(), 3);
insert into ordenes values(14, 4, '2023-09-28', 4);
insert into ordenes values(15, 5, '2023-11-12', 5);
insert into ordenes values(16, 1, '2023-02-05', 1);
insert into ordenes values(17, 2, '2023-04-12', 2);
insert into ordenes values(18, 3, '2023-07-20', 3);
insert into ordenes values(19, 4, GETDATE(), 4);
insert into ordenes values(20, 5, '2023-12-30', 5);
insert into ordenes values(21, 1, '2021-01-15', 1);
insert into ordenes values(22, 2, '2021-03-20', 2);
insert into ordenes values(23, 3, '2021-06-10', 3);
insert into ordenes values(24, 4, '2021-09-05', 4);
insert into ordenes values(25, 5, GETDATE(), 5);
insert into ordenes values(26, 1, '2022-02-28', 1);
insert into ordenes values(27, 2, '2022-05-14', 2);
insert into ordenes values(28, 3, '2022-07-29', 3);
insert into ordenes values(29, 4, GETDATE(), 4);
insert into ordenes values(30, 5, '2022-12-23', 5);
insert into ordenes values(31, 1, '2023-02-14', 1);
insert into ordenes values(32, 2, '2023-04-30', 2);
insert into ordenes values(33, 3, GETDATE(), 3);
insert into ordenes values(34, 4, '2023-09-28', 4);
insert into ordenes values(35, 5, '2023-11-12', 5);
insert into ordenes values(36, 1, '2023-02-05', 1);
insert into ordenes values(37, 2, '2023-04-12', 2);
insert into ordenes values(38, 3, '2023-07-20', 3);
insert into ordenes values(39, 4, GETDATE(), 4);
insert into ordenes values(40, 5, '2023-12-30', 5);

SELECT * FROM ordenes;
SELECT * FROM clientes;

SELECT ordenes.id_orden, clientes.nombre, 
clientes.apellido, ordenes.fecha_orden, ordenes.id_vendedor 
FROM ordenes
INNER JOIN clientes ON ordenes.idcliente = clientes.idcliente
WHERE nombre = 'Juan' ORDER BY fecha_orden;

-- los clientes que tienen  ordenes y cuales no 
SELECT clientes.nombre, clientes.apellido, ordenes.id_orden, ordenes.fecha_orden
FROM clientes
LEFT JOIN ordenes ON clientes.idcliente = ordenes.idcliente
ORDER BY id_orden;

-- CONSULTANDO LA PREFERENCIA DE LAS ORDENES QUE EXISTEN CON RESPECTO A LA TABLA CLIENTES
SELECT ordenes.id_orden, clientes.nombre, clientes.apellido
FROM clientes
RIGHT JOIN ordenes ON clientes.idcliente = ordenes.idcliente
ORDER BY ordenes.id_orden;

-- TRAEN LOS REGISTROS DE LA AMBAS TABLAS
SELECT ordenes.id_orden, clientes.nombre, clientes.apellido
FROM clientes
FULL JOIN ordenes ON clientes.idcliente = ordenes.idcliente
ORDER BY ordenes.id_orden;

---------------------------------------------------------------------------
-- OPERADOR UNION ----
-- DEBE DE TENER EL MISMO NUMERO DE COLUNAS PARA AMBAS TABLAS A UNIR
-- link https://www.mediafire.com/file/w06aoqo8je6oxkx/CLIENTES_UNION.txt/file
DROP TABLE  ordenes, clientes;
EXEC SP_help clientes;
CREATE TABLE clientes (
  idcliente INT PRIMARY KEY,
  nom_cliente VARCHAR(100),
  contacto VARCHAR(100),
  direccion VARCHAR(100),
  ciudad VARCHAR(100),
  codigo_postal VARCHAR(10),
  pais VARCHAR(50)
);


insert into clientes values(1, 'Juan Perez', 'Juan Perez', 'Calle Falsa 123', 'Ciudad Ficticia', '12345', 'Argentina');
insert into clientes values(2, 'Maria Lopez', 'Maria Lopez', 'Avenida Imaginaria 456', 'Otra Ciudad', '54321', 'México');
insert into clientes values(3, 'Carlos Ramirez', 'Carlos Ramirez', 'Carrera Inexistente 789', 'Ciudad Fantasma', '67890', 'Colombia');
insert into clientes values(4, 'Luisa Fernández', 'Luisa Fernández', 'Calle Sin Nombre 42', 'Ciudad Irreal', '24680', 'Perú');
insert into clientes values(5, 'Roberto Castro', 'Roberto Castro', 'Paseo de los Sueños 789', 'Ciudad de Ensueño', '98765', 'Chile');
  insert into clientes values(6, 'Ana Gómez', 'Ana Gómez', 'Avenida de los Sueños 111', 'Ciudad de Ensueño', '12345', 'México');
  insert into clientes values(7, 'Pedro Rodríguez', 'Pedro Rodríguez', 'Calle del Sol 222', 'Ciudad del Sol', '54321', 'Argentina');
  insert into clientes values(8, 'Laura Silva', 'Laura Silva', 'Carrera Imaginaria 333', 'Ciudad Ficticia', '67890', 'Colombia');
  insert into clientes values(9, 'Javier Martínez', 'Javier Martínez', 'Paseo Sin Fin 444', 'Ciudad Irreal', '24680', 'Perú');
  insert into clientes values(10, 'María Torres', 'María Torres', 'Avenida del Lago 555', 'Ciudad de Ensueño', '98765', 'Chile');
  insert into clientes values(11, 'Roberto González', 'Roberto González', 'Calle del Bosque 666', 'Ciudad del Sol', '13579', 'Argentina');
  insert into clientes values(12, 'Carolina Herrera', 'Carolina Herrera', 'Carrera de los Sueños 777', 'Ciudad Ficticia', '86420', 'Colombia');
  insert into clientes values(13, 'Daniel Mendoza', 'Daniel Mendoza', 'Paseo del Mar 888', 'Ciudad Irreal', '24680', 'Perú');
  insert into clientes values(14, 'Sofía Ramírez', 'Sofía Ramírez', 'Avenida del Viento 999', 'Ciudad de Ensueño', '98765', 'Chile');
  insert into clientes values(15, 'Fernando Morales', 'Fernando Morales', 'Calle del Monte 1010', 'Ciudad del Sol', '24680', 'Argentina');
  insert into clientes values(16, 'Valeria Peña', 'Valeria Peña', 'Carrera del Río 1111', 'Ciudad Ficticia', '86420', 'Colombia');
  insert into clientes values(17, 'Hugo Rojas', 'Hugo Rojas', 'Paseo de la Montaña 1212', 'Ciudad Irreal', '13579', 'Perú');
  insert into clientes values(18, 'Gabriela Salinas', 'Gabriela Salinas', 'Avenida del Mar 1313', 'Ciudad de Ensueño', '98765', 'Chile');
  insert into clientes values(19, 'Andrés Castro', 'Andrés Castro', 'Calle del Cielo 1414', 'Ciudad del Sol', '86420', 'Argentina');
  insert into clientes values(20, 'Luisana Sánchez', 'Luisana Sánchez', 'Carrera del Horizonte 1515', 'Ciudad Ficticia', '13579', 'Colombia');
  insert into clientes values(21, 'Martín Vega', 'Martín Vega', 'Paseo del Bosque 1616', 'Ciudad Irreal', '86420', 'Perú');
  insert into clientes values(22, 'Carla Medina', 'Carla Medina', 'Avenida de los Ángeles 1717', 'Ciudad de Ensueño', '98765', 'Chile');
  insert into clientes values(24, 'Cecilia Ramos', 'Cecilia Ramos', 'Carrera de la Luna 1919', 'Ciudad Ficticia', '13579', 'Argentina');
  insert into clientes values(25, 'Alejandro Vargas', 'Alejandro Vargas', 'Paseo del Sol 2020', 'Ciudad Irreal', '86420', 'Colombia');
  insert into clientes values(26, 'Daniela Fernández', 'Daniela Fernández', 'Avenida del Cielo 2121', 'Ciudad de Ensueño', '98765', 'Chile');
  insert into clientes values(27, 'Manuel Torres', 'Manuel Torres', 'Calle del Mar 2222', 'Ciudad del Sol', '86420', 'Argentina');
  insert into clientes values(28, 'Gabriela Mendoza', 'Gabriela Mendoza', 'Carrera de la Montaña 2323', 'Ciudad Ficticia', '13579', 'Colombia');
  insert into clientes values(29, 'Sebastián Rojas', 'Sebastián Rojas', 'Paseo del Río 2424', 'Ciudad Irreal', '98765', 'Perú');
  insert into clientes values(30, 'Valentina Salazar', 'Valentina Salazar', 'Avenida del Bosque 2525', 'Ciudad de Ensueño', '86420', 'Chile');
  insert into clientes values(31, 'Francisco Morales', 'Francisco Morales', 'Calle de la Luna 2626', 'Ciudad del Sol', '13579', 'Argentina');
  insert into clientes values(32, 'Marcela Vega', 'Marcela Vega', 'Carrera del Sol 2727', 'Ciudad Ficticia', '98765', 'Colombia');
  insert into clientes values(33, 'Andrés Castro', 'Andrés Castro', 'Paseo de los Sueños 2828', 'Ciudad Irreal', '86420', 'Perú');
  insert into clientes values(34, 'Daniela Rojas', 'Daniela Rojas', 'Avenida de la Fantasía 2929', 'Ciudad de Ensueño', '13579', 'Chile');
  insert into clientes values(35, 'Roberto Salinas', 'Roberto Salinas', 'Calle de los Sueños 3030', 'Ciudad del Sol', '98765', 'Argentina');
  insert into clientes values(36, 'Laura Torres', 'Laura Torres', 'Carrera de la Imaginación 3131', 'Ciudad Ficticia', '86420', 'Colombia');
  insert into clientes values(37, 'Javier Mendoza', 'Javier Mendoza', 'Paseo de los Sueños 3232', 'Ciudad Irreal', '13579', 'Perú');
  insert into clientes values(38, 'Carolina Salazar', 'Carolina Salazar', 'Avenida de los Recuerdos 3333', 'Ciudad de Ensueño', '98765', 'Chile');
  insert into clientes values(39, 'Gabriel Medina', 'Gabriel Medina', 'Calle de la Esperanza 3434', 'Ciudad del Sol', '86420', 'Argentina');
  insert into clientes values(40, 'Isabella Vargas', 'Isabella Vargas', 'Carrera de los Sueños 3535', 'Ciudad Ficticia', '13579', 'Colombia');
  
DROP TABLE suplidores;
  CREATE TABLE suplidores (
  idsuplidor INT PRIMARY KEY,
  empresa VARCHAR(100),
  contacto VARCHAR(100),
  direccion VARCHAR(100),
  ciudad VARCHAR(100),
  codigo_postal VARCHAR(10),
  pais VARCHAR(50)
);

  insert into suplidores values(6, 'Acme Corporation', 'John Smith', '123 Main Street', 'New York', '10001', 'Argentina');
  insert into suplidores values(7, 'Globex Corporation', 'Jane Doe', '456 Elm Street', 'Los Angeles', '90001', 'Perú');
  insert into suplidores values(8, 'Wayne Enterprises', 'Bruce Wayne', '789 Park Avenue', 'Gotham City', '12345', 'Colombia');
  insert into suplidores values(9, 'Stark Industries', 'Tony Stark', '1 Stark Tower', 'New York', '10001', 'Chile');
  insert into suplidores values(10, 'LexCorp', 'Lex Luthor', '555 LexCorp Plaza', 'Metropolis', '54321', 'Argentina');
  insert into suplidores values(11, 'Umbrella Corporation', 'Albert Wesker', '777 Raccoon Street', 'Raccoon City', '67890', 'Venezuela');
  insert into suplidores values(12, 'Weyland-Yutani Corporation', 'Ellen Ripley', '888 Nostromo Way', 'Hadleys Hope', '24680', 'Rep. Dominicana');
  insert into suplidores values(13, 'InGen', 'John Hammond', 'Jurassic Park', 'Isla Nublar', '98765', 'Costa Rica');
  insert into suplidores values(14, 'Tyrell Corporation', 'Eldon Tyrell', '123 Tyrell Building', 'Los Angeles', '90001', 'United States');

SELECT * FROM clientes;
SELECT *FROM suplidores;

--- UNIR 2 TABLAS NO IMPORTAN LOS CAMPOS EN DESORDEN
SELECT contacto, ciudad, pais FROM clientes
UNION
SELECT contacto, ciudad, pais FROM suplidores;

--- AQUI SE DISTINGUE LOS DATOS AL UNIR DE CADA TABLA
SELECT 'Clientes' as Tipo, contacto, pais, ciudad FROM clientes
UNION
SELECT 'Suplidor' as Tipo, contacto, pais, ciudad FROM suplidores
ORDER BY pais;

-- USO DEL GROUP BY
SELECT COUNT(idcliente) AS Cantidad, pais 
FROM clientes GROUP BY pais ORDER BY COUNT(idcliente) DESC;

SELECT COUNT(idcliente) AS Cantidad, pais 
FROM clientes GROUP BY pais ORDER BY Cantidad DESC;
-----------------------------------------------------------------------------
--------------- HAVING -------------------
drop table clientes;

CREATE TABLE clientes (
  idcliente INT,
  nombre VARCHAR(50),
  direccion VARCHAR(100),
  ciudad VARCHAR(50),
  codigo_postal VARCHAR(10),
  pais VARCHAR(50)
);
INSERT INTO clientes (idcliente, nombre, direccion, ciudad, codigo_postal, pais)
VALUES
  (1, 'Juan Pérez', 'Calle 123', 'Ciudad de México', '12345', 'México'),
  (2, 'María García', 'Avenida Principal 456', 'Monterrey', '67890', 'México'),
  (3, 'Carlos López', 'Calle Principal 789', 'Guadalajara', '54321', 'México'),
  (4, 'Ana Rodríguez', 'Carrera 10', 'Bogotá', '11111', 'Colombia'),
  (5, 'Luisa Martínez', 'Calle 20', 'Medellín', '22222', 'Colombia'),
  (6, 'Pedro Gómez', 'Avenida Central', 'Cali', '33333', 'Colombia'),
  (7, 'Pablo Fernández', 'Calle Principal 1', 'Madrid', '28001', 'España'),
  (8, 'Sofía Torres', 'Avenida Gran Vía', 'Barcelona', '08001', 'España'),
  (9, 'Javier Ramírez', 'Calle Diagonal', 'Valencia', '46001', 'España'),
  (10, 'Fernanda Silva', 'Avenida 9 de Julio', 'Buenos Aires', '1000', 'Argentina'),
  (11, 'Diego López', 'Calle Florida', 'Córdoba', '2000', 'Argentina'),
  (12, 'Gabriela González', 'Avenida Libertador', 'Rosario', '3000', 'Argentina'),
  (13, 'Mario Huamán', 'Jirón de la Unión', 'Lima', '01', 'Perú'),
  (14, 'Rosa Cruz', 'Avenida Arequipa', 'Arequipa', '02', 'Perú'),
  (15, 'Andrés Torres', 'Calle Las Nazarenas', 'Cusco', '03', 'Perú'),
  (16, 'Camila Soto', 'Avenida Providencia', 'Santiago', '8320000', 'Chile'),
  (17, 'Lucas Morales', 'Calle Alonso de Córdova', 'Viña del Mar', '8320000', 'Chile'),
  (18, 'Valentina Castro', 'Avenida Apoquindo', 'Valparaíso', '8320000', 'Chile'),
  (19, 'Mariano Mendoza', 'Calle Tacna', 'Arica', '1000000', 'Chile'),
  (20, 'Laura Torres', 'Avenida Pedro Montt', 'Antofagasta', '1000000', 'Chile'),
  (21, 'Isabella Morales', 'Calle Principal 2', 'Ciudad de México', '54321', 'México'),
  (22, 'Emilio Vargas', 'Avenida Reforma', 'Ciudad de México', '12345', 'México'),
  (23, 'Valeria González', 'Calle Morelos', 'Monterrey', '67890', 'México'),
  (24, 'Daniel Silva', 'Avenida Juárez', 'Monterrey', '54321', 'México'),
  (25, 'Sara Ramírez', 'Calle Independencia', 'Guadalajara', '11111', 'México'),
  (26, 'Javier García', 'Avenida Hidalgo', 'Guadalajara', '22222', 'México'),
  (27, 'Camila Torres', 'Calle 20 de Noviembre', 'Bogotá', '33333', 'Colombia'),
  (28, 'Diego Castro', 'Avenida de los Andes', 'Bogotá', '67890', 'Colombia'),
  (29, 'Valentina Vargas', 'Calle Santander', 'Medellín', '11111', 'Colombia'),
  (30, 'Andrés Pérez', 'Avenida Oriental', 'Medellín', '54321', 'Colombia'),
  (31, 'Luciana López', 'Calle Mayor', 'Cali', '22222', 'Colombia'),
  (32, 'Sebastián Ramírez', 'Avenida 9 de Octubre', 'Cali', '33333', 'Colombia'),
  (33, 'Paula Fernández', 'Calle Gran Vía', 'Madrid', '11111', 'España'),
  (34, 'Joaquín Torres', 'Avenida Paseo del Prado', 'Madrid', '22222', 'España'),
  (35, 'Lucía Herrera', 'Calle Serrano', 'Barcelona', '33333', 'España'),
  (36, 'Tomás Martínez', 'Avenida Diagonal', 'Barcelona', '67890', 'España'),
  (37, 'Catalina Castro', 'Calle San Martín', 'Valencia', '54321', 'España'),
  (38, 'Mateo Morales', 'Avenida Blasco Ibáñez', 'Valencia', '11111', 'España'),
  (39, 'Isidora Ramírez', 'Calle Florida', 'Buenos Aires', '22222', 'Argentina'),
  (40, 'Benjamín Silva', 'Avenida Corrientes', 'Buenos Aires', '33333', 'Argentina'),
  (41, 'Valentín Gómez', 'Calle Hidalgo', 'Córdoba', '67890', 'Argentina'),
  (42, 'Renata Torres', 'Avenida Libertador', 'Córdoba', '54321', 'Argentina'),
  (43, 'Emilio Soto', 'Calle Santa Fe', 'Rosario', '11111', 'Argentina'),
  (44, 'Martina Morales', 'Avenida 27 de Abril', 'Rosario', '22222', 'Argentina'),
  (45, 'Felipe González', 'Calle Huallaga', 'Lima', '33333', 'Perú'),
  (46, 'Renata Castro', 'Avenida Abancay', 'Lima', '67890', 'Perú'),
  (47, 'Sebastián Herrera', 'Calle Mariscal Miller', 'Arequipa', '54321', 'Perú'),
  (48, 'Antonella Ramírez', 'Avenida Dolores', 'Arequipa', '11111', 'Perú'),
  (49, 'Maximiliano Silva', 'Calle Merced', 'Cusco', '22222', 'Perú'),
  (50, 'Valentina Torres', 'Avenida El Sol', 'Cusco', '33333', 'Perú'),
  (51, 'Agustín Morales', 'Calle Merced', 'Santiago', '67890', 'Chile'),
  (52, 'Renata Castro', 'Avenida Providencia', 'Santiago', '54321', 'Chile'),
  (53, 'Matías Herrera', 'Calle Alonso de Córdova', 'Viña del Mar', '11111', 'Chile'),
  (54, 'Emilia Ramírez', 'Avenida San Martín', 'Viña del Mar', '22222', 'Chile'),
  (55, 'Luciano González', 'Calle San Martín', 'Valparaíso', '33333', 'Chile'),
  (56, 'Delfina Silva', 'Avenida Errázuriz', 'Valparaíso', '67890', 'Chile'),
  (57, 'Máximo López', 'Calle 21 de Mayo', 'Arica', '54321', 'Chile'),
  (58, 'Isidora Morales', 'Avenida Pedro Montt', 'Arica', '11111', 'Chile'),
  (59, 'Felipe Castro', 'Calle Rancagua', 'Antofagasta', '22222', 'Chile'),
  (60, 'Constanza Torres', 'Avenida Balmaceda', 'Antofagasta', '33333', 'Chile');

------------------------------------------------------------------------------
-- HAVING ---
-- LINK https://www.mediafire.com/file/ly5dtso99jwppnv/CLIENTES_HAVING.txt/file
USE Principal;
drop table clientes;

CREATE TABLE clientes (
  idcliente INT,
  nombre VARCHAR(50),
  direccion VARCHAR(100),
  ciudad VARCHAR(50),
  codigo_postal VARCHAR(10),
  pais VARCHAR(50)
);
INSERT INTO clientes (idcliente, nombre, direccion, ciudad, codigo_postal, pais)
VALUES
  (1, 'Juan Pérez', 'Calle 123', 'Ciudad de México', '12345', 'México'),
  (2, 'María García', 'Avenida Principal 456', 'Monterrey', '67890', 'México'),
  (3, 'Carlos López', 'Calle Principal 789', 'Guadalajara', '54321', 'México'),
  (4, 'Ana Rodríguez', 'Carrera 10', 'Bogotá', '11111', 'Colombia'),
  (5, 'Luisa Martínez', 'Calle 20', 'Medellín', '22222', 'Colombia'),
  (6, 'Pedro Gómez', 'Avenida Central', 'Cali', '33333', 'Colombia'),
  (7, 'Pablo Fernández', 'Calle Principal 1', 'Madrid', '28001', 'España'),
  (8, 'Sofía Torres', 'Avenida Gran Vía', 'Barcelona', '08001', 'España'),
  (9, 'Javier Ramírez', 'Calle Diagonal', 'Valencia', '46001', 'España'),
  (10, 'Fernanda Silva', 'Avenida 9 de Julio', 'Buenos Aires', '1000', 'Argentina'),
  (11, 'Diego López', 'Calle Florida', 'Córdoba', '2000', 'Argentina'),
  (12, 'Gabriela González', 'Avenida Libertador', 'Rosario', '3000', 'Argentina'),
  (13, 'Mario Huamán', 'Jirón de la Unión', 'Lima', '01', 'Perú'),
  (14, 'Rosa Cruz', 'Avenida Arequipa', 'Arequipa', '02', 'Perú'),
  (15, 'Andrés Torres', 'Calle Las Nazarenas', 'Cusco', '03', 'Perú'),
  (16, 'Camila Soto', 'Avenida Providencia', 'Santiago', '8320000', 'Chile'),
  (17, 'Lucas Morales', 'Calle Alonso de Córdova', 'Viña del Mar', '8320000', 'Chile'),
  (18, 'Valentina Castro', 'Avenida Apoquindo', 'Valparaíso', '8320000', 'Chile'),
  (19, 'Mariano Mendoza', 'Calle Tacna', 'Arica', '1000000', 'Chile'),
  (20, 'Laura Torres', 'Avenida Pedro Montt', 'Antofagasta', '1000000', 'Chile'),
  (21, 'Isabella Morales', 'Calle Principal 2', 'Ciudad de México', '54321', 'México'),
  (22, 'Emilio Vargas', 'Avenida Reforma', 'Ciudad de México', '12345', 'México'),
  (23, 'Valeria González', 'Calle Morelos', 'Monterrey', '67890', 'México'),
  (24, 'Daniel Silva', 'Avenida Juárez', 'Monterrey', '54321', 'México'),
  (25, 'Sara Ramírez', 'Calle Independencia', 'Guadalajara', '11111', 'México'),
  (26, 'Javier García', 'Avenida Hidalgo', 'Guadalajara', '22222', 'México'),
  (27, 'Camila Torres', 'Calle 20 de Noviembre', 'Bogotá', '33333', 'Colombia'),
  (28, 'Diego Castro', 'Avenida de los Andes', 'Bogotá', '67890', 'Colombia'),
  (29, 'Valentina Vargas', 'Calle Santander', 'Medellín', '11111', 'Colombia'),
  (30, 'Andrés Pérez', 'Avenida Oriental', 'Medellín', '54321', 'Colombia'),
  (31, 'Luciana López', 'Calle Mayor', 'Cali', '22222', 'Colombia'),
  (32, 'Sebastián Ramírez', 'Avenida 9 de Octubre', 'Cali', '33333', 'Colombia'),
  (33, 'Paula Fernández', 'Calle Gran Vía', 'Madrid', '11111', 'España'),
  (34, 'Joaquín Torres', 'Avenida Paseo del Prado', 'Madrid', '22222', 'España'),
  (35, 'Lucía Herrera', 'Calle Serrano', 'Barcelona', '33333', 'España'),
  (36, 'Tomás Martínez', 'Avenida Diagonal', 'Barcelona', '67890', 'España'),
  (37, 'Catalina Castro', 'Calle San Martín', 'Valencia', '54321', 'España'),
  (38, 'Mateo Morales', 'Avenida Blasco Ibáñez', 'Valencia', '11111', 'España'),
  (39, 'Isidora Ramírez', 'Calle Florida', 'Buenos Aires', '22222', 'Argentina'),
  (40, 'Benjamín Silva', 'Avenida Corrientes', 'Buenos Aires', '33333', 'Argentina'),
  (41, 'Valentín Gómez', 'Calle Hidalgo', 'Córdoba', '67890', 'Argentina'),
  (42, 'Renata Torres', 'Avenida Libertador', 'Córdoba', '54321', 'Argentina'),
  (43, 'Emilio Soto', 'Calle Santa Fe', 'Rosario', '11111', 'Argentina'),
  (44, 'Martina Morales', 'Avenida 27 de Abril', 'Rosario', '22222', 'Argentina'),
  (45, 'Felipe González', 'Calle Huallaga', 'Lima', '33333', 'Perú'),
  (46, 'Renata Castro', 'Avenida Abancay', 'Lima', '67890', 'Perú'),
  (47, 'Sebastián Herrera', 'Calle Mariscal Miller', 'Arequipa', '54321', 'Perú'),
  (48, 'Antonella Ramírez', 'Avenida Dolores', 'Arequipa', '11111', 'Perú'),
  (49, 'Maximiliano Silva', 'Calle Merced', 'Cusco', '22222', 'Perú'),
  (50, 'Valentina Torres', 'Avenida El Sol', 'Cusco', '33333', 'Perú'),
  (51, 'Agustín Morales', 'Calle Merced', 'Santiago', '67890', 'Chile'),
  (52, 'Renata Castro', 'Avenida Providencia', 'Santiago', '54321', 'Chile'),
  (53, 'Matías Herrera', 'Calle Alonso de Córdova', 'Viña del Mar', '11111', 'Chile'),
  (54, 'Emilia Ramírez', 'Avenida San Martín', 'Viña del Mar', '22222', 'Chile'),
  (55, 'Luciano González', 'Calle San Martín', 'Valparaíso', '33333', 'Chile'),
  (56, 'Delfina Silva', 'Avenida Errázuriz', 'Valparaíso', '67890', 'Chile'),
  (57, 'Máximo López', 'Calle 21 de Mayo', 'Arica', '54321', 'Chile'),
  (58, 'Isidora Morales', 'Avenida Pedro Montt', 'Arica', '11111', 'Chile'),
  (59, 'Felipe Castro', 'Calle Rancagua', 'Antofagasta', '22222', 'Chile'),
  (60, 'Constanza Torres', 'Avenida Balmaceda', 'Antofagasta', '33333', 'Chile');

-----------------------------------------------------------------------------
SELECT * FROM clientes;

-- AGRUPANDO POR DATOS Y FILTRANDO CON HAVING
SELECT COUNT(idcliente), pais
FROM clientes GROUP BY pais
HAVING COUNT(idcliente) > 5
ORDER BY COUNT(idcliente) DESC;

---------------------------------------------------------------------
-- SUBCONSULTAS SQL 
-- LINK https://www.mediafire.com/file/ww56bqt0nnmt82e/SUBCONSULTAS.txt/file

create table facturas(
  numero int not null,
  fecha datetime,
  cliente varchar(30),
  primary key(numero)
);

create table detalles(
  numerofactura int not null,
  numeroitem int not null, 
  articulo varchar(30),
  precio decimal(5,2),
  cantidad int,
  primary key(numerofactura,numeroitem),
   constraint FK_detalles_numerofactura
   foreign key (numerofactura)
   references facturas(numero)
   on update cascade
   on delete cascade
);

go

set dateformat ymd;

INSERT INTO facturas (numero, fecha, cliente) VALUES
  (1, '2023-06-28', 'Juan Pérez'),
  (2, '2023-06-28', 'María González'),
  (3, '2023-06-28', 'Carlos López'),
  (4, '2023-06-28', 'Ana Rodríguez'),
  (5, '2023-06-28', 'Luisa Martínez'),
  (6, '2023-06-28', 'Pedro Hernández'),
  (7, '2023-06-28', 'Laura Gómez'),
  (8, '2023-06-28', 'Diego Torres'),
  (9, '2023-06-28', 'Valentina Ramírez'),
  (10, '2023-06-28', 'Andrés Silva'),
  (11, '2023-06-28', 'Camila Vargas'),
  (12, '2023-06-28', 'Mateo Castro'),
  (13, '2023-06-28', 'Isabella Rios'),
  (14, '2023-06-28', 'Santiago Morales'),
  (15, '2023-06-28', 'Valeria Rojas'),
  (16, '2023-06-28', 'Daniel Acosta'),
  (17, '2023-06-28', 'Mariana Duarte'),
  (18, '2023-06-28', 'Alejandro Cardona'),
  (19, '2023-06-28', 'Fernanda Mendoza'),
  (20, '2023-06-28', 'Gabriel Medina');

INSERT INTO detalles (numerofactura, numeroitem, articulo, precio, cantidad) VALUES
  (1, 1, 'Lápiz', 1.99, 5),
  (1, 2, 'Cuaderno', 3.99, 3),
  (1, 3, 'Bolígrafo', 0.99, 10),
  (2, 1, 'Goma de borrar', 0.5, 8),
  (2, 2, 'Marcadores', 2.49, 4),
  (2, 3, 'Pegamento', 1.99, 2),
  (3, 1, 'Regla', 1.25, 5),
  (3, 2, 'Tijeras', 2.99, 2),
  (3, 3, 'Notas adhesivas', 0.75, 6),
  (4, 1, 'Lápices de colores', 4.99, 1),
  (4, 2, 'Borrador', 0.99, 3),
  (4, 3, 'Cinta adhesiva', 1.49, 2),
  (5, 1, 'Resaltador', 1.75, 4),
  (5, 2, 'Papel de carta', 2.99, 2),
  (5, 3, 'Clips', 0.25, 10),
  (6, 1, 'Corrector líquido', 1.99, 3),
  (6, 2, 'Carpeta', 2.49, 2),
  (6, 3, 'Sacapuntas', 0.99, 5),
  (7, 1, 'Calculadora', 9.99, 1),
  (7, 2, 'Agenda', 4.99, 1),
  (8, 1, 'Lápiz', 1.99, 5),
  (8, 2, 'Cuaderno', 3.99, 3),
  (8, 3, 'Bolígrafo', 0.99, 10),
  (9, 1, 'Goma de borrar', 0.5, 8),
  (9, 2, 'Marcadores', 2.49, 4),
  (9, 3, 'Pegamento', 1.99, 2),
  (10, 1, 'Regla', 1.25, 5),
  (10, 2, 'Tijeras', 2.99, 2),
  (10, 3, 'Notas adhesivas', 0.75, 6),
  (11, 1, 'Lápices de colores', 4.99, 1),
  (11, 2, 'Borrador', 0.99, 3),
  (11, 3, 'Cinta adhesiva', 1.49, 2),
  (12, 1, 'Resaltador', 1.75, 4),
  (12, 2, 'Papel de carta', 2.99, 2),
  (12, 3, 'Clips', 0.25, 10),
  (13, 1, 'Corrector líquido', 1.99, 3),
  (13, 2, 'Carpeta', 2.49, 2),
  (13, 3, 'Sacapuntas', 0.99, 5),
  (14, 1, 'Calculadora', 9.99, 1),
  (14, 2, 'Agenda', 4.99, 1),
  (15, 1, 'Lápiz', 1.99, 5),
  (15, 2, 'Cuaderno', 3.99, 3),
  (15, 3, 'Bolígrafo', 0.99, 10),
  (16, 1, 'Goma de borrar', 0.5, 8),
  (16, 2, 'Marcadores', 2.49, 4),
  (16, 3, 'Pegamento', 1.99, 2),
  (17, 1, 'Regla', 1.25, 5),
  (17, 2, 'Tijeras', 2.99, 2),
  (17, 3, 'Notas adhesivas', 0.75, 6),
  (18, 1, 'Lápices de colores', 4.99, 1),
  (18, 2, 'Borrador', 0.99, 3),
  (18, 3, 'Cinta adhesiva', 1.49, 2),
  (19, 1, 'Resaltador', 1.75, 4),
  (19, 2, 'Papel de carta', 2.99, 2),
  (19, 3, 'Clips', 0.25, 10),
  (20, 1, 'Corrector líquido', 1.99, 3),
  (20, 2, 'Carpeta', 2.49, 2),
  (20, 3, 'Sacapuntas', 0.99, 5),
  (1, 4, 'Calculadora', 9.99, 1),
  (1, 5, 'Agenda', 4.99, 1);

/*  IN, ANY, ALL Y EXISTS ==> LA SUBCONSULTA DEBE IR ENTRE PARENTESIS SE DEBE
ESPECIFICAR SOLO UNA COLUMNA O EXPRESION CON IN, ANY, ALL Y EXISTS 
NO PUEDEN CONTENER BETWEEN NI LIKE
NO PUEDEN CONTENER ORDER BY
NO USAR CON UPDATE
NO USAR CON DELETE
*/
USE Principal;
SELECT * FROM facturas;
SELECT * FROM detalles;
SELECT * FROM empleados;

-- CUALES EMPLEADOS GANAN MAS IGUAL AL SALARIO PROMEDIO
SELECT id_empleado, nombre, apellido, sueldo
FROM empleados WHERE sueldo > =
(SELECT AVG(sueldo) FROM empleados);

-- buscar todos los nombres de clientes con idcliente de Mexico
SELECT nombre, ciudad FROM clientes WHERE idcliente IN(
(SELECT idcliente FROM clientes WHERE pais = 'México'));

-- buscar todos los nombres de clientes con idcliente de Mexico
SELECT nombre, ciudad FROM clientes WHERE idcliente = ANY(
(SELECT idcliente FROM clientes WHERE pais = 'México'));

------------------------------------------------------------------------
--- SUBCONSULTAS --- EXISTS Y NOT EXISTS
--------
SELECT * FROM detalles;
SELECT * FROM facturas;

-- CUALES CLIENTES HAN COMPRADO LAPICES 
SELECT cliente, numero, fecha FROM facturas f
WHERE EXISTS
(SELECT * FROM detalles d WHERE f.numero = d.numerofactura
AND d.articulo = 'Lápiz');

-- CUALES CLIENTES NO HAN COMPRADO LAPICES 
SELECT cliente, numero, fecha FROM facturas f
WHERE NOT EXISTS
(SELECT * FROM detalles d WHERE f.numero = d.numerofactura
AND d.articulo = 'Lápiz');

---------------------------------------------------------------------------
--- VALORES DE  ISNULL, COALESCE 
-- link https://www.mediafire.com/file/sgjwvr9x4lpmkwx/funciones_null.txt/file

create TABLE productos (
  idproducto INT,
  nombre VARCHAR(100),
  precio_unidad NUMERIC(6,2),
  existencia INT,
  vendidos INT
);
INSERT INTO productos (idproducto, nombre, precio_unidad, existencia, vendidos)
VALUES
  (1, 'Martillo', 12.50, 100, 50),
  (2, 'Destornillador', 6.75, 80, NULL),
  (3, 'Taladro', 75.00, 25, 10),
  (4, 'Sierra eléctrica', 120.25, 15, NULL),
  (5, 'Cinta métrica', 5.20, 200, 100),
  (6, 'Llave inglesa', 9.80, 50, NULL),
  (7, 'Pala', 15.00, 40, 20),
  (8, 'Clavos', 1.50, 500, NULL),
  (9, 'Tornillos', 2.00, 300, 150),
  (10, 'Alicate', 7.25, 70, NULL),
  (11, 'Escalera', 40.00, 10, 5),
  (12, 'Cincel', 4.30, 40, NULL),
  (13, 'Cepillo', 8.15, 30, 15),
  (14, 'Nivel', 10.50, 25, NULL),
  (15, 'Brocha', 3.75, 120, 60),
  (16, 'Talocha', 6.00, 80, NULL),
  (17, 'Llave ajustable', 11.20, 45, 25),
  (18, 'Mazo', 9.90, 20, NULL),
  (19, 'Formón', 5.80, 35, 15),
  (20, 'Serrucho', 8.50, 60, NULL),
  (21, 'Taladro inalámbrico', 95.00, 20, 15),
  (22, 'Llave de tubo', 13.50, 30, 20),
  (23, 'Pintura blanca', 18.75, 50, NULL),
  (24, 'Cepillo metálico', 6.25, 40, 30),
  (25, 'Escuadra', 2.80, 100, 50),
  (26, 'Broca para concreto', 4.50, 75, 40),
  (27, 'Gafas de seguridad', 8.90, 60, 45),
  (28, 'Cinta adhesiva', 1.25, 200, NULL),
  (29, 'Nivel láser', 45.50, 10, 5),
  (30, 'Sierra de mano', 7.80, 50, 35),
  (31, 'Alicates de corte', 9.25, 30, 20),
  (32, 'Tornillos de acero', 2.50, 500, NULL),
  (33, 'Destornillador de precisión', 5.50, 40, 30),
  (34, 'Martillo de goma', 10.75, 25, 20),
  (35, 'Llave hexagonal', 6.60, 50, NULL),
  (36, 'Pala plegable', 14.00, 15, 10),
  (37, 'Escobilla de alambre', 3.25, 80, 60),
  (38, 'Clavos galvanizados', 2.75, 1000, NULL),
  (39, 'Cincel de punta', 7.40, 35, 25),
  (40, 'Cúter', 2.15, 90, NULL);

SELECT nombre, precio_unidad, ISNULL(vendidos, 0) AS vendidos
FROM productos;

SELECT nombre, precio_unidad * ISNULL(existencia + vendidos, 0) AS vendidos
FROM productos;

SELECT nombre, precio_unidad, coalesce(vendidos, 0) AS vendidos
FROM productos;
-----------------------------CONDICIONAL CASE ----------------------
SELECT * FROM clientes;
UPDATE clientes SET ciudad = NULL
WHERE idcliente IN(1,3,9,10,13,11,14,20,23,34,38,40,46);

SELECT * FROM articulos;
EXEC sp_help articulos;

/*
1. ver articulos de mi inventario con existencia normal
2. ver articulos que necesitan ser pedidos
3. ver articulos menos vendidos
*/

SELECT nombre, cantidad,
CASE
	WHEN cantidad > 30 THEN 'Articulo con sobre-existencia'
	WHEN cantidad < 10 THEN 'Se debe realizar pedido'
	ELSE 'Existencia normal'
	END AS Inventario
FROM articulos;


/* generar un reporte con nombre pais y ciudad de los clientes
organizar el reporte por ciudad, en caso de que el 
cliente no tenga ciudad, organizar por pais
*/

SELECT nombre,  ciudad, pais FROM clientes
ORDER BY (CASE 
	WHEN ciudad IS NULL THEN pais
	ELSE ciudad 
END);
-------------------------------------------------------------------
--- FUNCIONES DATE
SELECT GETDATE() AS FECHA;
-- INCREMENTAR Y DECREMENTAR LA FECHA EN 2 DIA
SELECT DATEADD(DAY, 2, GETDATE());
SELECT DATEADD(DAY, -2, '2024-10-02');

-- INCREMENTAR Y DECREMENTAR LA FECHA EN 2 MESES
SELECT DATEADD(MONTH, 2, GETDATE());
SELECT DATEADD(MONTH, -2, '2024-10-02');

-- INCREMENTAR Y DECREMENTAR LA FECHA EN 2 años
SELECT DATEADD(YEAR, 2, GETDATE());
SELECT DATEADD(YEAR, -2, '2024-10-02');
 
-- INCREMENTAR Y DECREMENTAR LA FECHA EN HORAS
SELECT DATEADD(HOUR, 3, GETDATE());
SELECT DATEADD(HOUR, -3, '2024-10-02 22:11:10');

--LINK https://www.mediafire.com/file/a00bocqyka9t1km/tabla_facturas_%2528borrar_anterior%2
drop table detalles;

truncate table facturas;

INSERT INTO facturas (numero, fecha, cliente)
VALUES
  (1, '2018-01-01', 'Juan Pérez'),
  (2, '2018-01-15', 'María González'),
  (3, '2018-01-22', 'Pedro Rodríguez'),
  (4, '2018-02-10', 'Ana López'),
  (5, '2018-02-05', 'Luisa Martínez'),
  (6, '2018-03-12', 'Carlos Sánchez'),
  (7, '2018-04-20', 'Laura Torres'),
  (8, '2018-05-18', 'Javier Herrera'),
  (9, '2018-06-27', 'Sofía Ramírez'),
  (10, '2018-10-14', 'Diego Castro'),
  (11, '2019-01-03', 'Valeria Gómez'),
  (12, '2019-02-25', 'Andrés Cruz'),
  (13, '2019-03-17', 'Gabriela Vargas'),
  (14, '2019-04-08', 'Miguel Flores'),
  (15, '2019-05-19', 'Fernanda Mendoza'),
  (16, '2019-06-27', 'Roberto Ríos'),
  (17, '2019-07-14', 'Paulina Acosta'),
  (18, '2019-08-29', 'Emilio Castro'),
  (19, '2019-09-11', 'Carolina Mejía'),
  (20, '2019-10-05', 'Jorge Mora'),
  (21, '2021-01-01', 'Juan Pérez'),
  (22, '2021-02-15', 'María González'),
  (23, '2021-03-22', 'Pedro Rodríguez'),
  (24, '2021-04-10', 'Ana López'),
  (25, '2021-05-05', 'Luisa Martínez'),
  (26, '2021-06-12', 'Carlos Sánchez'),
  (27, '2021-07-20', 'Laura Torres'),
  (28, '2021-08-18', 'Javier Herrera'),
  (29, '2021-09-27', 'Sofía Ramírez'),
  (30, '2021-10-14', 'Diego Castro'),
  (31, '2019-01-03', 'Valeria Gómez'),
  (32, '2020-02-25', 'Andrés Cruz'),
  (33, '2020-03-17', 'Gabriela Vargas'),
  (34, '2020-04-08', 'Miguel Flores'),
  (35, '2020-05-19', 'Fernanda Mendoza'),
  (36, '2020-06-27', 'Roberto Ríos'),
  (37, '2020-07-14', 'Paulina Acosta'),
  (38, '2020-08-29', 'Emilio Castro'),
  (39, '2020-09-11', 'Carolina Mejía'),
  (40, '2020-10-05', 'Jorge Mora');

-- seleccionar rango de facturas en el año
SELECT * FROM facturas WHERE fecha BETWEEN '2018-01-01' 
AND DATEADD(YEAR, 1, '2018-01-01');

-- seleccionar rango de facturas en meses
SELECT * FROM facturas WHERE fecha BETWEEN '2018-01-01' 
AND DATEADD(MONTH, 22, GETDATE());

SELECT DATENAME(MONTH, GETDATE()) AS MES;
--ESTABLECER IDIOMA ESPAÑOL PARA LAS FECHAS
SET LANGUAGE SPANISH;

-- MUESTRA EL NUMERO DEL MES
SELECT DATEPART(MONTH, GETDATE()) AS MES;

-- MUESTRA EL NUMERO DEL DIA
SELECT DATEPART(DAY, GETDATE()) AS DIA;

-- MUESTRA EL NOMBRE DEL DIA
SELECT DATENAME(WEEKDAY, GETDATE()) AS DIA;
SELECT 'Hoy es: ', DATENAME(WEEKDAY, GETDATE()) AS DIA;

SELECT cliente, fecha, datename(MONTH, fecha)
FROM facturas
WHERE DATENAME(MONTH, fecha) = DATENAME(MONTH, '2025-06-24');

--------------------------TRABAJO STRINGS---------------------------------
-- LINK https://www.mediafire.com/file/si59ciy14y6wbzi/tabla_emails.txt/file
CREATE TABLE e_mails (
    nombre VARCHAR(60),
    clave VARCHAR(20),
    email VARCHAR(80)
); 

INSERT INTO e_mails (nombre, clave, email)
VALUES
    ('Juan Pérez', 'qwerty123', 'juanperez1985@hotmail.com'),
    ('María González', 'abcde456', 'mariagonzalez89@yahoo.com'),
    ('Carlos Rodríguez', 'pass1234', 'carlos.rodriguez@gmail.com'),
    ('Laura López', 'password1', 'lauralopez_87@hotmail.com'),
    ('Pedro Sánchez', 'securepass', 'pedro.sanchez@gmail.com'),
    ('Ana Martínez', 'mypassword', 'ana.martinez93@yahoo.com'),
    ('Javier Torres', '12345678', 'javier.torres82@hotmail.com'),
    ('Sara Ramírez', 'p@ssw0rd', 'sara.ramirez88@yahoo.com'),
    ('Luis Herrera', 'hello123', 'luis.herrera79@gmail.com'),
    ('Marta Castro', '987654321', 'marta.castro85@hotmail.com'),
    ('David Jiménez', 'password123', 'david.jimenez94@yahoo.com'),
    ('Elena Vega', 'testpass', 'elena.vega81@gmail.com'),
    ('Andrés Morales', 'pass123', 'andres.morales91@hotmail.com'),
    ('Patricia Rojas', 'password456', 'patricia.rojas87@yahoo.com'),
    ('Roberto Fernández', 'qwertyuiop', 'roberto.fernandez80@gmail.com'),
    ('Isabel Silva', 'securepassword', 'isabel.silva86@hotmail.com'),
    ('Fernando Castro', 'myp@ssw0rd', 'fernando.castro92@yahoo.com'),
    ('Carmen Navarro', 'abcdefgh', 'carmen.navarro84@gmail.com'),
    ('Daniel Mendoza', 'test1234', 'daniel.mendoza89@hotmail.com'),
    ('Raquel Gómez', 'password9876', 'raquel.gomez83@yahoo.com'),
    ('Mario Morales', 'mysecret', 'mario.morales85@hotmail.com'),
    ('Silvia Torres', 'passw0rd', 'silvia.torres91@yahoo.com'),
    ('Ricardo Soto', 'securepass123', 'ricardo.soto82@gmail.com'),
    ('Marina Gómez', 'hello1234', 'marina.gomez87@hotmail.com'),
    ('Jorge Vargas', 'testpass123', 'jorge.vargas83@yahoo.com'),
    ('Natalia Ruiz', '123456789', 'natalia.ruiz88@gmail.com'),
    ('Héctor Paredes', 'qwerty1234', 'hector.paredes84@hotmail.com'),
    ('Adriana Morales', 'mypassword123', 'adriana.morales89@yahoo.com'),
    ('Alejandro Ríos', 'password1234', 'alejandro.rios90@gmail.com'),
    ('Lucía Castro', 'test123456', 'lucia.castro85@hotmail.com'),
    ('Julio Hernández', 'passwordabcd', 'julio.hernandez91@yahoo.com'),
    ('Carolina Sánchez', 'password5678', 'carolina.sanchez86@gmail.com'),
    ('Diego Peralta', 'testpassabcd', 'diego.peralta92@hotmail.com'),
    ('Gabriela Ramírez', 'qwertyuiop123', 'gabriela.ramirez87@yahoo.com'),
    ('Roberto Méndez', 'securepassword123', 'roberto.mendez93@gmail.com'),
    ('María José Mora', 'myp@ssw0rd123', 'mariajose.mora88@hotmail.com'),
    ('Fabián Castro', 'abcdefgh123', 'fabian.castro94@yahoo.com'),
    ('Valentina Navarro', 'test12345678', 'valentina.navarro89@gmail.com'),
    ('Andrea Mendoza', 'password98765', 'andrea.mendoza90@hotmail.com'),
    ('Luisa Gutiérrez', 'passwordabcd123', 'luisa.gutierrez91@yahoo.com');

SELECT * FROM e_mails;
-- LEFT
SELECT LEFT(email,3) AS Caracter FROM e_mails;

-- RIGHT
SELECT RIGHT(email,11) AS Caracter 
FROM e_mails ORDER BY Caracter DESC;

SELECT ('Hola a todos') AS saludos;
SELECT STUFF('Hola a todos',3,5,'Amigos');
SELECT STUFF('Hola a todos',6,7,'Amigos');
------------------------------------------------------------------------------
-------------------- TRANSACT-SQL, BULK INSERT ESTATICO ----------------------
-- 1. Analizar la Información, Tipos de datos, valores, tablas y subtablas

CREATE TABLE autos(
marca VARCHAR(20),
modelo VARCHAR(20),
tipo VARCHAR(20),
color VARCHAR(20)
);

SELECT * FROM autos;

-- VERSION PARA WINDOWS EN DOCKER
BULK INSERT 
autos --tabla destino
FROM 'C:\Users\braya\Downloads\SQLSERVER\TABLA_AUTOS2.txt'
-- EL 2 ES PARA INICIAR CON EL REGISTRO DESDE LA FILA 2
WITH (FIRSTROW = 2);


-- VERSION PARA LINUX EN DOCKER
BULK INSERT 
autos --tabla destino
FROM '/var/opt/mssql/cargar/TABLA_AUTOS2.txt'
-- EL 2 ES PARA INICIAR CON EL REGISTRO DESDE LA FILA 2
WITH (FIRSTROW = 2);

------------------------------------------------------------------------
---------------- TRANSACT-SQL, ROW_NUMBER(), RANK()---------------------
-- LINK https://www.mediafire.com/file/lmzz3ndxnpm5zoh/Empleados_Row_Number.rar/file
DROP TABLE empleados;
CREATE TABLE empleados (
    idempleado INT IDENTITY(1,1) PRIMARY KEY,
    nombre VARCHAR(50),
    apellido VARCHAR(50),
    cedula VARCHAR(20),
    direccion VARCHAR(150),
    telefono VARCHAR(20),
    puesto VARCHAR(50),
    salario DECIMAL(10,2),
    fecha_ingreso DATE
);
INSERT INTO empleados (nombre, apellido, cedula, direccion, telefono, puesto, salario, fecha_ingreso)
VALUES 
('Juan', 'Pérez', '001-1234567-1', 'Calle 10 #23, Santo Domingo', '809-555-0001', 'Gerente', 85000.00, '2022-01-10'),
('María', 'Gómez', '002-7654321-2', 'Av. Bolívar #56, Santo Domingo', '809-555-0002', 'Secretaria', 28000.00, '2021-03-05'),
('Carlos', 'Ramírez', '003-2345678-3', 'Calle Duarte #12, Santiago', '809-555-0003', 'Contador', 45000.00, '2020-07-12'),
('Ana', 'López', '004-9876543-4', 'Res. Las Palmas, Sto Dgo', '809-555-0004', 'Asistente', 22000.00, '2019-11-01'),
('Pedro', 'Santos', '005-1112223-5', 'Calle Mella #45, La Vega', '809-555-0005', 'Supervisor', 22000.00, '2023-02-20'),
('Laura', 'Rodríguez', '006-3334445-6', 'Av. Churchill #101, Sto Dgo', '809-555-0006', 'Vendedora', 25000.00, '2022-10-11'),
('Miguel', 'Fernández', '007-5556667-7', 'Calle 5 #89, San Cristóbal', '809-555-0007', 'Programador', 60000.00, '2023-05-03'),
('Sofía', 'Martínez', '008-7778889-8', 'Av. Libertad #70, Santiago', '809-555-0008', 'Analista', 48000.00, '2021-09-25'),
('Andrés', 'Torres', '009-9990001-9', 'Calle 8 #14, Santo Domingo', '809-555-0009', 'Recursos Humanos', 42000.00, '2020-01-17'),
('Elena', 'Morales', '010-2223334-0', 'Calle 12 #55, San Pedro', '809-555-0010', 'Cajera', 22000.00, '2019-06-30'),
('Javier', 'Castillo', '011-4445556-1', 'Calle Principal #32, Bonao', '809-555-0011', 'Técnico', 22000.00, '2022-03-10'),
('Paola', 'Herrera', '012-6667778-2', 'Av. México #90, Sto Dgo', '809-555-0012', 'Diseñadora', 35000.00, '2023-01-01'),
('Luis', 'Vargas', '013-8889990-3', 'Calle 3 #22, La Romana', '809-555-0013', 'Mensajero', 18000.00, '2018-04-12'),
('Valentina', 'Rivas', '014-0001112-4', 'Calle F #77, Nagua', '809-555-0014', 'Marketing', 37000.00, '2022-09-09'),
('Roberto', 'Jiménez', '015-2223334-5', 'Calle J #18, Sto Dgo', '809-555-0015', 'Chofer', 21000.00, '2021-12-15'),
('Daniela', 'Mejía', '016-4445556-6', 'Urbanización Los Prados, SD', '809-555-0016', 'Supervisora', 40000.00, '2020-05-22'),
('Héctor', 'Cabrera', '017-6667778-7', 'Av. Duarte #44, Santo Domingo', '809-555-0017', 'Seguridad', 19000.00, '2019-08-01'),
('Isabel', 'Sánchez', '018-8889990-8', 'Calle 2 #90, Santiago', '809-555-0018', 'Cocinera', 17000.00, '2023-04-15'),
('Tomás', 'Reyes', '019-0001112-9', 'Barrio los Mina, SD Este', '809-555-0019', 'Almacén', 23000.00, '2022-07-30'),
('Patricia', 'Guzmán', '020-2223334-1', 'Calle Real #23, Baní', '809-555-0020', 'Auxiliar', 21000.00, '2021-02-14'),
('Eduardo', 'Peña', '021-4445556-2', 'Calle D #12, Higüey', '809-555-0021', 'Gerente', 90000.00, '2018-01-08'),
('Gabriela', 'Silva', '022-6667778-3', 'Av. España, SD Este', '809-555-0022', 'Analista', 46000.00, '2020-09-19'),
('Ricardo', 'Navarro', '023-8889990-4', 'Calle 19 #8, Bonao', '809-555-0023', 'Soporte Técnico', 32000.00, '2023-02-01'),
('Karla', 'Soto', '024-0001112-5', 'Av. Luperón #150, Sto Dgo', '809-555-0024', 'Vendedora', 26000.00, '2019-03-28'),
('Fernando', 'Paredes', '025-2223334-6', 'Calle H #10, San Cristóbal', '809-555-0025', 'Mecánico', 31000.00, '2021-11-11'),
('Yolanda', 'Campos', '026-4445556-7', 'Calle G #57, La Vega', '809-555-0026', 'Enfermera', 38000.00, '2020-06-05'),
('Manuel', 'Delgado', '027-6667778-8', 'Av. Sabana Larga, SD Este', '809-555-0027', 'Conserje', 15000.00, '2023-03-20'),
('Cecilia', 'Arroyo', '028-8889990-9', 'Calle I #33, Sto Dgo', '809-555-0028', 'Contadora', 47000.00, '2022-12-02'),
('Óscar', 'Bermúdez', '029-0001112-0', 'Urbanización Mirador Norte, SD', '809-555-0029', 'IT Manager', 95000.00, '2017-10-10'),
('Diana', 'Tejada', '030-2223334-7', 'Av. San Vicente, SD Este', '809-555-0030', 'Asistente', 23000.00, '2023-06-01');

SELECT * FROM empleados ORDER BY salario;

SELECT nombre, apellido, cedula, salario, ROW_NUMBER()
OVER(ORDER BY salario DESC) AS Ranking_salario FROM empleados;

SELECT nombre, apellido, cedula, salario, RANK()
OVER(ORDER BY salario DESC) AS Ranking_salario FROM empleados;

SELECT nombre, apellido, cedula, salario, DENSE_RANK()
OVER(ORDER BY salario DESC) AS Ranking_salario FROM empleados;

------------------------------------------------------------------------------------
--------------- TRANSACT-SQL, FIRST_VALUE()-----------------------------------------
--LINK https://www.mediafire.com/file/gp8pw6u5egd2tpy/TABLA_VENTAS_3.txt/file
CREATE TABLE ventas (
    idvendedor INT,
    ciudad VARCHAR(50),
    pais VARCHAR(50),
    cuota_ventas MONEY,
    comision MONEY,
    ven_ult_anio MONEY,
    fecha DATE
);

INSERT INTO ventas (idvendedor, ciudad, pais, cuota_ventas, comision, ven_ult_anio, fecha)
VALUES
    (1, 'Buenos Aires', 'Argentina', 2500.00, 150.00, 785432, '2019-05-10'),
    (2, 'Rosario', 'Argentina', 3800.00, 230.00, 623591, '2020-07-22'),
    (3, 'Córdoba', 'Argentina', 4200.00, 250.00, 752164, '2021-09-14'),
    (4, 'Mendoza', 'Argentina', 3100.00, 190.00, 926532, '2022-12-01'),
    (5, 'Mar del Plata', 'Argentina', 2700.00, 160.00, 531246, '2023-03-29'),
    (6, 'Sao Paulo', 'Brasil', 2900.00, 180.00, 654821, '2018-11-05'),
    (7, 'Río de Janeiro', 'Brasil', 4100.00, 240.00, 719638, '2019-10-18'),
    (8, 'Belo Horizonte', 'Brasil', 3600.00, 210.00, 897421, '2020-08-27'),
    (9, 'Salvador', 'Brasil', 3800.00, 220.00, 613579, '2021-06-02'),
    (10, 'Fortaleza', 'Brasil', 3200.00, 190.00, 735214, '2022-04-14'),
    (11, 'Ciudad de México', 'México', 2700.00, 160.00, 926485, '2019-01-07'),
    (12, 'Guadalajara', 'México', 3500.00, 210.00, 598723, '2020-02-21'),
    (13, 'Monterrey', 'México', 3900.00, 230.00, 813579, '2021-03-17'),
    (14, 'Puebla', 'México', 3200.00, 190.00, 754921, '2022-06-10'),
    (15, 'Tijuana', 'México', 2900.00, 170.00, 629348, '2023-09-03'),
    (16, 'Lima', 'Perú', 2800.00, 160.00, 832457, '2018-12-15'),
    (17, 'Arequipa', 'Perú', 3300.00, 200.00, 746921, '2019-11-27'),
    (18, 'Trujillo', 'Perú', 3600.00, 210.00, 925317, '2020-10-09'),
    (19, 'Chiclayo', 'Perú', 3100.00, 180.00, 618493, '2021-08-22'),
    (20, 'Cusco', 'Perú', 3000.00, 170.00, 743215, '2022-07-05'),
    (21, 'Rosario', 'Argentina', 2900.00, 180.00, 675821, '2019-08-05'),
    (22, 'Córdoba', 'Argentina', 3100.00, 190.00, 743216, '2020-09-18'),
    (23, 'Mendoza', 'Argentina', 2500.00, 150.00, 562714, '2021-11-02'),
    (24, 'Mar del Plata', 'Argentina', 2700.00, 160.00, 891457, '2022-12-30'),
    (25, 'Sao Paulo', 'Brasil', 3800.00, 220.00, 725913, '2018-10-10'),
    (26, 'Río de Janeiro', 'Brasil', 3600.00, 210.00, 914573, '2019-12-22'),
    (27, 'Belo Horizonte', 'Brasil', 3200.00, 190.00, 671942, '2020-08-05'),
    (28, 'Salvador', 'Brasil', 3100.00, 180.00, 859613, '2021-05-19'),
    (29, 'Fortaleza', 'Brasil', 2800.00, 170.00, 612374, '2022-03-03'),
    (30, 'Ciudad de México', 'México', 3900.00, 230.00, 759281, '2019-04-15'),
    (31, 'Guadalajara', 'México', 3700.00, 220.00, 923671, '2020-06-29'),
    (32, 'Monterrey', 'México', 3300.00, 200.00, 674192, '2021-08-13'),
    (33, 'Puebla', 'México', 3000.00, 180.00, 842519, '2022-11-01'),
    (34, 'Tijuana', 'México', 2600.00, 160.00, 536192, '2023-02-25'),
    (35, 'Lima', 'Perú', 3100.00, 190.00, 753219, '2019-01-12'),
    (36, 'Arequipa', 'Perú', 3300.00, 200.00, 924617, '2020-02-24'),
    (37, 'Trujillo', 'Perú', 3400.00, 200.00, 691534, '2021-04-08'),
    (38, 'Chiclayo', 'Perú', 2900.00, 170.00, 813597, '2022-06-22'),
    (39, 'Cusco', 'Perú', 2700.00, 160.00, 576921, '2023-08-06'),
    (40, 'Santiago', 'Chile', 3200.00, 190.00, 748315, '2018-09-20');

SELECT * FROM ventas;

-- BUSCAR EL VENDEDOR CON LA MAYOR CANTIDAD DE VENTAS DEL AÑO PASADO "2022"
SELECT a.idvendedor, a.ven_ult_anio FROM VENTAS a ORDER BY a.ven_ult_anio DESC;

SELECT ROW_NUMBER() OVER(ORDER BY a.ven_ult_anio DESC) AS contador , a.idvendedor,
a.ven_ult_anio FROM ventas a;


SELECT * FROM 
(
	SELECT ROW_NUMBER() OVER(ORDER BY a.ven_ult_anio DESC) AS contador , 
	a.idvendedor,
	a.ven_ult_anio 
	FROM ventas a
)AS a WHERE a.contador= 1;
---------------------------------------------------------------------------------------
SELECT a.idvendedor, a.ven_ult_anio FROM 
(
	SELECT ROW_NUMBER() OVER(ORDER BY a.ven_ult_anio DESC) AS contador , 
	a.idvendedor,
	a.ven_ult_anio 
	FROM ventas a
)AS a WHERE a.contador= 1;
-------------------------------------------------------------------------------------

SELECT * FROM Ventas a 
WHERE a.idvendedor = (
		SELECT DISTINCT FIRST_VALUE(a.idvendedor) 
		OVER (ORDER BY a.ven_ult_anio DESC) as Contador
		FROM ventas AS a
		);
------------------------------------------------------------------------------------
-------------BLOQUES, INTRODUCCION Y CONTROL DE FLUJO EN  TRANSACT-SQL -------------
/*
declare
	--variable1
	--variable2 
	--variable3
begin
	--codigo principal 
		if- else
		return
		waitfor
		while
		for
		do while
		case
	--control de eventualidades
		continue
		break
end;
*/

-------------  T-SQL, IF EXIST() - ELSE --------------------------------

SELECT * FROM articulos
WHERE cantidad = 0;

--UPDATE articulos SET cantidad = 0 WHERE codigo IN (1,3,5,7,11);

IF EXISTS (SELECT * FROM articulos WHERE cantidad = 0)
	(SELECT nombre, precio, cantidad  
	 FROM articulos WHERE cantidad = 0)
ELSE
	(SELECT 'NO HAY ARTICULOS EN 0' AS RESULTADO);

CREATE TABLE prueba(
campo1 INT,
campo2 INT
);
	
SELECT * FROM prueba;

SELECT * FROM SYS.objects WHERE NAME = 'PRUEBA';
IF OBJECT_ID('PRUEBA') IS NOT NULL
DROP TABLE prueba;
-- LINK https://www.mediafire.com/file/kau9za9lf29k2nk/tabla_cartelera.txt/file

-- Crear la tabla Cartelera
CREATE TABLE Cartelera (
    sala VARCHAR(50),
    pelicula VARCHAR(100),
    hora VARCHAR(10),
    capacidad INT,
    entradas INT
);

-- Insertar registros en la tabla Cartelera
INSERT INTO Cartelera (sala, pelicula, hora, capacidad, entradas)
VALUES ('Sala 1', 'Spider-Man: No Way Home', '10:00', 100, 80),
       ('Sala 2', 'Avatar 2', '12:30', 80, 70),
       ('Sala 3', 'The Batman', '15:15', 120, 90),
       ('Sala 4', 'Black Panther: Wakanda Forever', '17:45', 150, 150),
       ('Sala 5', 'Indiana Jones 5', '20:00', 120, 120),
       ('Sala 6', 'Fantastic Beasts: The Secrets of Dumbledore', '10:30', 100, 85),
       ('Sala 1', 'Mission: Impossible 8', '13:00', 90, 70),
       ('Sala 2', 'Fast & Furious 10', '16:15', 80, 60),
       ('Sala 3', 'Guardians of the Galaxy Vol. 3', '19:30', 110, 90),
       ('Sala 4', 'The Flash', '22:00', 100, 95),
       ('Sala 5', 'Thor: Love and Thunder', '10:45', 120, 100),
       ('Sala 6', 'Captain Marvel 2', '14:20', 80, 70),
       ('Sala 1', 'Doctor Strange in the Multiverse of Madness', '17:00', 150, 150),
       ('Sala 2', 'The Expendables 4', '20:30', 100, 80),
       ('Sala 3', 'Aquaman and the Lost Kingdom', '11:15', 120, 100),
       ('Sala 4', 'Sherlock Holmes 3', '13:45', 90, 75),
       ('Sala 5', 'Mortal Kombat 2', '16:30', 80, 80),
       ('Sala 6', 'John Wick: Chapter 4', '19:45', 100, 100),
       ('Sala 1', 'Jungle Cruise', '21:30', 110, 100),
       ('Sala 2', 'The Little Mermaid', '12:15', 80, 70);

SELECT * FROM Cartelera;
-- ver asientos disponibles en cada sala, en caso de 
-- no haber asientos desplegar mensaje de entradas agotadas

IF EXISTS (SELECT * FROM Cartelera WHERE capacidad > entradas)
		(SELECT sala, pelicula, hora, capacidad, entradas, 
		(capacidad - entradas) AS "Disponible(s)" 
		FROM Cartelera WHERE capacidad > entradas);
ELSE
	(SELECT 'Entradas Agotadas!!' AS ENTRADAS);

---------------------------------T-SQL, VARIABLES-----------------------------------

--EJEMPLO PREVIO PARA FUNCIONAMIENTO DE VARIABLES
DECLARE
	@id_valor INT = 35,
	@nombre VARCHAR(20),
	@telefono numeric(10),
	@fecha_nac date,
	@activo bit;
BEGIN
 --SET @id_valor = 50;
 --SELECT @id_valor AS valor;
	SET @nombre = 'SQLServer';
 --SELECT @nombre;
	SET @telefono = 123456789;
	SET @fecha_nac = '1980/10/01';
	SET @activo = 'true';
 SELECT @id_valor as valor, @nombre as nombre,
 @telefono AS telefono, @fecha_nac as fecha, @activo as activo;
END;


SELECT * FROM articulos;

DECLARE
	@codigo INT  = 10;
BEGIN
	SELECT * FROM articulos WHERE codigo = @codigo;
END;
---------------------------------------------------
DECLARE
	@patron VARCHAR(20);
BEGIN
	SET @patron = '%Lap%';
	SELECT * FROM articulos WHERE nombre like @patron;
END;
---------------------------------------------------
DECLARE
	@mayorprecio DECIMAL(6,2);
BEGIN
	SELECT @mayorprecio = MAX(precio) FROM articulos;
	SELECT * FROM articulos WHERE precio = @mayorprecio;
END;
-------------------------T-SQL, VARIABLES TIPO TABLA (video 58) -------------------
-- LINK https://www.youtube.com/watch?v=Z8__Yt6v6mw&list=PL2Z95CSZ1N4EW0PvNhd4ySZisgBrJjSW2&index=59
-- ESTOS DATOS Y ESTA TABLA FISICAMENTE QUEDA SOLO EN MEMORIA NO QUEDA EN BD
DECLARE 
	@tabla1 table(
	id INT,
	nombre VARCHAR(20),
	telefono NUMERIC(10)
	);
	INSERT INTO @tabla1 VALUES(1,'Jose',123156);
	SELECT * FROM @tabla1;

--------------------------T-SQL, PROCEDIMIENTOS ALMACENADOS--------------------------
USE Principal;
CREATE PROC pro_existencia
AS 
	SELECT * FROM articulos
	WHERE cantidad <= 20;

EXEC pro_existencia;
-----------------------------------------------------------
CREATE PROCEDURE p_actualiza_inventario
AS
BEGIN
	IF EXISTS(SELECT * FROM articulos WHERE cantidad = 0)
		UPDATE articulos SET cantidad = 10 WHERE cantidad = 0;
END;

EXEC p_actualiza_inventario;
--------------------------------------------------------
SELECT * FROM articulos;
SELECT * FROM empleados;

CREATE PROC p_bonificacion
AS
BEGIN
	IF EXISTS (SELECT * FROM empleados WHERE cant_hijos > 3)
		BEGIN
			UPDATE empleados SET sueldo = sueldo * 0.20;
			print 'Se ha aplicado la bonificación!';
		END
	ELSE
		BEGIN
			print 'No hay empleados con mas de 3 hijos';
		END
END;
---
EXEC p_bonificacion;
---------------------------------------------

ALTER PROCEDURE p_bonificacion
AS
BEGIN
	IF EXISTS (SELECT * FROM empleados WHERE cant_hijos > 1)
		BEGIN
			UPDATE empleados SET sueldo = sueldo * 0.20;
			print 'Se ha aplicado la bonificación!';
		END
	ELSE
		BEGIN
			print 'No hay empleados con mas de 3 hijos';
		END
END;
---
EXEC p_bonificacion;
-----------
-------------ELIMINAR UN PROCEDURE ---------------------------------
DROP PROCEDURE pro_existencia;

CREATE OR ALTER PROCEDURE p_busca_emple
	@nombre varchar(30) = 'Juan'
AS
	SELECT * FROM empleados
	WHERE nombre = @nombre;

exec p_busca_emple;


CREATE OR ALTER PROC p_busca_emple_2
@nombre varchar(30) = 'Javier',
@sueldo int = 1000.00,
@hijos int = 3
AS 
	SELECT * FROM empleados WHERE 
			nombre = @nombre AND sueldo = @sueldo
	AND		cant_hijos = @hijos;

EXEC p_busca_emple_2;

----------------- PROCEDIMIENTOS ALMACENADOS [PAMETROS DE SALIDA] -------
SELECT * FROM empleados;

CREATE OR ALTER PROC p_promedio
	@valor1 numeric(6,2),
	@valor2 numeric(6,2),
	@resultado numeric(6,2) output
AS 
	SELECT @resultado = (@valor1 + @valor2) / 2;


declare
	@promedio numeric(6,2)
EXEC p_promedio 1234.20, 7894.30, @promedio output
	SELECT @promedio AS promedio;
-------------------------------------------------
-- update empleados set sueldo = 950 where id_empleado in(5,17,31);
CREATE OR ALTER PROC p_emple_sal_promedio
	@puesto varchar(30) = '%',
	@suma numeric(6,2) output,
	@promedio numeric(6,2) output
AS
	SELECT * FROM empleados WHERE puesto LIKE @puesto
	SELECT @suma = SUM(sueldo) FROM empleados WHERE puesto like @puesto
	SELECT @promedio = AVG(sueldo) FROM empleados WHERE puesto like @puesto;



DECLARE 
	@sumatoria numeric(6,2),
	@prom numeric(6,2)
	EXEC p_emple_sal_promedio 'Desarrollador',
	@sumatoria output, @prom output
	SELECT @sumatoria AS total, @prom AS promedio

-----------------------------------------------------------
SELECT * FROM sysobjects WHERE name = 'p_emple_sal_promedio';
EXEC sp_helptext p_emple_sal_promedio;
EXEC sp_helptext p_bonificacion;
----------------------------------------------------------
CREATE OR ALTER PROCEDURE p_bonificacion  
WITH ENCRYPTION
AS  
BEGIN  
 IF EXISTS (SELECT * FROM empleados WHERE cant_hijos > 1)  
  BEGIN  
   UPDATE empleados SET sueldo = sueldo * 0.20;  
   print 'Se ha aplicado la bonificación!';  
  END  
 ELSE  
  BEGIN  
   print 'No hay empleados con mas de 3 hijos';  
  END  
END;

--------------------------------------------------------------
CREATE OR ALTER PROCEDURE p_bonificacion  
--WITH ENCRYPTION
AS  
BEGIN  
 IF EXISTS (SELECT * FROM empleados WHERE cant_hijos > 1)  
  BEGIN  
   UPDATE empleados SET sueldo = sueldo * 0.20;  
   print 'Se ha aplicado la bonificación!';  
  END  
 ELSE  
  BEGIN  
   print 'No hay empleados con mas de 3 hijos';  
  END  
END;

-------------------------------TABLAS TEMPORALES --------------------------------
-- ESTA TABLA SE MANTIENE ACTIVA DURANTE LA SESSION Y SIN CERRAR LA HOJA DE CONSULTA
-- EN CASO DE CERRAR Y CONSULTAR NO VA A ENCONTRAR INFORMACIÓN
CREATE TABLE #usuarios(
nombre varchar(10),
clave varchar(10),
PRIMARY KEY (nombre)
);

SELECT * FROM #usuarios;
INSERT INTO #usuarios VALUES('JOSE','12344');

USE Prueba2;
USE Principal;

-----------------------------T-SQL, FUNCIONES --------------------------------------
CREATE OR ALTER FUNCTION f_suma
(
    @valor1 INT,
    @valor2 INT
)
RETURNS INT
AS
BEGIN
    DECLARE @resultado INT;
    
    SET @resultado = @valor1 + @valor2;
    
    RETURN @resultado;
END;
------
SELECT dbo.f_suma(50,50) as Total;
----

SELECT * FROM facturas;
SELECT datename(MONTH, fecha) from facturas;

CREATE OR ALTER FUNCTION f_meses
(@fecha DATE)
RETURNS VARCHAR(15)
AS
BEGIN
	DECLARE @nombre VARCHAR(15)
	SET @nombre = 
	CASE DATENAME(MONTH, @fecha)
	WHEN 'January' THEN 'Enero'
	WHEN 'February' THEN 'Febrero'
	WHEN 'March' THEN 'Marzo'
	WHEN 'April' THEN 'Abril'
	WHEN 'May' THEN 'Mayo'
	WHEN 'June' THEN 'Junio'
	WHEN 'July' THEN 'Julio'
	WHEN 'August' THEN 'Agosto'
	WHEN 'September' THEN 'Septiembre'
	WHEN 'October' THEN 'Octubre'
	WHEN 'November' THEN 'Noviembre'
	WHEN 'Dicember' THEN 'Diciembre'
END --CASE
	RETURN @nombre
END;

SELECT cliente, dbo.f_meses(fecha) AS 'Mes de Ingreso' FROM facturas;

----------------------T-SQL, FUNCIONES DE TIPO TABLA------------------------------
--LINK https://www.mediafire.com/file/5bu3zgad7mgn1i0/tabla_libros.txt/file
drop table libros 
CREATE TABLE libros (
    codigo INT IDENTITY(1,1) PRIMARY KEY,
    titulo NVARCHAR(100) NOT NULL,
    autor NVARCHAR(100) NOT NULL,
    editorial NVARCHAR(100) NOT NULL,
    precio DECIMAL(10, 2) NOT NULL
);

INSERT INTO libros (titulo, autor, editorial, precio) VALUES
('1984', 'George Orwell', 'Debolsillo', 15.00),
('Cien años de soledad', 'Gabriel García Márquez', 'Editorial Sudamericana', 25.99),
('El principito', 'Antoine de Saint-Exupéry', 'Salvat', 10.50),
('Harry Potter y la piedra filosofal', 'J.K. Rowling', 'Salamandra', 19.95),
('Matar un ruiseñor', 'Harper Lee', 'Vintage Books', 12.75),
('El gran Gatsby', 'F. Scott Fitzgerald', 'Scribner', 18.00),
('Don Quijote de la Mancha', 'Miguel de Cervantes', 'Editorial Planeta', 22.50),
('Orgullo y prejuicio', 'Jane Austen', 'Penguin Classics', 14.99),
('Crimen y castigo', 'Fiodor Dostoievski', 'Alianza Editorial', 16.95),
('Los juegos del hambre', 'Suzanne Collins', 'RBA Molino', 17.25),
('La sombra del viento', 'Carlos Ruiz Zafón', 'Planeta', 21.00),
('El código Da Vinci', 'Dan Brown', 'Umbriel Editores', 23.95),
('To Kill a Mockingbird', 'Harper Lee', 'Harper Perennial Modern Classics', 13.50),
('The Lord of the Rings', 'J.R.R. Tolkien', 'Mariner Books', 30.00),
('Pride and Prejudice', 'Jane Austen', 'Vintage Classics', 12.99),
('The Catcher in the Rye', 'J.D. Salinger', 'Back Bay Books', 16.50),
('The Great Gatsby', 'F. Scott Fitzgerald', 'Scribner', 18.00),
('The Hunger Games', 'Suzanne Collins', 'Scholastic Press', 14.95),
('The Alchemist', 'Paulo Coelho', 'HarperOne', 13.25),
('Brave New World', 'Aldous Huxley', 'Harper Perennial Modern Classics', 11.99),
('La Catedral del Mar', 'Ildefonso Falcones', 'Grijalbo', 16.99),
('La Sombra de la Serpiente', 'Rick Riordan', 'Montena', 22.50),
('El Hobbit', 'J.R.R. Tolkien', 'Minotauro', 18.95),
('El amor en los tiempos del cólera', 'Gabriel García Márquez', 'Diana', 19.75),
('Cazadores de sombras: Ciudad de hueso', 'Cassandra Clare', 'Destino', 14.50),
('Drácula', 'Bram Stoker', 'Anaya', 15.99),
('It', 'Stephen King', 'Debolsillo', 27.25),
('Los pilares de la Tierra', 'Ken Follett', 'Follett', 20.00),
('El nombre del viento', 'Patrick Rothfuss', 'Plaza & Janés', 23.95),
('Cien años de soledad', 'Gabriel García Márquez', 'Círculo de Lectores', 21.99),
('The Great Gatsby', 'F. Scott Fitzgerald', 'Wordsworth Classics', 10.99),
('1984', 'George Orwell', 'Secker & Warburg', 14.75),
('The Catcher in the Rye', 'J.D. Salinger', 'Little, Brown and Company', 16.50),
('The Lord of the Rings', 'J.R.R. Tolkien', 'Houghton Mifflin Harcourt', 28.00),
('The Hunger Games', 'Suzanne Collins', 'Scholastic Corporation', 14.95),
('Harry Potter and the Sorcerers Stone', 'J.K. Rowling', 'Arthur A. Levine Books', 19.99),
('Matar a un ruisenior', 'Harper Lee', 'Harper Lee', 12.50),
('Pride and Prejudice', 'Jane Austen', 'Penguin Books', 11.99),
('The Alchemist', 'Paulo Coelho', 'HarperOne', 14.25),
('Brave New World', 'Aldous Huxley', 'Harper Brothers', 10.99);

SELECT * FROM libros;

CREATE OR ALTER FUNCTION f_autor
(@autor VARCHAR(30))
RETURNS TABLE
AS
	RETURN (SELECT * FROM libros WHERE autor = @autor);

SELECT * FROM f_autor('Gabriel García Márquez');

---------------------------------
CREATE OR ALTER FUNCTION f_autor
(@autor VARCHAR(30))
RETURNS TABLE
AS
	RETURN (SELECT * FROM libros WHERE autor LIKE '%'+@autor+'%');

SELECT * FROM f_autor('J');
---------------------------------
CREATE OR ALTER FUNCTION f_autor
(@autor VARCHAR(30))
RETURNS TABLE
WITH ENCRYPTION
AS
	RETURN (SELECT * FROM libros WHERE autor LIKE '%'+@autor+'%');

SELECT * FROM f_autor('J');
---------------------------------
EXEC SP_HELPTEXT f_autor;

---------------------------T-SQL, TRIGGERS (INTRODUCCION) -----------------------
DROP TABLE prueba;
CREATE TABLE prueba(
id INT NULL,
nombre VARCHAR(10),
fecha DATE,
cantidad NUMERIC(3,2)
);

SELECT * FROM prueba;

CREATE TABLE control(
usuario VARCHAR(30),
fecha DATE,
accion VARCHAR(50)
);

SELECT * FROM control;

CREATE OR ALTER TRIGGER t_inserta
ON prueba
AFTER INSERT
AS
	BEGIN
		DECLARE @usuario VARCHAR(30);
		SET @usuario = SUSER_NAME();
		INSERT INTO control VALUES (@usuario, GETDATE(), 'INSERT');
END;

INSERT INTO prueba VALUES(1,'Jose', GETDATE(), 1.20);
SELECT * FROM control;
-------------------------------

CREATE OR ALTER TRIGGER t_update
ON prueba
AFTER UPDATE
AS
	BEGIN
		DECLARE @usuario VARCHAR(30);
		SET @usuario = SUSER_NAME();
		INSERT INTO control VALUES (@usuario, GETDATE(), 'UPDATE');
END;


SELECT * FROM prueba;
UPDATE  prueba SET nombre = 'Jose Luis' WHERE id = 1; 
SELECT * FROM control;
----------------------------------

CREATE OR ALTER TRIGGER t_delete
ON prueba
AFTER DELETE
AS
	BEGIN
		DECLARE @usuario VARCHAR(30);
		SET @usuario = SUSER_NAME();
		INSERT INTO control VALUES (@usuario, GETDATE(), 'DELETE');
END;


SELECT * FROM prueba;
DELETE FROM prueba WHERE id = 1; 
SELECT * FROM control;

--------------------------T-SQL, TRIGGERS (INSERT, UPDATE, DELETE) ---------------
CREATE TABLE control_emple(
usuario VARCHAR(30),
fecha DATE,
hora VARCHAR(20),
accion VARCHAR(50)
);
SELECT * FROM control_emple;
SELECT * FROM empleados;

CREATE OR ALTER TRIGGER tr_control_emple
ON empleados
FOR INSERT, UPDATE, DELETE
AS
	DECLARE
		@hora VARCHAR(20) = RIGHT(GETDATE(), 8);
	IF EXISTS (SELECT 0 FROM inserted)
		BEGIN
			IF EXISTS (SELECT 0 FROM deleted)
				BEGIN
					INSERT INTO control_emple VALUES
					(SUSER_NAME(), GETDATE(), @hora, 'Actualizo en la tabla empleados');
				END
					ELSE
						BEGIN
							INSERT INTO control_emple VALUES
							(SUSER_NAME(), GETDATE(), @hora, 'Inserto en la tabla empleados');
						END
		END
	ELSE
		BEGIN 
			INSERT INTO control_emple VALUES
			(SUSER_NAME(), GETDATE(), @hora, 'Borro en la tabla empleados');
		END
	

---
INSERT INTO empleados VALUES(41,'Manuel','Gonzales','Direccion 3030','Tecnico',600.00,1);
SELECT * FROM control_emple;
UPDATE empleados SET sueldo = 800.00 WHERE id_empleado = 41;
SELECT * FROM control_emple;
DELETE FROM empleados WHERE id_empleado = 41;
SELECT * FROM control_emple;
-----------
--------------------------------T-SQL, TRIGGERS (INSTEAD OF) -----------------------------------
-- AYUDAN A PREVENIR ALTERACIONES EN LAS TABLAS 
TRUNCATE TABLE control_emple;
EXEC SP_RENAME 'control_emple','control_productos';
SELECT * FROM productos;

CREATE OR ALTER TRIGGER tr_bloclinsert_productos
ON productos
INSTEAD OF INSERT
AS
	BEGIN
		SET NOCOUNT ON --OPCIONAL -> Bloquear mensaje de consola
		INSERT INTO control_productos VALUES
		(SUSER_NAME(), GETDATE(), RIGHT(GETDATE(),8),'Intento un Insert');
		PRINT 'NO ES POSIBLE INSERTAR DATOS EN ESA TABLA'
	END
--
SELECT * FROM control_productos;
INSERT INTO productos VALUES(42,'Soldador electrico',80.20,4,0);
SELECT * FROM productos WHERE idproducto = 42;

--
CREATE OR ALTER TRIGGER tr_blockupdate_productos
ON productos
INSTEAD OF UPDATE
AS
	BEGIN
		SET NOCOUNT ON --OPCIONAL -> Bloquear mensaje de consola
		INSERT INTO control_productos VALUES
		(SUSER_NAME(), GETDATE(), RIGHT(GETDATE(),8),'Intento un Actualización');
		PRINT 'NO ES POSIBLE ACTUALIZAR DATOS EN ESA TABLA'
	END
--
SELECT * FROM control_productos;
UPDATE productos  SET precio_unidad =80 WHERE idproducto = 3;
SELECT * FROM productos;
--

CREATE OR ALTER TRIGGER tr_blockdelete_productos
ON productos
INSTEAD OF DELETE
AS
	BEGIN
		SET NOCOUNT ON --OPCIONAL -> Bloquear mensaje de consola
		INSERT INTO control_productos VALUES
		(SUSER_NAME(), GETDATE(), RIGHT(GETDATE(),8),'Intento Borrar un registro');
		PRINT 'NO ES POSIBLE BORRAR DATOS EN ESA TABLA'
	END
--
SELECT * FROM control_productos;
DELETE FROM productos  WHERE idproducto = 40;
SELECT * FROM productos  WHERE idproducto = 40;
--
-----------------------T-SQL, TRIGGERS (ENABLE, DISABLE)----------------------------
-- INACTIVAR UN TRIGGER
ALTER TABLE productos DISABLE TRIGGER tr_blockdelete_productos;

-- ACTIVAR UN TRIGGER
ALTER TABLE productos ENABLE TRIGGER tr_blockdelete_productos;

--------------------  T-SQL, TRIGGERS (RAISERROR)------------------------------------

CREATE OR ALTER TRIGGER tr_borra_empleados
ON empleados FOR DELETE
AS
	IF (SELECT COUNT(*) FROM DELETED) > 2
	BEGIN
		RAISERROR('NO SE PUEDE ELIMINAR MAS DE DOS EMPLEADOS', 16 , 1)
		ROLLBACK TRANSACTION
	END
--
SELECT * FROM empleados;
USE Principal;
ALTER TABLE empleados DISABLE TRIGGER tr_control_emple;
DELETE FROM empleados WHERE id_empleado = 4;
SELECT * FROM empleados  WHERE id_empleado = 4;
DELETE FROM empleados WHERE id_empleado IN (5,6,7);
SELECT * FROM empleados;
----------

CREATE OR ALTER TRIGGER tr_actualiza_empleados
ON empleados FOR UPDATE
AS
	IF UPDATE(sueldo)
	BEGIN
		RAISERROR('NO SE PUEDE ACTUALIZAR ESTE CAMPO', 16 , 1)
		ROLLBACK TRANSACTION
	END


SELECT * FROM empleados;
UPDATE empleados SET sueldo = 800.00 WHERE id_empleado = 5;
--------

CREATE OR ALTER TRIGGER tr_inserta_empleados
ON empleados FOR INSERT
AS
	IF (SELECT puesto FROM inserted) = 'Gerente'
	BEGIN
		RAISERROR('NO SE PERMITE INSERTAR ESTE PUESTO', 16 , 1)
		ROLLBACK TRANSACTION
	END



SELECT * FROM empleados;
INSERT INTO empleados VALUES(41,'Pedro','Gonzales','Calle segunda no.22','Gerente',1000.00,1);

-----------------------------------T-SQL, BULK INSERT DINAMICO--------------------------------
-- esto es para cargar datos de forma masiva y de un archivo externo
-- ARCHIVOS UTILIZADOS SON: .csv	.txt	.xls	.xml
--LINKS
-- DESCARGA ARCHIVO TXT
-- https://www.mediafire.com/file/4g3t9pm184xchj5/basepedidos.txt/file

-- DESCARGA ARCHIVO DE EXCEL
-- https://www.mediafire.com/file/xkoc08bsme0i4r1/basepedidos.xlsx/file

-- /var/opt/mssql/carga/basepedidos.txt
-- /var/opt/mssql/carga/basepedidos.xlsx

USE Principal;

IF (select name from tempdb.sys.tables) LIKE '%#basepedidos%'
drop table #basepedidos

create table #basepedidos(
CodigoPedido varchar(100)  null,
DocumentoCliente varchar(100)  null,
CodigoCiudad int null,
CodigoProducto varchar(100) null,
CantidadProducto int null,
FechaPedido date null,
HoraPedido time null
);

bulk insert #basepedidos
from '/var/opt/mssql/carga/basepedidos.xlsx'
with (firstrow = 2)

--EMPISA DESDE LA FILA 2



SELECT * FROM tempdb.sys.tables;
select name from tempdb.sys.tables where NAME LIKE '%#basepedidos%'
if (select name from tempdb.sys.tables) like '%#basepedidos%'
------------------------------------------------------------

IF (select name from tempdb.sys.tables) LIKE '%#basepedidos%'
drop table #basepedidos

create table #basepedidos(
CodigoPedido varchar(100)  null,
DocumentoCliente varchar(100)  null,
CodigoCiudad int null,
CodigoProducto varchar(100) null,
CantidadProducto int null,
FechaPedido date null,
HoraPedido time null
);

bulk insert #basepedidos
from '/var/opt/mssql/carga/basepedidos.txt'
with (firstrow = 2)

SELECT * FROM #basepedidos;
-------------------------------------------------------------------------------------
---------------------------VARIABLES DE SISTEMA--------------------------------------
--devuelve version completa e informacion de nivel de servicio
print 'Version: '+ @@version;

--devuelve el lenguaje del servidor
print 'Lenguaje: '+ @@language;

-- nombre del servidor
print 'Servidor: ' + @@servername;

-- devuelve la cantidad de conexiones de usuarios
print 'Conexiones Usuario: '+ str(@@connections);

-- maximas conexiones permitidas a la BD
print 'Conexiones maximas: '+str(@@max_connections);

-- Tiempo en segundos de actividad de la base
print 'Tiempo en proceso: '+ str(@@cpu_busy)+' segundos';

-- tiempo de inactividad la BD
print 'Tiempo INACTIVO: '+ str(@@idle)+' segundos';

-- transacciones activas
print 'Transacciones activas: '+ str(@@trancount);

--Ultima operacion
SELECT * FROM empleados;
print 'Ultima filas: '+ str(@@rowcount);

--devuelve ultima operacion fetch en un cursor 
print 'Ultimo fetch de un cursor: '+str(@@fetch_status);

--devuelve codigo error de ultima operacion
print 'Error ultima operacion: '+str(@@error);

-- devuelve ultimo valor identity ingresado
CREATE TABLE prueba3(
campo1 int identity(1,1),
campo2 int null
);
INSERT INTO prueba3 values(1000);
print 'Ultimo identity: '+str(@@identity);

-- devuelve el primer dia de la semana
print 'Primer dia de la semana: '+str(@@datefirst);

-- devuelve tiempo de bloqueo en sesion
print 'Bloqueo en milisegundos: '+str(@@lock_timeout);

------------------------------------T-SQL, LOOPS ---------------------------------------------
DECLARE
	@conteo int = 0;
WHILE @conteo <= 10
BEGIN
	print ('Vuelta numero: '+convert(varchar, @conteo));
	SET @conteo +=1;
END;
---

DECLARE
	@conteo int = 0,
	@tabla int = 2;
WHILE @conteo <= 10
BEGIN
	print (str(@tabla) + 'X'+str(@conteo)+ ' = '+ str(@tabla * @conteo));
	SET @conteo +=1;
END;

---

DECLARE
	@conteo int = 1,
	@tabla int = 6;
WHILE @conteo <= 12
BEGIN
	print CONCAT(@tabla, ' X ', @conteo, ' = ', @tabla * @conteo);
	SET @conteo +=1;
END;

---------------------

DECLARE
	@conteo int = 1;
WHILE @conteo <= 12
BEGIN
	print 'Contando..';
	SET @conteo +=1;
	if @conteo = 7 break
END;
print 'El valor ya es: '+str(@conteo);
-----------------------------------------------------------------------------------------
-------------------------------T-SQL, WHILE - CONTINUE-----------------------------------
DECLARE 
	@valor int = 1;
	WHILE @valor <= 10
		BEGIN
			print 'Contando...'
			SET @valor += 1
			IF @valor = 7
				print 'El valor ya es: '+str(@valor);
				continue
		END;
	print 'El valor ya es: '+str(@valor);
------------------------------------------------------------------------------------------
------------------------------------ T-SQL, LOOPS ANIDADOS -------------------------------

DECLARE 
	@valor1 int = 1,
	@valor2 int = 2;
	WHILE @valor1 <= 4
		BEGIN
			print CONCAT('Loop externo: =',@valor1);
			WHILE @valor2 <= 8
				BEGIN
					print CONCAT('Loop anidado: = ', @valor2);
					SET @valor2 += 2;
				END
			SET @valor1 += 1;
		END

-------------------------- MANEJO DE REGISTROS CON BUCLE WHILE---------------------------------
USE Principal;
CREATE OR ALTER PROCEDURE pr_ver_productos
AS
	DECLARE 
		@conteo INT = (SELECT MAX(idproducto) FROM productos);
WHILE @conteo > 0
	BEGIN
		SELECT * FROM productos WHERE idproducto = @conteo;
		SET @conteo -= 1;
	END;

EXEC pr_ver_productos;

----
CREATE OR ALTER PROC pr_descuento
AS 
	DECLARE 
		@id INT
		SELECT @id = min(idproducto) FROM productos
	WHILE @id > 0
		BEGIN
			UPDATE productos
			SET precio_unidad = precio_unidad * 0.9
			WHERE idproducto = @id AND vendidos IS NULL

			SELECT @id = min(idproducto) FROM productos
			WHERE idproducto > @id AND vendidos IS NULL
		END;
		
EXEC pr_descuento;
SELECT * FROM productos;
------------------------------------------------------------------------------------------
------------------------------------- CURSORES -------------------------------------------
DECLARE 
	@descripcion numeric(6,2);
DECLARE
	prod_info CURSOR FOR
	SELECT precio_unidad FROM productos
	OPEN prod_info
	FETCH NEXT FROM prod_info INTO @descripcion
	WHILE @@FETCH_STATUS = 0
		BEGIN
			print @descripcion
			FETCH NEXT FROM prod_info INTO @descripcion
		END
	CLOSE prod_info
	deallocate prod_info

--------------
DECLARE
	@id int,
	@nombre varchar(50),
	@precio numeric(6,2),
	@existencia int,
	@vendidos int;
DECLARE
	cu_productos CURSOR LOCAL STATIC READ_ONLY
	FOR SELECT idproducto, nombre, precio_unidad,
				existencia, vendidos FROM productos;
	OPEN cu_productos;
	FETCH NEXT FROM cu_productos
	INTO @id, @nombre, @precio, @existencia, @vendidos
	WHILE @@FETCH_STATUS = 0
		BEGIN
			PRINT str(@id) + @nombre + str(@precio) + str(@existencia)+
			str(@vendidos);
		FETCH NEXT FROM cu_productos INTO @id, @nombre, @precio, @existencia, @vendidos;
		END;
	CLOSE cu_productos;
	DEALLOCATE cu_productos;

---------------CURSORES - ACTUALIZAR DATOS----------------------------------------------
-- link https://www.mediafire.com/file/m9002iczcm2f4ux/tabla_empleados_3.txt/file
drop table empleados;
CREATE TABLE empleados (
    idempleado INT PRIMARY KEY,
    nombre VARCHAR(100),
    direccion VARCHAR(200),
    telefono VARCHAR(20),
    puesto VARCHAR(50),
    salario DECIMAL(10, 2),
    activo char(2)
);

INSERT INTO empleados (idempleado, nombre, direccion, telefono, puesto, salario, activo)
VALUES
    (1, 'Juan Perez', 'Avenida 123', '1234567890', 'Gerente', 750000.00, 'si'),
    (2, 'Ana Martinez', 'Calle 456', '2345678901', 'Asistente', 550000.00, 'si'),
    (3, 'Carlos Rodriguez', 'Callejon 789', '3456789012', 'Encargado de Operaciones', 600000.00, 'si'),
    (4, 'María González', 'Plaza 101', '4567890123', 'Vendedor', 480000.00, 'si'),
    (5, 'Luisa Sánchez', 'Paseo 202', '5678901234', 'Soporte Técnico', 520000.00, 'si'),
    (6, 'Pedro Ramirez', 'Alameda 303', '6789012345', 'Secretaria', 450000.00, 'si'),
    (7, 'Diego Morales', 'Jardín 404', '7890123456', 'Conserje', 400000.00, 'si'),
    (8, 'Fernanda Cruz', 'Avenida 555', '8901234567', 'Gerente', 780000.00, 'si'),
    (9, 'Sofía López', 'Calle 606', '9012345678', 'Asistente', 580000.00, 'si'),
    (10, 'Andrés Herrera', 'Callejon 707', '0123456789', 'Encargado de Operaciones', 620000.00, 'si'),
    (11, 'Jorge Fernández', 'Plaza 808', '1234567890', 'Vendedor', 510000.00, 'si'),
    (12, 'Mónica Silva', 'Paseo 909', '2345678901', 'Soporte Técnico', 530000.00, 'si'),
    (13, 'Roberto Mendoza', 'Alameda 010', '3456789012', 'Secretaria', 460000.00, 'si'),
    (14, 'Laura Vargas', 'Jardín 111', '4567890123', 'Conserje', 410000.00, 'si'),
    (15, 'Gabriel Reyes', 'Avenida 121', '5678901234', 'Gerente', 800000.00, 'si'),
    (16, 'Carmen Navarro', 'Calle 131', '6789012345', 'Asistente', 600000.00, 'si'),
    (17, 'Ricardo Paredes', 'Callejon 141', '7890123456', 'Encargado de Operaciones', 640000.00, 'si'),
    (18, 'Isabel Ríos', 'Plaza 151', '8901234567', 'Vendedor', 530000.00, 'si'),
    (19, 'Daniel Ortiz', 'Paseo 161', '9012345678', 'Soporte Técnico', 550000.00, 'si'),
    (20, 'Patricia Castro', 'Alameda 171', '0123456789', 'Secretaria', 480000.00, 'si'),
    (21, 'Raúl Medina', 'Avenida 222', '1234567890', 'Vendedor', 500000.00, 'si'),
    (22, 'Camila Torres', 'Calle 333', '2345678901', 'Soporte Técnico', 540000.00, 'si'),
    (23, 'Javier Gómez', 'Callejon 444', '3456789012', 'Secretaria', 470000.00, 'si'),
    (24, 'Lucía Varela', 'Plaza 555', '4567890123', 'Conserje', 420000.00, 'si'),
    (25, 'Eduardo Fuentes', 'Paseo 666', '5678901234', 'Gerente', 820000.00, 'si'),
    (26, 'Valentina Mendoza', 'Alameda 777', '6789012345', 'Asistente', 610000.00, 'si'),
    (27, 'Héctor Soto', 'Jardín 888', '7890123456', 'Encargado de Operaciones', 660000.00, 'si'),
    (28, 'Marcela Paredes', 'Avenida 999', '8901234567', 'Vendedor', 520000.00, 'si'),
    (29, 'Gustavo Ríos', 'Calle 1010', '9012345678', 'Soporte Técnico', 560000.00, 'si'),
    (30, 'Natalia Navarro', 'Callejon 1111', '0123456789', 'Secretaria', 490000.00, 'si'),
    (31, 'Roberto Ortega', 'Plaza 1212', '1234567890', 'Conserje', 430000.00, 'si'),
    (32, 'María Fernández', 'Paseo 1313', '2345678901', 'Gerente', 840000.00, 'si'),
    (33, 'Julián Silva', 'Alameda 1414', '3456789012', 'Asistente', 630000.00, 'si'),
    (34, 'Mariana Vargas', 'Jardín 1515', '4567890123', 'Encargado de Operaciones', 680000.00, 'si'),
    (35, 'Santiago López', 'Avenida 1616', '5678901234', 'Vendedor', 540000.00, 'si'),
    (36, 'Isabella Cruz', 'Calle 1717', '6789012345', 'Soporte Técnico', 580000.00, 'si'),
    (37, 'Andrés Mora', 'Callejon 1818', '7890123456', 'Secretaria', 500000.00, 'si'),
    (38, 'Valeria Torres', 'Plaza 1919', '8901234567', 'Conserje', 450000.00, 'si'),
    (39, 'Fernando García', 'Paseo 2020', '9012345678', 'Gerente', 860000.00, 'si'),
    (40, 'Carolina Morales', 'Alameda 2121', '0123456789', 'Asistente', 640000.00, 'si');

SELECT * FROM empleados;

-- cursor de aumento de salarios un porcentaje
DECLARE 
	@idempleado INT,
	@nuevosal NUMERIC(10,2)
DECLARE
	cu_salarios CURSOR FOR
	SELECT idempleado, salario FROM empleados
	WHERE puesto = 'Secretaria'
OPEN cu_salarios
FETCH NEXT FROM cu_salarios INTO @idempleado, @nuevosal
WHILE @@FETCH_STATUS = 0
	BEGIN
		SET @nuevosal = @nuevosal * 1.10;
		UPDATE empleados SET salario = @nuevosal
		WHERE CURRENT OF cu_salarios;
		FETCH NEXT FROM cu_salarios INTO @idempleado, @nuevosal;
	END;
CLOSE cu_salarios;
DEALLOCATE cu_salarios;




SELECT * FROM empleados WHERE puesto = 'Secretaria'
----------------------------------------------------------
-- esto realizarlo en una nueva hoja de consulta para que no quede creado con la session anterior
use Principal;

-- REVISAR LOS SCHEMAS CREADOS
SELECT * FROM SYS.schemas;

CREATE SCHEMA prueba2; --id 7


CREATE TABLE prueba_4(
campo1 int not null
);

DROP TABLE prueba_4;

--------------------------------------------------------------------------------------------------
CREATE LOGIN Usuario_Tsql WITH PASSWORD = 'Serport93', --CREAMOS EL USUARIO
CHECK_EXPIRATION = ON, -- PERMITE CAMBIO DE CLAVE EN EL LOGUEO
CHECK_POLICY = ON; -- APLICA LA POLITICA DE MAYUSCULAS Y MINUSCULAS Y CARACTERES ESPECIALES


CREATE USER Usuario_Tsql FOR LOGIN Usuario_Tsql -- ASOCIANDO EL USUARIO A LA SESSION
WITH DEFAULT_SCHEMA = prueba2; -- APLICANDOLE UN ESQUEMA POR DEFECTO


-- CONCEDE PERMISOS AL SCHEMA DBO al Usuario
GRANT SELECT ON SCHEMA::dbo TO Usuario_Tsql; 

-- Garantiza crear tabla en el Schema dbo
GRANT CREATE TABLE TO Usuario_Tsql AS dbo; 


-- si lo necesitas para todo el schema DBO 
GRANT INSERT, UPDATE, DELETE ON SCHEMA::dbo TO Usuario_Tsql;  

-- solo para la tabla creada 
GRANT INSERT, UPDATE, DELETE ON dbo.prueba6 TO Usuario_Tsql;  

-- REVOCAR ROLES
revoke insert on dbo.prueba6 to Usuario_Tsql;  
REVOKE INSERT, UPDATE, DELETE ON SCHEMA::dbo TO Usuario_Tsql; 

-------------------------------------------------------------------------------------
----------------------------JOBS EN SQL SERVER ------------------------------------------
-- UNIDAD DE TRABAJO AUTOMATICA PARA EJECUTAR A EVENTOS O EN HORARIO ESPECIFICO
-- AUTOMATIZACION Y ES EL            SQL_SERVER_AGENT
-- SIRVE PARA COPIAS DE SEGURIDAD Y RESTAURACION 
-- REINDEXACION Y MANTENIMIENTO DE INDICES
-- EJECUTAR UN SCRIPTS
-- GENERAR INFORMES Y NOTIFICACIONES EN HORARIO ESPECIFICO
GRANT INSERT  ON dbo.control TO Usuario_Tsql;  
GRANT INSERT ON SCHEMA::dbo TO Usuario_Tsql;


SELECT * FROM dbo.control;



INSERT INTO control values(suser_name(),getdate(),'Soy un registro de Jobs');

delete from control where fecha = '2025-11-29';

GRANT SELECT, INSERT, UPDATE, DELETE ON SCHEMA::dbo TO Usuario_Tsql;
GRANT EXECUTE TO Usuario_Tsql;

----------------------------------------------------------------------------------------
---------------------------------BACKUPS DE LA BASE --------------------------
BACKUP DATABASE Prueba2
TO DISK = '/var/opt/mssql/backups/Prueba2.bak'

-------------------------------------------------------------------------------
------------------------------PARTITION BY-------------------------------------
--link https://www.mediafire.com/file/kwft7pzo2e275q7/TABLA_EMPLEADOS.sql/file
drop table Empleados;

CREATE TABLE empleados (
    idEmpleado INT PRIMARY KEY,
    nombre VARCHAR(100),
    puesto VARCHAR(100),
    idDepartamento INT,
    salario DECIMAL(10, 2)
);
-- Insertar filas en la tabla empleados
INSERT INTO empleados (idEmpleado, nombre, puesto, idDepartamento, salario) VALUES
(1, 'Juan Pérez', 'Gerente', 1, 5000.00),
(2, 'María López', 'Analista', 2, 3500.00),
(3, 'Pedro Martinez', 'Desarrollador', 1, 4000.00),
(4, 'Ana García', 'Diseñador', 3, 3800.00),
(5, 'Carlos Ruiz', 'Contador', 2, 4500.00),
(6, 'Sofía Hernandez', 'Analista', 1, 3800.00),
(7, 'Javier Ramos', 'Gerente de Proyectos', 3, 5500.00),
(8, 'Luisa Medina', 'Desarrollador', 2, 4200.00),
(9, 'Miguel Sánchez', 'Analista', 1, 3800.00),
(10, 'Elena Rodríguez', 'Diseñador', 3, 4000.00),
(11, 'Diego Pérez', 'Contador', 2, 4700.00),
(12, 'Fernanda Torres', 'Gerente de Recursos Humanos', 4, 6000.00),
(13, 'Gabriel García', 'Analista', 1, 3800.00),
(14, 'Adriana Jiménez', 'Desarrollador', 2, 4100.00),
(15, 'Ricardo Gómez', 'Diseñador', 3, 3900.00),
(16, 'Camila Reyes', 'Analista', 1, 3700.00),
(17, 'Roberto Morales', 'Contador', 2, 4800.00),
(18, 'Daniela Cruz', 'Gerente de Marketing', 5, 5800.00),
(19, 'Mario Vargas', 'Analista', 1, 3600.00),
(20, 'Natalia Peralta', 'Desarrollador', 2, 4300.00),
(21, 'Luis González', 'Diseñador', 3, 3800.00),
(22, 'Valeria Ramírez', 'Analista', 1, 3800.00),
(23, 'Arturo Díaz', 'Contador', 2, 4600.00),
(24, 'Paula Castro', 'Gerente de Ventas', 6, 5700.00),
(25, 'Raul Soto', 'Analista', 1, 3800.00),
(26, 'Karla Morales', 'Desarrollador', 2, 4200.00),
(27, 'Diego Ríos', 'Diseñador', 3, 3800.00),
(28, 'Erika Guzmán', 'Analista', 1, 3900.00),
(29, 'Hugo Martínez', 'Contador', 2, 4900.00),
(30, 'Marina Ortiz', 'Gerente de Operaciones', 7, 6000.00),
(31, 'Andrés Gutiérrez', 'Analista', 1, 3800.00),
(32, 'Sara Ramírez', 'Desarrollador', 2, 4400.00),
(33, 'Alexa Díaz', 'Diseñador', 3, 3700.00),
(34, 'Jorge Castro', 'Analista', 1, 3800.00),
(35, 'Ana Belén Ruiz', 'Contador', 2, 5000.00),
(36, 'David López', 'Gerente de Proyectos', 3, 5600.00),
(37, 'Laura Pérez', 'Analista', 1, 3800.00),
(38, 'Julio Hernández', 'Desarrollador', 2, 4300.00),
(39, 'Carolina Martín', 'Diseñador', 3, 3800.00),
(40, 'Francisco Reyes', 'Analista', 1, 3800.00),
(41, 'Gloria Torres', 'Contador', 2, 4700.00),
(42, 'Cristian Sánchez', 'Gerente de Recursos Humanos', 4, 5900.00),
(43, 'Ana Paula González', 'Analista', 1, 3800.00),
(44, 'Martín Jiménez', 'Desarrollador', 2, 4100.00),
(45, 'Verónica García', 'Diseñador', 3, 3900.00),
(46, 'Rosa Méndez', 'Analista', 1, 3700.00),
(47, 'Manuel Gómez', 'Contador', 2, 4800.00),
(48, 'Patricia Flores', 'Gerente de Marketing', 5, 5900.00),
(49, 'José Vásquez', 'Analista', 1, 3600.00),
(50, 'Isabel Mendoza', 'Desarrollador', 2, 4200.00);

SELECT * FROM empleados;


-- esto es para determinar el salario promedio por departamento
SELECT idEmpleado, nombre, puesto, idDepartamento, salario, AVG(salario)
OVER(PARTITION BY idDepartamento) AS "Salario promedio Dep."
FROM empleados;

-- - esto es para determinar el salario total por puesto
SELECT idEmpleado, nombre, puesto, idDepartamento, salario, SUM(salario)
OVER(PARTITION BY puesto) AS "Salario total por puesto."
FROM empleados;


SELECT idEmpleado, nombre, puesto, idDepartamento, salario,
ROUND(100 * salario / sum(salario) over(partition by idDepartamento),2)
AS 'Porcentaje de salario total' FROM empleados;

--------------------------USO DE LA CLAUSULA WITH  ------------------------------------------
-- sirve como tabla virtual para consultar lo solocitado abajo
SELECT * FROM empleados;


WITH EmpleadosCTE as(
select idEmpleado, nombre, puesto, idDepartamento, salario 
FROM empleados
)
SELECT * FROM EmpleadosCTE;
---

with rankin_empleados as (
select idEmpleado, nombre, puesto, idDepartamento, salario,
rank() over(order by salario desc) as Rango
FROM empleados)
select * from rankin_empleados where Rango <= 5 
order by Rango
-----------------------------------------------------------------------------------
-----------------------CROSS JOIN----------------------
--LINK https://www.mediafire.com/file/s1wx4cum56oqou4/PRODUCTOS_EMPAQUES.sql/file

DROP TABLE productos;
CREATE TABLE productos (
    id_producto INT PRIMARY KEY,
    nombre VARCHAR(100),
    descripcion TEXT,
    precio DECIMAL(10, 2),
    stock INT
);

CREATE TABLE Empaques (
    id_empaque INT PRIMARY KEY,
    tamanio_empaque VARCHAR(50),
    descripcion VARCHAR(100),
    peso INT,
    id_producto INT,
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
);

INSERT INTO Productos (id_producto, nombre, descripcion, precio, stock)
VALUES 
(1, 'Corn Flakes', 'Cereal de maíz crujiente y delicioso', 3.99, 100),
(2, 'Choco Krispis', 'Cereal de arroz inflado con sabor a chocolate', 4.49, 80),
(3, 'Froot Loops', 'Cereal de maíz con sabor a frutas', 3.79, 120),
(4, 'Lucky Charms', 'Cereal de maíz con malvaviscos de colores', 4.99, 90),
(5, 'Cinnamon Toast Crunch', 'Cereal de trigo y canela', 4.29, 110),
(6, 'Rice Krispies', 'Cereal de arroz inflado', 3.49, 150);


INSERT INTO Empaques (id_empaque, tamanio_empaque, descripcion, peso,id_producto)
VALUES 
(1, 'Pequeño', 'Caja de 1 libra', 350, 1),
(2, 'Grande', 'Caja de 3 libras', 750, 1), 
(3, 'Mediano', 'Caja de 2 libras', 550, 2);

USE Principal;

SELECT * FROM productos;
SELECT * FROM Empaques;

SELECT productos.nombre,
		Empaques.descripcion,
		productos.precio * Empaques.peso as Precio
FROM productos
CROSS JOIN Empaques
ORDER BY nombre;

--------------------------BEGIN TRANSACTION, COMMIT - ROLLBACK --------------------

BEGIN TRANSACTION;
UPDATE empleados SET salario = salario * 1.5;
IF (SELECT AVG(salario) FROM empleados) >= 10000
BEGIN
	ROLLBACK TRANSACTION;
	PRINT 'Ejecución revertida, promedio de \
	salarios no cumple requerimiento';
END;
ELSE
	BEGIN
		COMMIT TRANSACTION;
		PRINT 'Salarios actualizados correctamente';
	END

SELECT * FROM empleados;

SELECT * FROM clientes;
SELECT * FROM ORDENES;
SELECT * FROM ventas;
select * from empleados;

EXEC sp_help empleados;
ALTER TABLE empleados DROP CONSTRAINT PK__empleado__5295297C8DA3045F;

INSERT INTO ordenes VALUES(41,1,'2023-07-20',1);
INSERT INTO empleados VALUES (1,'Juan Pérez','Gerente',3,7500.00);

EXEC sp_ventas_clientes;

UPDATE empleados SET idDepartamento = 1 WHERE idDepartamento = 7;

UPDATE empleados SET  nombre = 'Juan Pérez', puesto = 'Gerente', salario = 7500.00 WHERE idEmpleado = 30;


SELECT 
    c.idcliente,
    c.nombre + ' ' + c.apellido AS cliente,
    o.fecha_orden,
    e.nombre AS vendedor,
    e.puesto,
    e.salario,
    p.id_producto,
    p.nombre AS producto,
    CAST(p.descripcion AS VARCHAR(MAX)) AS descripcion,
    p.precio,
    p.stock
FROM clientes c
INNER JOIN ordenes o ON c.idcliente = o.idcliente
INNER JOIN empleados e ON o.id_vendedor = e.idEmpleado
INNER JOIN productos p ON e.idDepartamento = p.id_producto
GROUP BY
    c.idcliente, c.nombre, c.apellido, o.fecha_orden,
    e.nombre, e.puesto, e.salario, e.idDepartamento,
    p.id_producto, p.nombre,
    CAST(p.descripcion AS VARCHAR(MAX)),
    p.precio,
    p.stock
ORDER BY c.idcliente;

------------------------------ CREAR BACKUP ----------------------------
------------------------------------------------------------------------
BACKUP DATABASE Principal
TO DISK = 'C:\backup_SQL\Principal20251130.bak'
WITH NO_COMPRESSION, NAME='Principal1'

----------------------
declare @fecha char(12)
declare @path varchar(100)
declare @name varchar(20)

--print convert(char(5),getdate(),108)
set @fecha = convert(char(8),getdate(),112) + replace(convert(char(5),getdate(),108),':','')
set @path = 'C:\backup_SQL\CentroMedico'+@fecha+'.bak'
set @name = 'CentroMedico'+@fecha


BACKUP DATABASE CentroMedico
TO DISK = @path
WITH NO_COMPRESSION, NAME=@name











