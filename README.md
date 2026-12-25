# FutbolWebApp

Proyecto de prácticas en DataFlex 2026 (aplicación web, estilo Drilldown) conectado a la base de datos MySQL `futbol`.

## Configuración
- Base de datos: MySQL 8, esquema `futbol` (script `futbol.sql`).
- Conexión gestionada (Managed Connection) `futbol` mediante ODBC (MySQL ODBC 26.10 Unicode Driver).
- El archivo `Data/DFConnId.ini` no se sube al repositorio porque contiene la contraseña de la conexión.

## Notas
**Migración de tablas embebidas:** se migraron a MySQL CodeType, CodeMast, WebAppSession, WebAppUser y WebAppServerProps. La tabla DFLastID no se pudo convertir porque no tiene columnas y MySQL exige al menos una (error 4028: *A table must have at least one visible column*).
