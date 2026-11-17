-- Crea tablas nuevas para el proceso de actas FI - planes nuevos.
-- No modifica tablas existentes.

CREATE TABLE IF NOT EXISTS `SIU-SIUM`.mig_fi_cambio_plan (
  nro_documento VARCHAR(15) NOT NULL,
  tipo_documento SMALLINT NOT NULL,
  id_sium SMALLINT NULL,
  plan_nuevo INT NOT NULL,
  id_plan_nuevo INT NOT NULL,
  id_carrera_nueva INT NOT NULL,
  fecha_cambio DATE NOT NULL,
  plan_anterior_id INT NULL,
  plan_anterior_carrera INT NULL,
  plan_anterior_version INT NULL,
  PRIMARY KEY (nro_documento, tipo_documento, plan_nuevo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `SIU-SIUM`.mig_fi_alumnos_clasificacion (
  nro_documento VARCHAR(15) NOT NULL,
  tipo_documento SMALLINT NOT NULL,
  plan_nuevo INT NOT NULL,
  id_plan_nuevo INT NOT NULL,
  id_carrera_nueva INT NOT NULL,
  fecha_cambio DATE NOT NULL,
  grupo VARCHAR(20) NOT NULL,
  en_guarani CHAR(1) NOT NULL,
  guarani_propuesta_codigo VARCHAR(20) NULL,
  guarani_plan_codigo VARCHAR(30) NULL,
  guarani_plan_version_codigo VARCHAR(30) NULL,
  guarani_plan_version_nombre VARCHAR(100) NULL,
  old_idfacultad INT NULL,
  old_idplan INT NULL,
  old_idcarrera INT NULL,
  old_plan_siu INT NULL,
  old_propuesta INT NULL,
  PRIMARY KEY (nro_documento, tipo_documento, plan_nuevo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `SIU-SIUM`.mig_actas_examen_FI_nuevo LIKE `SIU-SIUM`.mig_actas_examen;
CREATE TABLE IF NOT EXISTS `SIU-SIUM`.mig_actas_examen_detalle_FI_nuevo LIKE `SIU-SIUM`.mig_actas_examen_detalle;
CREATE TABLE IF NOT EXISTS `SIU-SIUM`.mig_acta_cursada_promocion_FI_nuevo LIKE `SIU-SIUM`.mig_acta_cursada_promocion;
CREATE TABLE IF NOT EXISTS `SIU-SIUM`.mig_libros_de_actas_FI_nuevo LIKE `SIU-SIUM`.mig_libros_de_actas;
CREATE TABLE IF NOT EXISTS `SIU-SIUM`.mig_alumnos_FI_nuevo LIKE `SIU-SIUM`.mig_alumnos_para_SIU;

DROP PROCEDURE IF EXISTS `SIU-SIUM`.add_col_if_not_exists;

DELIMITER $$

CREATE PROCEDURE `SIU-SIUM`.add_col_if_not_exists(
  IN p_table VARCHAR(64),
  IN p_col VARCHAR(64),
  IN p_def VARCHAR(255)
)
BEGIN
  IF NOT EXISTS (
    SELECT 1
    FROM information_schema.COLUMNS
    WHERE TABLE_SCHEMA = 'SIU-SIUM'
      AND TABLE_NAME = p_table
      AND COLUMN_NAME = p_col
  ) THEN
    SET @s = CONCAT('ALTER TABLE `SIU-SIUM`.`', p_table, '` ADD COLUMN `', p_col, '` ', p_def);
    PREPARE stmt FROM @s;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;
  END IF;
END$$

DELIMITER ;

CALL `SIU-SIUM`.add_col_if_not_exists('mig_actas_examen_FI_nuevo', '_plan_strategy', 'VARCHAR(1) NULL');
CALL `SIU-SIUM`.add_col_if_not_exists('mig_actas_examen_FI_nuevo', '_revisar', 'CHAR(1) NOT NULL DEFAULT ''N''');
CALL `SIU-SIUM`.add_col_if_not_exists('mig_actas_examen_FI_nuevo', '_plan_original', 'INT NULL');
CALL `SIU-SIUM`.add_col_if_not_exists('mig_actas_examen_FI_nuevo', '_fecha_cambio_plan', 'DATE NULL');
CALL `SIU-SIUM`.add_col_if_not_exists('mig_actas_examen_FI_nuevo', '_plan_acta', 'INT NULL');
CALL `SIU-SIUM`.add_col_if_not_exists('mig_actas_examen_FI_nuevo', '_plan_anterior', 'INT NULL');

CALL `SIU-SIUM`.add_col_if_not_exists('mig_actas_examen_detalle_FI_nuevo', '_plan_strategy', 'VARCHAR(1) NULL');
CALL `SIU-SIUM`.add_col_if_not_exists('mig_actas_examen_detalle_FI_nuevo', '_revisar', 'CHAR(1) NOT NULL DEFAULT ''N''');
CALL `SIU-SIUM`.add_col_if_not_exists('mig_actas_examen_detalle_FI_nuevo', '_plan_original', 'INT NULL');
CALL `SIU-SIUM`.add_col_if_not_exists('mig_actas_examen_detalle_FI_nuevo', '_fecha_cambio_plan', 'DATE NULL');
CALL `SIU-SIUM`.add_col_if_not_exists('mig_actas_examen_detalle_FI_nuevo', '_plan_acta', 'INT NULL');
CALL `SIU-SIUM`.add_col_if_not_exists('mig_actas_examen_detalle_FI_nuevo', '_plan_anterior', 'INT NULL');

CALL `SIU-SIUM`.add_col_if_not_exists('mig_acta_cursada_promocion_FI_nuevo', '_plan_strategy', 'VARCHAR(1) NULL');
CALL `SIU-SIUM`.add_col_if_not_exists('mig_acta_cursada_promocion_FI_nuevo', '_revisar', 'CHAR(1) NOT NULL DEFAULT ''N''');
CALL `SIU-SIUM`.add_col_if_not_exists('mig_acta_cursada_promocion_FI_nuevo', '_plan_original', 'INT NULL');
CALL `SIU-SIUM`.add_col_if_not_exists('mig_acta_cursada_promocion_FI_nuevo', '_fecha_cambio_plan', 'DATE NULL');
CALL `SIU-SIUM`.add_col_if_not_exists('mig_acta_cursada_promocion_FI_nuevo', '_plan_acta', 'INT NULL');
CALL `SIU-SIUM`.add_col_if_not_exists('mig_acta_cursada_promocion_FI_nuevo', '_plan_anterior', 'INT NULL');

CALL `SIU-SIUM`.add_col_if_not_exists('mig_libros_de_actas_FI_nuevo', '_revisar', 'CHAR(1) NOT NULL DEFAULT ''N''');

CALL `SIU-SIUM`.add_col_if_not_exists('mig_fi_alumnos_clasificacion', 'corte_aplica', 'CHAR(1) NOT NULL DEFAULT ''N''');
CALL `SIU-SIUM`.add_col_if_not_exists('mig_fi_alumnos_clasificacion', 'lectivo_solo', 'CHAR(1) NOT NULL DEFAULT ''N''');
CALL `SIU-SIUM`.add_col_if_not_exists('mig_fi_alumnos_clasificacion', 'vinculo_inscripcion', 'VARCHAR(300) NULL');

CALL `SIU-SIUM`.add_col_if_not_exists('mig_alumnos_FI_nuevo', '_grupo', 'VARCHAR(20) NULL');
CALL `SIU-SIUM`.add_col_if_not_exists('mig_alumnos_FI_nuevo', '_revisar', 'CHAR(1) NOT NULL DEFAULT ''N''');

DROP PROCEDURE IF EXISTS `SIU-SIUM`.add_col_if_not_exists;
