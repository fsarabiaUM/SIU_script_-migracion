-- `SIU-SIUM`.mig_eval_detalle definition

CREATE TABLE `mig_eval_detalle` (
  `comision_nombre` varchar(100) NOT NULL,
  `anio_academico` int(11) NOT NULL,
  `periodo_lectivo_nombre` varchar(100) NOT NULL,
  `actividad_codigo` varchar(10) NOT NULL,
  `nombre_parcial` varchar(100) NOT NULL,
  `tipo_documento` smallint(6) NOT NULL,
  `nro_documento` varchar(15) NOT NULL,
  `propuesta` int(11) NOT NULL,
  `folio` smallint(6) DEFAULT NULL,
  `renglon` smallint(6) DEFAULT NULL,
  `nota` varchar(10) DEFAULT NULL,
  `resultado` char(1) NOT NULL,
  `observaciones` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;