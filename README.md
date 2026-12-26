# FutbolWebApp

Proyecto de prácticas en DataFlex 2026 (aplicación web, estilo Drilldown) conectado a la base de datos MySQL `futbol`.

## Configuración
- Base de datos: MySQL 8, esquema `futbol` (script `futbol.sql`).
- Conexión gestionada (Managed Connection) `futbol` mediante ODBC (MySQL ODBC 26.10 Unicode Driver).
- El archivo `Data/DFConnId.ini` no se sube al repositorio porque contiene la contraseña de la conexión.

## Notas
**Migración de tablas embebidas:** se migraron a MySQL CodeType, CodeMast, WebAppSession, WebAppUser y WebAppServerProps. La tabla DFLastID no se pudo convertir porque no tiene columnas y MySQL exige al menos una (error 4028: *A table must have at least one visible column*).

## Sprint 2 – Navegación
- **From main (Select → Zoom):** desde cada lista se abre la ficha del registro. El *InvokingObject* es la lista (`oList`) de la vista Select: hace `NavigateForward ... Self` y la vista Zoom lo recibe en `OnNavigateForward` (`hoInvokingObject`). Al volver tras guardar, esa lista se refresca.
- **From child (Zoom hijo → Select padre):** la lupa del campo Liga en ZoomEquipo abre SelectLiga y devuelve la liga elegida (igual con Equipo en ZoomJugador y ZoomEntrenador).
- **From parent (Zoom liga → equipos):**
  1. Botón "Ver equipos de esta liga" en ZoomLiga (rama `feature/zoomliga-boton-equipos`). Como liga es padre de equipo en los DD, la navegación es nfFromParent y SelectEquipo se filtra automáticamente.
  2. En la versión final, ZoomLiga es una vista Header/Detail que muestra directamente los equipos de la liga (rama `feature/zoomliga-equipos-detalle`).
- **Undefined (Zoom jugador → Select posiciones):** botón "Ver posiciones" en ZoomJugador. No hay relación directa entre jugador y posición (solo a través de la tabla intermedia `jugadorposicion`), por lo que la navegación es nfUndefined: no se intercambia información y se muestran todas las posiciones.
