# Proceso de actas

Genera actas de examen y de cursada/promoción, asigna sus números y crea los libros
de actas en `SIU-SIUM`.

## Archivos

- `8.Actas/mig_actas_examen.py`: actas de examen.
- `8.Actas/2.mig_acta_cursada_promocion.py`: actas de cursada y promoción.
- `8.Actas/9.mig_libros_de_actas.sql`: libros de actas.

## Actas de examen

- Se insertan con `nro_acta = '0'` y
  `nro_libro = <libro legacy>_<acrónimo facultad>`.
- `asignar_numeros_acta()` numera por grupo
  `(anio_academico, fecha, _geo_id, actividad_codigo, _libro)`.
- Cada grupo recibe un número consecutivo desde un valor inicial por facultad.
- Los valores iniciales se mantienen **estáticos**. Antes de asignar se debe
  verificar el máximo existente en `negocio.sga_actas` con `origen = 'E'`
  (verificación pendiente de implementar); si el valor estático es menor o igual
  al máximo, abortar.
- Antes de asignar, verifica en PostgreSQL que el número no exista en
  `negocio.sga_libros_actas`; si existe, lo salta.
- Carga globalmente los `nro_libro` existentes en `negocio.sga_libros_actas` y
  verifica el `nro_libro` textual final.
- Si el libro ya existe, incrementa el sufijo (`001`, `002`, etc.) hasta encontrar
  uno libre.
- Si PostgreSQL no responde, el proceso se detiene y no asigna números.
- Si un mismo `nro_libro` + `_folio` tiene más de una actividad o fecha,
  `modificar_nro_libro_para_diferentes_actas()` agrega sufijos `-001`, `-002`, etc.
  El `-000` se elimina y luego `-` y `_` se reemplazan por espacios.

Valores iniciales:

| Facultad | Valor |
|---|---|
| fauadm | 120922 |
| fcjsadm | 220217 |
| fcmadm | 310000 |
| fcsadm | 451794 |
| fceadm | 514117 |
| fiadm | 637132 |

## Actas de cursada y promoción

- Se insertan con `nro_acta = '0'` y
  `nro_libro = R_<acrónimo>_<geo>_<lectivo>`; si no hay geo, `R_<acrónimo>_<lectivo>`.
- `asignar_numeros_acta()` numera por grupo
  `(anio_academico, fecha, _geo_id, actividad_codigo)`.
- Actualmente no verifica números existentes en PostgreSQL. Para la próxima
  corrida se debe verificar el máximo de `negocio.sga_actas` con
  `origen = 'R'` antes de numerar; si el valor estático es menor o igual al
  máximo, abortar. Verificación pendiente de implementar.

Valores iniciales:

| Facultad | Valor |
|---|---|
| fauadm | 107588 |
| fcjsadm | 203207 |
| fcmadm | 300000 |
| fcsadm | 407623 |
| fceadm | 500719 |
| fiadm | 617717 |

## Libros de actas

Se generan con `GROUP BY nro_libro` a partir de las actas de examen y de las actas de
cursada/promoción (`9.mig_libros_de_actas.sql`).
