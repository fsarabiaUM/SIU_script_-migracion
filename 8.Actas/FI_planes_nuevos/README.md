# FI - Actas para lectivo 37

Proceso para la Facultad de Ingenieria. Solo procesa `idfacultad = 1` y el
**lectivo 37 completo**, no solo los planes nuevos.

**Este tratamiento es exclusivo de FI. No aplicar a otras facultades.**

No modifica archivos ni tablas originales. Todo se escribe en tablas nuevas
`*_FI_nuevo` dentro de `SIU-SIUM`.

Estado de la ultima corrida y pendientes: `HANDOFF.md`.

**Cierre 2026-11-18:** actas/alumnos/equivalencias/personas documentados en
`HANDOFF.md`. Calendario FI 2026: `4.Calendario_Academico/HANDOFF_FI_2026.md`.

**Reparacion 2026-11-19:** corregido el libro+folio repetido con `3c` (40 actas
/ 529 filas movidas; libros 12 -> 52). Detalle en `HANDOFF.md`.

## Universo

- Lectivo 37 FI: 1.656 documentos.
- Con plan/carrera en `SIU-SIUM.propuesta`: **1.627**.
- Excluidos: 17 TDS (`plan 10/3`) y 12 con `0/0`, porque no estan en
  `propuesta`.
- Los 6 alumnos con carrera vieja de otra facultad se incorporan solo por su
  **carrera FI nueva**; la carrera vieja no se procesa.

| Grupo | Alumnos | Plan | Regla |
|---|---:|---|---|
| `ya_migrado_fi` vinculados | 1.387 | Plan viejo cargado en `mig_alumnos`/Guarani | Solo lectivo 37 |
| `nuevo` no cargados | 240 | Plan de la inscripcion | Corte solo si el plan es nuevo |
| **Total** | **1.627** | | |

De los 240 `nuevo`:
- 162 usan plan nuevo 322/313/318.
- 78 usan plan viejo.
- 55 filas de `mig_alumnos` se construyen desde `mig_alumnos_para_SIU` con el
  plan viejo y quedan `_revisar='S'`.

## Reglas

- **Vinculados** (`vinculo` viejo = `vinculo` nuevo): se usa el plan viejo
  cargado en `mig_alumnos`/Guarani. El plan nuevo de inscripcion no se usa para
  actas. **No vinculados**: se usa el plan de la inscripcion.
- Si la materia no existe en el plan usado, no se genera el acta. No hay
  fallback al plan nuevo para vinculados ni al plan viejo para no vinculados.
- **No vinculados** (dos carreras distintas): se incorpora la carrera nueva con
  su plan; la carrera vieja queda intacta y no se duplican sus actas.
- **Plan viejo:** solo `Cal_Lec_ID_Ex = 37` / `IDLectivo = 37`; sin corte por
  fecha.
- **Plan nuevo:** `fecha <= 2026-08-31`, `fecha < fecha_cambio` y fecha 2026 o
  lectivo 37.
- **No se migra** nada que no exista en `propuesta`.
- **Numeracion:** `2` asigna `nro_acta` de examen por grupo desde `637132`;
  `3` asigna `nro_acta` de cursada por grupo desde `617717`. No deben quedar
  actas con `nro_acta = '0'`.
- **Libro+folio:** un mismo `nro_libro + _folio` no puede tener mas de un acta.
  `3c` repara los casos moviendo actas completas a libros nuevos.

## Archivos y orden

0. `0b.backup_tablas_FI.sql` (opcional)
1. `0.crear_tablas_FI.sql`
2. `1b.clasificar_alumnos_FI.py --idfacultad 1`
3. `mig_alumnos_FI_nuevo.sql`
4. `2.mig_actas_examen_FI.py`
5. `3.mig_acta_cursada_promocion_FI.py`
6. `3b.set_comisiones_FI.sql`
7. `3c.numerar_actas_FI.py` (opcional; repara tablas ya generadas: numera
   `nro_acta='0'`, respalda las tablas y desambigua actas con el mismo
   libro+folio)
8. `4.mig_actas_examen_detalle_FI.sql`
9. `5.mig_libros_de_actas_FI.sql`
10. `5b.resolver_colisiones_libros_FI.py`
11. `6.verificaciones_FI.sql`
12. `7.exportar_FI.py`

`1.cargar_cambio_plan_FI.sql` ya no se usa: el clasificador toma la fecha de
`SIUM_fiadm_inscripcion`.

## Volumen generado

- `mig_alumnos_FI_nuevo`: **1.627** (1.465 plan viejo / 162 plan nuevo)
- `mig_actas_examen_FI_nuevo`: **3.995**
- `mig_actas_examen_detalle_FI_nuevo`: **3.995**
- `mig_acta_cursada_promocion_FI_nuevo`: **4.421**
- `mig_libros_de_actas_FI_nuevo`: **52** (12 base + 40 generados por la
  reparacion libro+folio del 2026-11-19)

## Verificacion

- Examen: **3.995/3.995** coincide con `mig_alumnos_FI_nuevo`; 0 diferencias.
- Cursada: **4.421/4.421** coincide; 0 diferencias.
- `ya_migrado_fi`: 3.652 examen / 3.856 cursada, todas en plan viejo.
- `nuevo`: 226 examen / 403 cursada en plan nuevo; 117 / 162 en plan viejo.
- 0 actas viejas asociadas a alumnos de plan nuevo.
- Detalle: 3.995/3.995 coincide con examen.
- 0 actas con `nro_acta = '0'`.
- 0 documentos sin alumno.
- 0 actas de otra carrera.
- 0 planes fuera de `propuesta`.
- 0 filas FI con `plan_version = 312`: `mig_alumnos_para_SIU`,
  `mig_alumnos_FI_nuevo` y actas. Si `mig_alumnos_para_SIU` conserva 312, esos
  alumnos no cruzan con el plan 322 y se pierden alumnos/actas; regenerarlo
  antes de FI.
- 0 alumnos clasificados sin fila en `mig_alumnos_FI_nuevo`. Controles al final
  de `6.verificaciones_FI.sql`.
- 0 actas del plan 10/3 TDS.
- 0 posteriores al corte en planes nuevos.
- 0 de plan viejo fuera de lectivo 37.
- 0 cursadas con comision `-100`.
- Libros con colisiones resueltas: `185 FI 001`, `193 FI 001`, `195 FI 001`,
  `198 FI 002`.
- Libro+folio: **0** grupos con mas de 1 acta (reparado 2026-11-19); **0** actas
  repartidas en mas de un libro.
- Equivalencias FI y personas adicionales: ver `HANDOFF.md` y
  `9.Equivalencias/`.

## Notas

- PostgreSQL se usa solo para lectura (`vw_alumnos`, `sga_libros_actas`).
- `fiadm.lectivo`, `fiadm.geografica` y `fiadm.facultad` se consultan solo con
  `SELECT`.
- Los archivos originales de `8.Actas` y `001.PREPARAR_BD_NUEVA` no se tocan.
