USE FerrePriceDB;
GO
SET XACT_ABORT ON;
BEGIN TRANSACTION;
INSERT INTO dbo.Sucursales (IdFerreteria, Nombre)
SELECT f.IdFerreteria, N'Sucursal principal'
FROM dbo.Ferreterias f
WHERE f.Nombre IN (N'Ferretería Demo Norte', N'Ferretería Demo Central')
AND NOT EXISTS (SELECT 1 FROM dbo.Sucursales s WHERE s.IdFerreteria=f.IdFerreteria AND s.Nombre=N'Sucursal principal');

INSERT INTO dbo.Precios (IdSucursal, IdProducto, Precio)
SELECT s.IdSucursal, p.IdProducto, v.Precio
FROM (VALUES
(N'Ferretería Demo Norte',N'TAL-001',4250.00),
(N'Ferretería Demo Central',N'TAL-001',4590.00),
(N'Ferretería Demo Norte',N'CEM-001',520.00),
(N'Ferretería Demo Central',N'CEM-001',495.00),
(N'Ferretería Demo Norte',N'PVC-001',210.00),
(N'Ferretería Demo Central',N'PVC-001',195.00)
) v(Ferreteria,Codigo,Precio)
JOIN dbo.Ferreterias f ON f.Nombre=v.Ferreteria
JOIN dbo.Sucursales s ON s.IdFerreteria=f.IdFerreteria AND s.Nombre=N'Sucursal principal'
JOIN dbo.Productos p ON p.Codigo=v.Codigo
WHERE NOT EXISTS (SELECT 1 FROM dbo.Precios o WHERE o.IdSucursal=s.IdSucursal AND o.IdProducto=p.IdProducto);
COMMIT;
GO
SELECT p.Nombre AS Producto,f.Nombre AS Ferreteria,s.Nombre AS Sucursal,o.Precio
FROM dbo.Precios o JOIN dbo.Productos p ON p.IdProducto=o.IdProducto
JOIN dbo.Sucursales s ON s.IdSucursal=o.IdSucursal
JOIN dbo.Ferreterias f ON f.IdFerreteria=s.IdFerreteria
ORDER BY p.Nombre,o.Precio;
GO
