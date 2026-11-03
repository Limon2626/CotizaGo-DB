
/* ============================================================
   PROYECTO: COTIZAGO
   ARCHIVO: 05_ConsultasPrueba.sql
   DESCRIPCIÓN: Consultas de validación.
   ============================================================ */

USE FerrePriceDB;
GO

-- 1. Listar las tablas del sistema
SELECT
    TABLE_NAME AS NombreTabla
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;
GO

-- 2. Consultar roles
SELECT * FROM dbo.Roles;
GO

-- 3. Consultar categorías
SELECT * FROM dbo.Categorias;
GO

-- 4. Consultar productos con sus categorías
SELECT
    p.IdProducto,
    p.Nombre AS Producto,
    c.Nombre AS Categoria,
    p.Codigo,
    p.Activo
FROM dbo.Productos p
INNER JOIN dbo.Categorias c
    ON p.IdCategoria = c.IdCategoria
ORDER BY c.Nombre, p.Nombre;
GO

-- 5. Consultar ferreterías
SELECT
    IdFerreteria,
    Nombre,
    Telefono,
    Correo,
    Activo
FROM dbo.Ferreterias;
GO

-- 6. Consultar usuarios con sus roles
SELECT
    u.IdUsuario,
    u.Nombre,
    u.Apellido,
    u.Correo,
    r.Nombre AS Rol
FROM dbo.Usuarios u
INNER JOIN dbo.Roles r
    ON u.IdRol = r.IdRol;
GO

-- 7. Cantidad de productos por categoría
SELECT
    c.Nombre AS Categoria,
    COUNT(p.IdProducto) AS CantidadProductos
FROM dbo.Categorias c
LEFT JOIN dbo.Productos p
    ON p.IdCategoria = c.IdCategoria
GROUP BY c.Nombre
ORDER BY c.Nombre;
GO
