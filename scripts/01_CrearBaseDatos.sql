
/* ============================================================
   PROYECTO: COTIZAGO
   ARCHIVO: 01_CrearBaseDatos.sql
   MOTOR: Microsoft SQL Server

   DESCRIPCIÓN:
   Creación de la base de datos para el sistema web
   de comparación de precios y cotización de productos
   de ferretería.

   Base de datos: FerrePriceDB
   ============================================================ */

USE master;
GO

-- Crear la base de datos si todavía no existe
IF DB_ID(N'FerrePriceDB') IS NULL
BEGIN
    CREATE DATABASE FerrePriceDB;
    PRINT 'Base de datos FerrePriceDB creada correctamente.';
END
ELSE
BEGIN
    PRINT 'La base de datos FerrePriceDB ya existe.';
END
GO

-- Seleccionar la base de datos
USE FerrePriceDB;
GO

-- Verificar que la base de datos existe
SELECT
    name AS NombreBaseDatos,
    state_desc AS Estado,
    create_date AS FechaCreacion
FROM sys.databases
WHERE name = N'FerrePriceDB';
GO
