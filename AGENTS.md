# AGENTS.md

## Reglas obligatorias

- **No conectarse a ninguna base de datos** ni ejecutar consultas SQL.
- **No salir del directorio raíz** del repositorio.
- **Sugerir todo cambio antes de aplicarlo** y esperar confirmación.
- No ejecutar scripts de migración (`.py` / `.sql`): abren conexiones y modifican datos.
- No importar los `.py` para inspeccionarlos: muchos conectan al importarse.
- No commitear, pushear ni tocar credenciales sin pedido explícito.

## Proyecto

Migración de datos desde esquemas legacy del SIU/TESIUM (`fiadm`, `fceadm`, `fcjsadm`,
`fauadm`, `fcsadm`, `fcmadm`) hacia el staging `SIU-SIUM` (tablas `mig_*`, `SIUM_*`),
para cargar luego en SIU Guaraní / SGA.

Carpetas numeradas = orden de ejecución (`001.` a `9.`); `z_vistas` y archivos `z.*`
o `*validaciones*` son consultas de verificación.

## Stack y convenciones

- Python 3, `# -*- coding: utf-8 -*-`; dependencias observadas: `pymysql`, `psycopg2`.
- MySQL con `DictCursor`, charset `utf8mb4`. PostgreSQL solo en `8.Actas/mig_actas_examen.py`.
- SQL califica el esquema: `` `SIU-SIUM`.tabla ``.
- Dos estilos: clases (`Migrador*` con `conectar()` y `migrar_todas_*()`) y scripts procedurales.
- Configuración por facultad en dicts (`id`, `schema`, tablas `SIUM_*`, escalas, bandera
  `para_migrar` / `procesar`). Patrón: limpiar tabla por facultad → `INSERT ... SELECT` →
  `commit()`, con `rollback()` en `except pymysql.Error`.
- Los `.py` y `.sql` gemelos deben mantenerse alineados.

### Facultades

| Esquema | id |
|---|---|
| `fiadm` | 1 |
| `fceadm` | 5 |
| `fcjsadm` | 3 |
| `fauadm` | 2 |
| `fcsadm` | 4 |
| `fcmadm` | 14 |

Inconsistencia conocida: `1.Persona/mig_personas_desde_mig_alumnos.py` tiene `fcjsadm: 2`
y `fauadm: 3` invertidos. No corregir sin confirmación.

### Tratamiento especial FI (solo FI)

El proceso de planes nuevos/vinculados (`mig_alumnos_FI_nuevo`, actas FI,
equivalencias FI y personas adicionales FI) es **exclusivo de `idfacultad = 1`**.
No aplicar a otras facultades. Estado, reglas y pendientes:
`8.Actas/FI_planes_nuevos/HANDOFF.md`.

## Pendientes críticos para la próxima corrida

- **Numeración de actas:** mantener los valores iniciales estáticos actuales, pero
  antes de numerar verificar en PostgreSQL `negocio.sga_actas`:
  - máximo número con `origen = 'R'` para cursada/promoción;
  - máximo número con `origen = 'E'` para examen.
  Si el valor estático es menor o igual al máximo existente, abortar y revisar la
  constante. Si PostgreSQL no responde, abortar antes de escribir. Queda pendiente
  definir si la verificación se aplica también a los scripts FI (`2`, `3`, `3c`).
- **FI plan 322:** `propuesta` ya tiene `plan_siu = 322`
  (`id_plan = 16`, `idcarrera = 2`, `carrera_siu = 31`, 51 actividades) en
  reemplazo de 312. Antes de regenerar FI, verificar que
  `SIU-SIUM.mig_alumnos_para_SIU` no tenga filas FI con
  `plan_version_actual = 312`. Si las tiene, regenerarlo desde `5.Matriculas`;
  de lo contrario no cruzan con `mig_fi_alumnos_clasificacion.plan_nuevo = 322`
  y se pierden alumnos/actas. Controles en
  `8.Actas/FI_planes_nuevos/6.verificaciones_FI.sql`; regenerar también
  equivalencias y CSV.

## Flujo de trabajo

1. Leer el script afectado y sus verificaciones/validaciones relacionadas.
2. Proponer el cambio y su impacto; esperar aprobación.
3. Editar solo dentro del repo.
4. Validar sin ejecutar la migración: `python -m py_compile <archivo.py>`.
5. No hay tests ni linter; las validaciones son SQL manuales.
