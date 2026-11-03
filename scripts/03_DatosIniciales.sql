
/* ============================================================
   PROYECTO: COTIZAGO
   ARCHIVO: 04_DatosIniciales.sql
   DESCRIPCIÓN: Datos iniciales para pruebas.
   ============================================================ */

USE FerrePriceDB;
GO

-- ROLES
INSERT INTO dbo.Roles (Nombre, Descripcion)
SELECT v.Nombre, v.Descripcion
FROM (VALUES
    (N'Administrador', N'Administración del sistema'),
    (N'Cliente', N'Usuario que compara productos'),
    (N'Ferreteria', N'Gestión de ferretería')
) AS v(Nombre, Descripcion)
WHERE NOT EXISTS (
    SELECT 1
    FROM dbo.Roles r
    WHERE r.Nombre = v.Nombre
);
GO

-- CATEGORÍAS
INSERT INTO dbo.Categorias (Nombre, Descripcion)
SELECT v.Nombre, v.Descripcion
FROM (VALUES
    (N'Herramientas eléctricas', N'Taladros y sierras'),
    (N'Materiales de construcción', N'Cemento y bloques'),
    (N'Plomería', N'Tubos y accesorios'),
    (N'Electricidad', N'Cables e interruptores'),
    (N'Pinturas', N'Pinturas y accesorios')
) AS v(Nombre, Descripcion)
WHERE NOT EXISTS (
    SELECT 1
    FROM dbo.Categorias c
    WHERE c.Nombre = v.Nombre
);
GO

-- FERRETERÍAS FICTICIAS PARA PRUEBAS
INSERT INTO dbo.Ferreterias (Nombre, Telefono)
SELECT v.Nombre, v.Telefono
FROM (VALUES
    (N'Ferretería Demo Norte', N'809-000-0001'),
    (N'Ferretería Demo Central', N'809-000-0002')
) AS v(Nombre, Telefono)
WHERE NOT EXISTS (
    SELECT 1
    FROM dbo.Ferreterias f
    WHERE f.Nombre = v.Nombre
);
GO

-- PRODUCTOS
INSERT INTO dbo.Productos
    (IdCategoria, Nombre, Descripcion, Codigo)
SELECT
    c.IdCategoria,
    v.Nombre,
    v.Descripcion,
    v.Codigo
FROM (VALUES
    (N'Herramientas eléctricas',
     N'Taladro inalámbrico',
     N'Taladro recargable 20V',
     N'TAL-001'),

    (N'Materiales de construcción',
     N'Cemento gris',
     N'Saco de cemento 42.5 kg',
     N'CEM-001'),

    (N'Plomería',
     N'Tubo PVC',
     N'Tubo PVC de media pulgada',
     N'PVC-001')
) AS v(Categoria, Nombre, Descripcion, Codigo)
INNER JOIN dbo.Categorias c
    ON c.Nombre = v.Categoria
WHERE NOT EXISTS (
    SELECT 1
    FROM dbo.Productos p
    WHERE p.Codigo = v.Codigo
);
GO

PRINT 'Datos iniciales verificados.';
GO
