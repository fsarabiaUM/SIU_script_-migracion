-- Backup opcional de las tablas criticas de SIU-SIUM que usa el proceso FI.
-- No lee ni escribe fuera de SIU-SIUM. No modifica las tablas originales.

DROP PROCEDURE IF EXISTS `SIU-SIUM`.backup_tabla_fi;

DELIMITER $$

CREATE PROCEDURE `SIU-SIUM`.backup_tabla_fi(IN p_origen VARCHAR(64))
BEGIN
  IF EXISTS (
    SELECT 1
    FROM information_schema.TABLES
    WHERE TABLE_SCHEMA = 'SIU-SIUM'
      AND TABLE_NAME = p_origen
  ) THEN
    SET @sufijo = DATE_FORMAT(NOW(6), '%Y%m%d_%H%i%s_%f');
    SET @destino = CONCAT('backup_', p_origen, '_', @sufijo);

    SET @sql = CONCAT(
      'CREATE TABLE `SIU-SIUM`.`', @destino, '` LIKE `SIU-SIUM`.`', p_origen, '`'
    );
    PREPARE stmt FROM @sql;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;

    SET @sql = CONCAT(
      'INSERT INTO `SIU-SIUM`.`', @destino, '` SELECT * FROM `SIU-SIUM`.`', p_origen, '`'
    );
    PREPARE stmt FROM @sql;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;

    SELECT CONCAT('Backup creado: SIU-SIUM.', @destino) AS resultado;
  ELSE
    SELECT CONCAT('No existe, se omite: SIU-SIUM.', p_origen) AS resultado;
  END IF;
END$$

DELIMITER ;

CALL `SIU-SIUM`.backup_tabla_fi('actividades');
CALL `SIU-SIUM`.backup_tabla_fi('propuesta');
CALL `SIU-SIUM`.backup_tabla_fi('documento');
CALL `SIU-SIUM`.backup_tabla_fi('ubicaciones');
CALL `SIU-SIUM`.backup_tabla_fi('escala_notas');

DROP PROCEDURE IF EXISTS `SIU-SIUM`.backup_tabla_fi;
