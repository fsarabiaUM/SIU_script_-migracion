-- `SIU-SIUM`.mig_evaluaciones definition

CREATE TABLE `mig_evaluaciones` (
  `comision_nombre` varchar(100) NOT NULL,
  `anio_academico` int(11) NOT NULL,
  `periodo_lectivo_nombre` varchar(100) NOT NULL,
  `actividad_codigo` varchar(10) NOT NULL,
  `nombre_parcial` varchar(100) NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `evaluacion_tipo` int(11) NOT NULL,
  `visible_al_alumno` char(1) NOT NULL,
  `promediable` char(1) NOT NULL,
  `fecha` date NOT NULL,
  `hora_inicio` time DEFAULT NULL,
  `hora_fin` time DEFAULT NULL,
  `escala_nota` int(11) NOT NULL,
  `nombre_parcial_padre` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;