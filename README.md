# CotizaGo DB

Modelo de datos relacional de referencia para CotizaGo. Los scripts SQL Server se conservan como diseño original; la versión activa del MVP utiliza Firestore desde CotizaGo-API (feature/firebase-mvp).

## Modelo lógico activo
```mermaid
erDiagram
 ROLES ||--o{ USUARIOS : asigna
 CATEGORIAS ||--o{ PRODUCTOS : clasifica
 FERRETERIAS ||--o{ SUCURSALES : contiene
 PRODUCTOS ||--o{ PRECIOS : tiene
 SUCURSALES ||--o{ PRECIOS : publica
 USUARIOS ||--o{ COTIZACIONES : crea
 COTIZACIONES ||--|{ PARTIDAS : contiene
 PRODUCTOS ||--o{ PARTIDAS : referencia
 SUCURSALES ||--o{ PARTIDAS : referencia
```

## Firestore
Colecciones: roles, usuarios, usuariosCorreos, categorias, productos, ferreterias, sucursales, precios, cotizaciones y contadores. Las partidas se almacenan dentro de cada cotización. Los precios se almacenan en centavos enteros. Las sucursales pueden tener latitud y longitud. Las relaciones son lógicas, no claves foráneas de Firestore.

## SQL Server
Los scripts numerados 01 a 08 documentan la creación, tablas, relaciones, consultas y datos de prueba del modelo original. No son necesarios para ejecutar el MVP Firebase.

No almacenar credenciales ni exportaciones de usuarios en Git.
