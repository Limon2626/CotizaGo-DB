USE FerrePriceDB;
GO
SET XACT_ABORT ON;
BEGIN TRANSACTION;
IF OBJECT_ID('dbo.Sucursales','U') IS NULL
CREATE TABLE dbo.Sucursales (
 IdSucursal INT IDENTITY PRIMARY KEY,
 IdFerreteria INT NOT NULL REFERENCES dbo.Ferreterias(IdFerreteria),
 Nombre NVARCHAR(150) NOT NULL,
 Direccion NVARCHAR(300) NULL,
 Latitud DECIMAL(9,6) NULL CHECK (Latitud BETWEEN -90 AND 90),
 Longitud DECIMAL(9,6) NULL CHECK (Longitud BETWEEN -180 AND 180),
 Activo BIT NOT NULL DEFAULT 1
);
IF OBJECT_ID('dbo.Precios','U') IS NULL
CREATE TABLE dbo.Precios (
 IdPrecio INT IDENTITY PRIMARY KEY,
 IdSucursal INT NOT NULL REFERENCES dbo.Sucursales(IdSucursal),
 IdProducto INT NOT NULL REFERENCES dbo.Productos(IdProducto),
 Precio DECIMAL(18,2) NOT NULL CHECK (Precio > 0),
 FechaActualizacion DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),
 Activo BIT NOT NULL DEFAULT 1,
 CONSTRAINT UQ_Precios_Sucursal_Producto UNIQUE(IdSucursal,IdProducto)
);
IF OBJECT_ID('dbo.Cotizaciones','U') IS NULL
CREATE TABLE dbo.Cotizaciones (
 IdCotizacion INT IDENTITY PRIMARY KEY,
 IdUsuario INT NOT NULL REFERENCES dbo.Usuarios(IdUsuario),
 Fecha DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME()
);
IF OBJECT_ID('dbo.CotizacionDetalles','U') IS NULL
CREATE TABLE dbo.CotizacionDetalles (
 IdDetalle INT IDENTITY PRIMARY KEY,
 IdCotizacion INT NOT NULL REFERENCES dbo.Cotizaciones(IdCotizacion),
 IdProducto INT NOT NULL REFERENCES dbo.Productos(IdProducto),
 IdSucursal INT NOT NULL REFERENCES dbo.Sucursales(IdSucursal),
 Cantidad INT NOT NULL CHECK (Cantidad BETWEEN 1 AND 100000),
 PrecioUnitario DECIMAL(18,2) NOT NULL CHECK (PrecioUnitario > 0)
);
COMMIT;
GO
