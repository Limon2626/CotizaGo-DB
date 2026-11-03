
/* ============================================================
   PROYECTO: COTIZAGO
   ARCHIVO: 02_CrearTablas.sql
   DESCRIPCIÓN: Creación de las tablas principales.
   ============================================================ */

USE FerrePriceDB;
GO

-- ROLES
IF OBJECT_ID(N'dbo.Roles', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Roles
    (
        IdRol INT IDENTITY(1,1) PRIMARY KEY,
        Nombre NVARCHAR(50) NOT NULL,
        Descripcion NVARCHAR(200) NULL,
        Activo BIT NOT NULL DEFAULT 1,

        CONSTRAINT UQ_Roles_Nombre UNIQUE (Nombre)
    );
END
GO

-- USUARIOS
IF OBJECT_ID(N'dbo.Usuarios', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Usuarios
    (
        IdUsuario INT IDENTITY(1,1) PRIMARY KEY,
        IdRol INT NOT NULL,
        Nombre NVARCHAR(100) NOT NULL,
        Apellido NVARCHAR(100) NOT NULL,
        Correo NVARCHAR(150) NOT NULL,
        PasswordHash NVARCHAR(500) NOT NULL,
        Telefono NVARCHAR(25) NULL,
        FechaRegistro DATETIME2 NOT NULL
            DEFAULT SYSDATETIME(),
        Activo BIT NOT NULL DEFAULT 1,

        CONSTRAINT UQ_Usuarios_Correo UNIQUE (Correo)
    );
END
GO

-- FERRETERÍAS
IF OBJECT_ID(N'dbo.Ferreterias', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Ferreterias
    (
        IdFerreteria INT IDENTITY(1,1) PRIMARY KEY,
        Nombre NVARCHAR(150) NOT NULL,
        RNC NVARCHAR(20) NULL,
        Telefono NVARCHAR(25) NULL,
        Correo NVARCHAR(150) NULL,
        SitioWeb NVARCHAR(300) NULL,
        LogoUrl NVARCHAR(500) NULL,
        FechaRegistro DATETIME2 NOT NULL
            DEFAULT SYSDATETIME(),
        Activo BIT NOT NULL DEFAULT 1
    );
END
GO

-- CATEGORÍAS
IF OBJECT_ID(N'dbo.Categorias', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Categorias
    (
        IdCategoria INT IDENTITY(1,1) PRIMARY KEY,
        Nombre NVARCHAR(100) NOT NULL,
        Descripcion NVARCHAR(300) NULL,
        Activo BIT NOT NULL DEFAULT 1,
        FechaCreacion DATETIME2 NOT NULL
            DEFAULT SYSDATETIME(),

        CONSTRAINT UQ_Categorias_Nombre UNIQUE (Nombre)
    );
END
GO

-- PRODUCTOS
IF OBJECT_ID(N'dbo.Productos', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Productos
    (
        IdProducto INT IDENTITY(1,1) PRIMARY KEY,
        IdCategoria INT NOT NULL,
        Nombre NVARCHAR(150) NOT NULL,
        Descripcion NVARCHAR(500) NULL,
        Codigo NVARCHAR(50) NULL,
        ImagenUrl NVARCHAR(500) NULL,
        Activo BIT NOT NULL DEFAULT 1,
        FechaCreacion DATETIME2 NOT NULL
            DEFAULT SYSDATETIME()
    );
END
GO

PRINT 'Verificación de tablas finalizada.';
GO
