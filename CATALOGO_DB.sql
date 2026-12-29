-- Base de datos del catálogo de artículos.
-- Ejecutar completo en SQL Server Management Studio (F5).
-- Si la base o las tablas ya existen, no las borra ni las modifica.

IF DB_ID('CATALOGO_DB') IS NULL
    CREATE DATABASE CATALOGO_DB;
GO

USE CATALOGO_DB;
GO

IF OBJECT_ID('dbo.CATEGORIAS', 'U') IS NULL
    CREATE TABLE dbo.CATEGORIAS (
        Id INT IDENTITY(1,1) PRIMARY KEY,
        Descripcion VARCHAR(50) NOT NULL
    );
GO

IF OBJECT_ID('dbo.MARCAS', 'U') IS NULL
    CREATE TABLE dbo.MARCAS (
        Id INT IDENTITY(1,1) PRIMARY KEY,
        Descripcion VARCHAR(50) NOT NULL
    );
GO

IF OBJECT_ID('dbo.ARTICULOS', 'U') IS NULL
    CREATE TABLE dbo.ARTICULOS (
        Id INT IDENTITY(1,1) PRIMARY KEY,
        Codigo VARCHAR(50) NOT NULL,
        Nombre VARCHAR(50) NOT NULL,
        Descripcion VARCHAR(150) NOT NULL,
        ImagenUrl VARCHAR(1000) NULL,
        Precio MONEY NOT NULL,
        IdCategoria INT NOT NULL REFERENCES dbo.CATEGORIAS(Id),
        IdMarca INT NOT NULL REFERENCES dbo.MARCAS(Id)
    );
GO

-- Datos de ejemplo: solo se cargan si las tres tablas están vacías.
IF NOT EXISTS (SELECT 1 FROM dbo.ARTICULOS)
   AND NOT EXISTS (SELECT 1 FROM dbo.CATEGORIAS)
   AND NOT EXISTS (SELECT 1 FROM dbo.MARCAS)
BEGIN
    INSERT INTO dbo.CATEGORIAS (Descripcion) VALUES ('Celulares'), ('Televisores'), ('Audio');
    INSERT INTO dbo.MARCAS (Descripcion) VALUES ('Samsung'), ('Sony'), ('Motorola');

    INSERT INTO dbo.ARTICULOS (Codigo, Nombre, Descripcion, ImagenUrl, Precio, IdCategoria, IdMarca)
    VALUES
        ('CEL01', 'Galaxy A15', 'Celular de 128 GB', '', 250000, 1, 1),
        ('TV01', 'Bravia 50', 'Televisor 4K de 50 pulgadas', '', 800000, 2, 2),
        ('AUD01', 'Moto Buds', 'Auriculares inalambricos', '', 60000, 3, 3);
END
GO
