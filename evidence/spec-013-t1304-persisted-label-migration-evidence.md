# Evidencia T-1304 — Migración de nombres ficticios persistidos

## Inventario y alcance

La inspección de MongoDB encontró ocho marcas visibles pendientes, todas en `Tour_Packages.name` y pertenecientes a registros con `dataOrigin: simulated`. No se encontraron marcas pendientes en turistas, reservas ni actividades. Usuarios, personal y registros manuales quedaron fuera del alcance.

## Transformación

El generador y el script versionado comparten una tabla determinista de nombres. Se sustituyeron:

- `Paquete simulado incachaca-cultural` → `Incachaca Cultural`.
- `Paquete simulado uyuni-aventura` → `Aventura en Uyuni`.
- `Paquete simulado corani-eco` → `Naturaleza en Laguna Corani`.
- `Paquete simulado tutawallpa-fotografico` → `Circuito Fotográfico en Tuta Wallpa`.
- `Paquete simulado torotoro-aventura` → `Aventura en Toro Toro`.
- `Paquete simulado villa-tunari-eco` → `Naturaleza en Villa Tunari`.
- `Paquete simulado uyuni-cultural` → `Uyuni Cultural`.
- `Paquete simulado villa-tunari-gastronomico` → `Sabores de Villa Tunari`.

Los campos internos `dataOrigin`, `simulationId`, `simulationVersion`, `simulationSeed` y `simulationKey` no fueron eliminados ni presentados como contenido visible. El generador quedó corregido para no reintroducir los nombres anteriores.

## Ejecución y reversibilidad

- `dry-run` inicial: 8 paquetes, 8 nombres, 0 reservas y 0 actividades por modificar.
- Respaldo previo: `.local-backups/spec-013-t1304/visible-labels-before-2026-11-24T19-53-54-932Z.json`, excluido de Git.
- Aplicación: 8 nombres actualizados.
- Segunda ejecución: 0 cambios.
- Consulta transversal final: 0 marcas visibles con `simulad` en nombre, notas, descripción o actividades.

## Integridad

La huella de identificadores, relaciones y metadatos protegidos fue idéntica antes y después:

`a2c72e326506c40b6b7885aab8f8d2bfa79ce8145a893ee92e00df85545ba350`

La comprobación directa de los ocho casos de transformación terminó en `PASS`. La suite Jest dirigida no pudo iniciar su MongoDB temporal por restricción local de conexión; no se atribuyó ese fallo al código y no se ejecutaron builds, reservadas para T-1310.

