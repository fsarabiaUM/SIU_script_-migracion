create table `SIU-SIUM`.SIUM_fiadm_regularidad select * from fiadm.regularidad;
create table `SIU-SIUM`.SIUM_fiadm_inscripcion select * from fiadm.inscripcion ;
create table `SIU-SIUM`.SIUM_fiadm_calificacion select * from fiadm.calificacion;

create table `SIU-SIUM`.SIUM_fceadm_regularidad select * from fceadm.regularidad;
create table `SIU-SIUM`.SIUM_fceadm_inscripcion select * from fceadm.inscripcion ;
create table `SIU-SIUM`.SIUM_fceadm_calificacion select * from fceadm.calificacion;

create table `SIU-SIUM`.SIUM_fcjsadm_regularidad select * from fcjsadm.regularidad;
create table `SIU-SIUM`.SIUM_fcjsadm_inscripcion select * from fcjsadm.inscripcion ;
create table `SIU-SIUM`.SIUM_fcjsadm_calificacion select * from fcjsadm.calificacion;

create table `SIU-SIUM`.SIUM_fauadm_regularidad select * from fauadm.regularidad;
create table `SIU-SIUM`.SIUM_fauadm_inscripcion select * from fauadm.inscripcion ;
create table `SIU-SIUM`.SIUM_fauadm_calificacion select * from fauadm.calificacion;

create table `SIU-SIUM`.SIUM_fcmadm_regularidad select * from fcmadm.regularidad;
create table `SIU-SIUM`.SIUM_fcmadm_inscripcion select * from fcmadm.inscripcion ;
create table `SIU-SIUM`.SIUM_fcmadm_calificacion select * from fcmadm.calificacion;

create table `SIU-SIUM`.SIUM_fcsadm_regularidad select * from fcsadm.regularidad;
create table `SIU-SIUM`.SIUM_fcsadm_inscripcion select * from fcsadm.inscripcion ;
create table `SIU-SIUM`.SIUM_fcsadm_calificacion select * from fcsadm.calificacion;



/* CUANDO YA EXISTEN LOS DATOS */


TRUNCATE TABLE `SIU-SIUM`.SIUM_fiadm_regularidad;
TRUNCATE TABLE `SIU-SIUM`.SIUM_fiadm_inscripcion;
TRUNCATE TABLE `SIU-SIUM`.SIUM_fiadm_calificacion;

TRUNCATE TABLE `SIU-SIUM`.SIUM_fceadm_regularidad;
TRUNCATE TABLE `SIU-SIUM`.SIUM_fceadm_inscripcion;
TRUNCATE TABLE `SIU-SIUM`.SIUM_fceadm_calificacion;

TRUNCATE TABLE `SIU-SIUM`.SIUM_fcjsadm_regularidad;
TRUNCATE TABLE `SIU-SIUM`.SIUM_fcjsadm_inscripcion;
TRUNCATE TABLE `SIU-SIUM`.SIUM_fcjsadm_calificacion;

TRUNCATE TABLE `SIU-SIUM`.SIUM_fauadm_regularidad;
TRUNCATE TABLE `SIU-SIUM`.SIUM_fauadm_inscripcion;
TRUNCATE TABLE `SIU-SIUM`.SIUM_fauadm_calificacion;

TRUNCATE TABLE `SIU-SIUM`.SIUM_fcmadm_regularidad;
TRUNCATE TABLE `SIU-SIUM`.SIUM_fcmadm_inscripcion;
TRUNCATE TABLE `SIU-SIUM`.SIUM_fcmadm_calificacion;

TRUNCATE TABLE `SIU-SIUM`.SIUM_fcsadm_regularidad;
TRUNCATE TABLE `SIU-SIUM`.SIUM_fcsadm_inscripcion;
TRUNCATE TABLE `SIU-SIUM`.SIUM_fcsadm_calificacion;


/* CUANDO YA EXISTEN LOS DATOS */

ALTER TABLE `SIU-SIUM`.SIUM_fiadm_calificacion ADD `inscripcion_plan` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fiadm_calificacion ADD `inscripcion_carrera` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fiadm_calificacion ADD `inscripcion_idlectivo` INT NULL;

ALTER TABLE `SIU-SIUM`.SIUM_fceadm_calificacion ADD `inscripcion_plan` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fceadm_calificacion ADD `inscripcion_carrera` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fceadm_calificacion ADD `inscripcion_idlectivo` INT NULL;

ALTER TABLE `SIU-SIUM`.SIUM_fcjsadm_calificacion ADD `inscripcion_plan` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fcjsadm_calificacion ADD `inscripcion_carrera` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fcjsadm_calificacion ADD `inscripcion_idlectivo` INT NULL;

ALTER TABLE `SIU-SIUM`.SIUM_fauadm_calificacion ADD `inscripcion_plan` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fauadm_calificacion ADD `inscripcion_carrera` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fauadm_calificacion ADD `inscripcion_idlectivo` INT NULL;

ALTER TABLE `SIU-SIUM`.SIUM_fcmadm_calificacion ADD `inscripcion_plan` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fcmadm_calificacion ADD `inscripcion_carrera` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fcmadm_calificacion ADD `inscripcion_idlectivo` INT NULL;

ALTER TABLE `SIU-SIUM`.SIUM_fcsadm_calificacion ADD `inscripcion_plan` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fcsadm_calificacion ADD `inscripcion_carrera` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fcsadm_calificacion ADD `inscripcion_idlectivo` INT NULL;



INSERT INTO `SIU-SIUM`.SIUM_fiadm_regularidad SELECT * FROM fiadm.regularidad;
INSERT INTO `SIU-SIUM`.SIUM_fiadm_inscripcion SELECT * FROM fiadm.inscripcion;
INSERT INTO `SIU-SIUM`.SIUM_fiadm_calificacion SELECT * FROM fiadm.calificacion;

INSERT INTO `SIU-SIUM`.SIUM_fceadm_regularidad SELECT * FROM fceadm.regularidad;
INSERT INTO `SIU-SIUM`.SIUM_fceadm_inscripcion SELECT * FROM fceadm.inscripcion;
INSERT INTO `SIU-SIUM`.SIUM_fceadm_calificacion SELECT * FROM fceadm.calificacion;

INSERT INTO `SIU-SIUM`.SIUM_fcjsadm_regularidad SELECT * FROM fcjsadm.regularidad;
INSERT INTO `SIU-SIUM`.SIUM_fcjsadm_inscripcion SELECT * FROM fcjsadm.inscripcion;
INSERT INTO `SIU-SIUM`.SIUM_fcjsadm_calificacion SELECT * FROM fcjsadm.calificacion;

INSERT INTO `SIU-SIUM`.SIUM_fauadm_regularidad SELECT * FROM fauadm.regularidad;
INSERT INTO `SIU-SIUM`.SIUM_fauadm_inscripcion SELECT * FROM fauadm.inscripcion;
INSERT INTO `SIU-SIUM`.SIUM_fauadm_calificacion SELECT * FROM fauadm.calificacion;

INSERT INTO `SIU-SIUM`.SIUM_fcmadm_regularidad SELECT * FROM fcmadm.regularidad;
INSERT INTO `SIU-SIUM`.SIUM_fcmadm_inscripcion SELECT * FROM fcmadm.inscripcion;
INSERT INTO `SIU-SIUM`.SIUM_fcmadm_calificacion SELECT * FROM fcmadm.calificacion;

INSERT INTO `SIU-SIUM`.SIUM_fcsadm_regularidad SELECT * FROM fcsadm.regularidad;
INSERT INTO `SIU-SIUM`.SIUM_fcsadm_inscripcion SELECT * FROM fcsadm.inscripcion;
INSERT INTO `SIU-SIUM`.SIUM_fcsadm_calificacion SELECT * FROM fcsadm.calificacion;



-- Agregar columnas adicionales a las tablas de regularidad en cada facultad
ALTER TABLE `SIU-SIUM`.SIUM_fiadm_regularidad ADD `_idplan_inscripcion` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fiadm_regularidad ADD `_idcarrera_inscripcion` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fiadm_regularidad ADD `_geo_inscripcion` INT NULL;

ALTER TABLE `SIU-SIUM`.SIUM_fceadm_regularidad ADD `_idplan_inscripcion` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fceadm_regularidad ADD `_idcarrera_inscripcion` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fceadm_regularidad ADD `_geo_inscripcion` INT NULL;

ALTER TABLE `SIU-SIUM`.SIUM_fcjsadm_regularidad ADD `_idplan_inscripcion` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fcjsadm_regularidad ADD `_idcarrera_inscripcion` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fcjsadm_regularidad ADD `_geo_inscripcion` INT NULL;

ALTER TABLE `SIU-SIUM`.SIUM_fauadm_regularidad ADD `_idplan_inscripcion` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fauadm_regularidad ADD `_idcarrera_inscripcion` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fauadm_regularidad ADD `_geo_inscripcion` INT NULL;

ALTER TABLE `SIU-SIUM`.SIUM_fcmadm_regularidad ADD `_idplan_inscripcion` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fcmadm_regularidad ADD `_idcarrera_inscripcion` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fcmadm_regularidad ADD `_geo_inscripcion` INT NULL;

ALTER TABLE `SIU-SIUM`.SIUM_fcsadm_regularidad ADD `_idplan_inscripcion` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fcsadm_regularidad ADD `_idcarrera_inscripcion` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fcsadm_regularidad ADD `_geo_inscripcion` INT NULL;



ALTER TABLE `SIU-SIUM`.SIUM_fiadm_calificacion ADD `inscripcion_plan` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fiadm_calificacion ADD `inscripcion_carrera` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fiadm_calificacion ADD `inscripcion_idlectivo` INT NULL;

ALTER TABLE `SIU-SIUM`.SIUM_fceadm_calificacion ADD `inscripcion_plan` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fceadm_calificacion ADD `inscripcion_carrera` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fceadm_calificacion ADD `inscripcion_idlectivo` INT NULL;

ALTER TABLE `SIU-SIUM`. ADD `inscripcion_plan` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fcjsadm_calificacion ADD `inscripcion_carrera` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fcjsadm_calificacion ADD `inscripcion_idlectivo` INT NULL;

ALTER TABLE `SIU-SIUM`.SIUM_fauadm_calificacion ADD `inscripcion_plan` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fauadm_calificacion ADD `inscripcion_carrera` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fauadm_calificacion ADD `inscripcion_idlectivo` INT NULL;

ALTER TABLE `SIU-SIUM`.SIUM_fcmadm_calificacion ADD `inscripcion_plan` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fcmadm_calificacion ADD `inscripcion_carrera` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fcmadm_calificacion ADD `inscripcion_idlectivo` INT NULL;

ALTER TABLE `SIU-SIUM`.SIUM_fcsadm_calificacion ADD `inscripcion_plan` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fcsadm_calificacion ADD `inscripcion_carrera` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fcsadm_calificacion ADD `inscripcion_idlectivo` INT NULL;

ALTER TABLE `SIU-SIUM`.SIUM_fiadm_regularidad ADD `_idplan_inscripcion` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fiadm_regularidad ADD `_idcarrera_inscripcion` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fiadm_regularidad ADD `_geo_inscripcion` INT NULL;

ALTER TABLE `SIU-SIUM`.SIUM_fceadm_regularidad ADD `_idplan_inscripcion` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fceadm_regularidad ADD `_idcarrera_inscripcion` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fceadm_regularidad ADD `_geo_inscripcion` INT NULL;

ALTER TABLE `SIU-SIUM`.SIUM_fcjsadm_regularidad ADD `_idplan_inscripcion` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fcjsadm_regularidad ADD `_idcarrera_inscripcion` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fcjsadm_regularidad ADD `_geo_inscripcion` INT NULL;

ALTER TABLE `SIU-SIUM`.SIUM_fauadm_regularidad ADD `_idplan_inscripcion` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fauadm_regularidad ADD `_idcarrera_inscripcion` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fauadm_regularidad ADD `_geo_inscripcion` INT NULL;

ALTER TABLE `SIU-SIUM`.SIUM_fcmadm_regularidad ADD `_idplan_inscripcion` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fcmadm_regularidad ADD `_idcarrera_inscripcion` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fcmadm_regularidad ADD `_geo_inscripcion` INT NULL;

ALTER TABLE `SIU-SIUM`.SIUM_fcsadm_regularidad ADD `_idplan_inscripcion` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fcsadm_regularidad ADD `_idcarrera_inscripcion` INT NULL;
ALTER TABLE `SIU-SIUM`.SIUM_fcsadm_regularidad ADD `_geo_inscripcion` INT NULL;


/*
ALTER TABLE SIU_FCJSADM.calificacion ADD `inscripcion_plan`	INT NULL;
ALTER TABLE SIU_FCJSADM.calificacion ADD `inscripcion_carrera` INT NULL;
ALTER TABLE SIU_FCJSADM.calificacion ADD `inscripcion_idlectivo` INT NULL;
ALTER TABLE SIU_FCJSADM.regularidad ADD `_idplan_inscripcion` INT NULL;
ALTER TABLE SIU_FCJSADM.regularidad ADD `_idcarrera_inscripcion` INT NULL;
ALTER TABLE SIU_FCJSADM.regularidad ADD `_geo_inscripcion` INT NULL;
*/

-- 
ALTER TABLE `SIUM_fiadm_calificacion`
  ADD COLUMN `_id` int(11) NOT NULL AUTO_INCREMENT PRIMARY KEY FIRST,
  ADD KEY `calif` (`calif`),
  ADD KEY `fecha` (`fecha`),
  ADD KEY `folio` (`folio`),
  ADD KEY `IDDocumento` (`IDDocumento`),
  ADD KEY `IDFacultad` (`IDFacultad`),
  ADD KEY `IDMateria` (`IDMateria`),
  ADD KEY `IDPlan` (`IDPlan`),
  ADD KEY `IDTipoDoc` (`IDTipoDoc`),
  ADD KEY `libro` (`libro`),
  ADD KEY `cal_pase` (`Cal_Pase`),
  ADD KEY `id` (`id`),
  ADD KEY `Cal_Calif_Esc` (`Cal_Calif_Esc`);

-- FCE
  ALTER TABLE `SIUM_fceadm_calificacion`
  ADD COLUMN `_id` int(11) NOT NULL AUTO_INCREMENT PRIMARY KEY FIRST,
  ADD KEY `calif` (`calif`),
  ADD KEY `fecha` (`fecha`),
  ADD KEY `folio` (`folio`),
  ADD KEY `IDDocumento` (`IDDocumento`),
  ADD KEY `IDFacultad` (`IDFacultad`),
  ADD KEY `IDMateria` (`IDMateria`),
  ADD KEY `IDPlan` (`IDPlan`),
  ADD KEY `IDTipoDoc` (`IDTipoDoc`),
  ADD KEY `libro` (`libro`),
  ADD KEY `cal_pase` (`Cal_Pase`),
  ADD KEY `id` (`id`),
  ADD KEY `Cal_Calif_Esc` (`Cal_Calif_Esc`);


ALTER TABLE `SIUM_fcjsadm_calificacion`
  ADD COLUMN `_id` int(11) NOT NULL AUTO_INCREMENT PRIMARY KEY FIRST,
  ADD KEY `calif` (`calif`),
  ADD KEY `fecha` (`fecha`),
  ADD KEY `folio` (`folio`),
  ADD KEY `IDDocumento` (`IDDocumento`),
  ADD KEY `IDFacultad` (`IDFacultad`),
  ADD KEY `IDMateria` (`IDMateria`),
  ADD KEY `IDPlan` (`IDPlan`),
  ADD KEY `IDTipoDoc` (`IDTipoDoc`),
  ADD KEY `libro` (`libro`),
  ADD KEY `cal_pase` (`Cal_Pase`),
  ADD KEY `id` (`id`),
  ADD KEY `Cal_Calif_Esc` (`Cal_Calif_Esc`);


  ALTER TABLE `SIUM_fauadm_calificacion`
  ADD COLUMN `_id` int(11) NOT NULL AUTO_INCREMENT PRIMARY KEY FIRST,
  ADD KEY `calif` (`calif`),
  ADD KEY `fecha` (`fecha`),
  ADD KEY `folio` (`folio`),
  ADD KEY `IDDocumento` (`IDDocumento`),
  ADD KEY `IDFacultad` (`IDFacultad`),
  ADD KEY `IDMateria` (`IDMateria`),
  ADD KEY `IDPlan` (`IDPlan`),
  ADD KEY `IDTipoDoc` (`IDTipoDoc`),
  ADD KEY `libro` (`libro`),
  ADD KEY `cal_pase` (`Cal_Pase`),
  ADD KEY `id` (`id`),
  ADD KEY `Cal_Calif_Esc` (`Cal_Calif_Esc`);
 
  ALTER TABLE `SIUM_fcmadm_calificacion`
  ADD COLUMN `_id` int(11) NOT NULL AUTO_INCREMENT PRIMARY KEY FIRST,
  ADD KEY `calif` (`calif`),
  ADD KEY `fecha` (`fecha`),
  ADD KEY `folio` (`folio`),
  ADD KEY `IDDocumento` (`IDDocumento`),
  ADD KEY `IDFacultad` (`IDFacultad`),
  ADD KEY `IDMateria` (`IDMateria`),
  ADD KEY `IDPlan` (`IDPlan`),
  ADD KEY `IDTipoDoc` (`IDTipoDoc`),
  ADD KEY `libro` (`libro`),
  ADD KEY `cal_pase` (`Cal_Pase`),
  ADD KEY `id` (`id`),
  ADD KEY `Cal_Calif_Esc` (`Cal_Calif_Esc`);

 
  ALTER TABLE `SIUM_fcsadm_calificacion`
  ADD COLUMN `_id` int(11) NOT NULL AUTO_INCREMENT PRIMARY KEY FIRST,
  ADD KEY `calif` (`calif`),
  ADD KEY `fecha` (`fecha`),
  ADD KEY `folio` (`folio`),
  ADD KEY `IDDocumento` (`IDDocumento`),
  ADD KEY `IDFacultad` (`IDFacultad`),
  ADD KEY `IDMateria` (`IDMateria`),
  ADD KEY `IDPlan` (`IDPlan`),
  ADD KEY `IDTipoDoc` (`IDTipoDoc`),
  ADD KEY `libro` (`libro`),
  ADD KEY `cal_pase` (`Cal_Pase`),
  ADD KEY `id` (`id`),
  ADD KEY `Cal_Calif_Esc` (`Cal_Calif_Esc`);






-- indices para inscripciones 

ALTER TABLE `SIUM_fiadm_inscripcion`
  ADD COLUMN `_id` int(11) NOT NULL AUTO_INCREMENT PRIMARY KEY FIRST,
  ADD KEY `IDDocumento` (`IDDocumento`),
  ADD KEY `IDFacultad` (`IDFacultad`),
  ADD KEY `IDLectivo` (`IDLectivo`),
  ADD KEY `IDTipoDoc` (`IDTipoDoc`),
  ADD KEY `Ins_Car_ID` (`Ins_Car_ID`),
  ADD KEY `Ins_Geo_ID` (`Ins_Geo_ID`),
  ADD KEY `Ins_Pla_ID` (`Ins_Pla_ID`),
  ADD KEY `ins_cohorte` (`Ins_Cohorte`),
  ADD KEY `Curso` (`Curso`),
  ADD KEY `Ins_Imprimir` (`Ins_Imprimir`),
  ADD KEY `Ins_ID` (`Ins_ID`);


ALTER TABLE `SIUM_fceadm_inscripcion`
  ADD COLUMN `_id` int(11) NOT NULL AUTO_INCREMENT PRIMARY KEY FIRST,
  ADD KEY `IDDocumento` (`IDDocumento`),
  ADD KEY `IDFacultad` (`IDFacultad`),
  ADD KEY `IDLectivo` (`IDLectivo`),
  ADD KEY `IDTipoDoc` (`IDTipoDoc`),
  ADD KEY `Ins_Car_ID` (`Ins_Car_ID`),
  ADD KEY `Ins_Geo_ID` (`Ins_Geo_ID`),
  ADD KEY `Ins_Pla_ID` (`Ins_Pla_ID`),
  ADD KEY `ins_cohorte` (`Ins_Cohorte`),
  ADD KEY `Curso` (`Curso`),
  ADD KEY `Ins_Imprimir` (`Ins_Imprimir`),
  ADD KEY `Ins_ID` (`Ins_ID`);

ALTER TABLE `SIUM_fauadm_inscripcion`
  ADD COLUMN `_id` int(11) NOT NULL AUTO_INCREMENT PRIMARY KEY FIRST,
  ADD KEY `IDDocumento` (`IDDocumento`),
  ADD KEY `IDFacultad` (`IDFacultad`),
  ADD KEY `IDLectivo` (`IDLectivo`),
  ADD KEY `IDTipoDoc` (`IDTipoDoc`),
  ADD KEY `Ins_Car_ID` (`Ins_Car_ID`),
  ADD KEY `Ins_Geo_ID` (`Ins_Geo_ID`),
  ADD KEY `Ins_Pla_ID` (`Ins_Pla_ID`),
  ADD KEY `ins_cohorte` (`Ins_Cohorte`),
  ADD KEY `Curso` (`Curso`),
  ADD KEY `Ins_Imprimir` (`Ins_Imprimir`),
  ADD KEY `Ins_ID` (`Ins_ID`);

ALTER TABLE `SIUM_fcjsadm_inscripcion`
  ADD COLUMN `_id` int(11) NOT NULL AUTO_INCREMENT PRIMARY KEY FIRST,
  ADD KEY `IDDocumento` (`IDDocumento`),
  ADD KEY `IDFacultad` (`IDFacultad`),
  ADD KEY `IDLectivo` (`IDLectivo`),
  ADD KEY `IDTipoDoc` (`IDTipoDoc`),
  ADD KEY `Ins_Car_ID` (`Ins_Car_ID`),
  ADD KEY `Ins_Geo_ID` (`Ins_Geo_ID`),
  ADD KEY `Ins_Pla_ID` (`Ins_Pla_ID`),
  ADD KEY `ins_cohorte` (`Ins_Cohorte`),
  ADD KEY `Curso` (`Curso`),
  ADD KEY `Ins_Imprimir` (`Ins_Imprimir`),
  ADD KEY `Ins_ID` (`Ins_ID`);

ALTER TABLE `SIUM_fcsadm_inscripcion`
  ADD COLUMN `_id` int(11) NOT NULL AUTO_INCREMENT PRIMARY KEY FIRST,
  ADD KEY `IDDocumento` (`IDDocumento`),
  ADD KEY `IDFacultad` (`IDFacultad`),
  ADD KEY `IDLectivo` (`IDLectivo`),
  ADD KEY `IDTipoDoc` (`IDTipoDoc`),
  ADD KEY `Ins_Car_ID` (`Ins_Car_ID`),
  ADD KEY `Ins_Geo_ID` (`Ins_Geo_ID`),
  ADD KEY `Ins_Pla_ID` (`Ins_Pla_ID`),
  ADD KEY `ins_cohorte` (`Ins_Cohorte`),
  ADD KEY `Curso` (`Curso`),
  ADD KEY `Ins_Imprimir` (`Ins_Imprimir`),
  ADD KEY `Ins_ID` (`Ins_ID`);

ALTER TABLE `SIUM_fcmadm_inscripcion`
  ADD COLUMN `_id` int(11) NOT NULL AUTO_INCREMENT PRIMARY KEY FIRST,
  ADD KEY `IDDocumento` (`IDDocumento`),
  ADD KEY `IDFacultad` (`IDFacultad`),
  ADD KEY `IDLectivo` (`IDLectivo`),
  ADD KEY `IDTipoDoc` (`IDTipoDoc`),
  ADD KEY `Ins_Car_ID` (`Ins_Car_ID`),
  ADD KEY `Ins_Geo_ID` (`Ins_Geo_ID`),
  ADD KEY `Ins_Pla_ID` (`Ins_Pla_ID`),
  ADD KEY `ins_cohorte` (`Ins_Cohorte`),
  ADD KEY `Curso` (`Curso`),
  ADD KEY `Ins_Imprimir` (`Ins_Imprimir`),
  ADD KEY `Ins_ID` (`Ins_ID`);



-- Regularidad

ALTER TABLE `SIUM_fiadm_regularidad`
  ADD COLUMN `_id` int(11) NOT NULL AUTO_INCREMENT PRIMARY KEY FIRST,
  ADD KEY `fecha` (`fecha`),
  ADD KEY `IDFacultad` (`IDFacultad`),
  ADD KEY `IDLectivo` (`IDLectivo`),
  ADD KEY `IDMateria` (`IDMateria`),
  ADD KEY `IDPlan` (`IDPlan`),
  ADD KEY `IDTipoDoc` (`IDTipoDoc`),
  ADD KEY `Reg_ID` (`Reg_ID`);

  ALTER TABLE `SIUM_fceadm_regularidad`
  ADD COLUMN `_id` int(11) NOT NULL AUTO_INCREMENT PRIMARY KEY FIRST,
  ADD KEY `fecha` (`fecha`),
  ADD KEY `IDFacultad` (`IDFacultad`),
  ADD KEY `IDLectivo` (`IDLectivo`),
  ADD KEY `IDMateria` (`IDMateria`),
  ADD KEY `IDPlan` (`IDPlan`),
  ADD KEY `IDTipoDoc` (`IDTipoDoc`),
  ADD KEY `Reg_ID` (`Reg_ID`);

ALTER TABLE `SIUM_fcjsadm_regularidad`
  ADD COLUMN `_id` int(11) NOT NULL AUTO_INCREMENT PRIMARY KEY FIRST,
  ADD KEY `fecha` (`fecha`),
  ADD KEY `IDFacultad` (`IDFacultad`),
  ADD KEY `IDLectivo` (`IDLectivo`),
  ADD KEY `IDMateria` (`IDMateria`),
  ADD KEY `IDPlan` (`IDPlan`),
  ADD KEY `IDTipoDoc` (`IDTipoDoc`),
  ADD KEY `Reg_ID` (`Reg_ID`);

ALTER TABLE `SIUM_fauadm_regularidad`
  ADD COLUMN `_id` int(11) NOT NULL AUTO_INCREMENT PRIMARY KEY FIRST,
  ADD KEY `fecha` (`fecha`),
  ADD KEY `IDFacultad` (`IDFacultad`),
  ADD KEY `IDLectivo` (`IDLectivo`),
  ADD KEY `IDMateria` (`IDMateria`),
  ADD KEY `IDPlan` (`IDPlan`),
  ADD KEY `IDTipoDoc` (`IDTipoDoc`),
  ADD KEY `Reg_ID` (`Reg_ID`);

ALTER TABLE `SIUM_fcmadm_regularidad`
  ADD COLUMN `_id` int(11) NOT NULL AUTO_INCREMENT PRIMARY KEY FIRST,
  ADD KEY `fecha` (`fecha`),
  ADD KEY `IDFacultad` (`IDFacultad`),
  ADD KEY `IDLectivo` (`IDLectivo`),
  ADD KEY `IDMateria` (`IDMateria`),
  ADD KEY `IDPlan` (`IDPlan`),
  ADD KEY `IDTipoDoc` (`IDTipoDoc`),
  ADD KEY `Reg_ID` (`Reg_ID`);


ALTER TABLE `SIUM_fcsadm_regularidad`
  ADD COLUMN `_id` int(11) NOT NULL AUTO_INCREMENT PRIMARY KEY FIRST,
  ADD KEY `fecha` (`fecha`),
  ADD KEY `IDFacultad` (`IDFacultad`),
  ADD KEY `IDLectivo` (`IDLectivo`),
  ADD KEY `IDMateria` (`IDMateria`),
  ADD KEY `IDPlan` (`IDPlan`),
  ADD KEY `IDTipoDoc` (`IDTipoDoc`),
  ADD KEY `Reg_ID` (`Reg_ID`);








-- HACER!!!!
 
 UPDATE `SIU-SIUM`.SIUM_fiadm_calificacion AS a
INNER JOIN fiadm.lectivo AS lectivo
  ON a.fecha BETWEEN lectivo.fecini AND lectivo.fecfin
SET a.Cal_Lec_ID_Ex = lectivo.IDLectivo
WHERE a.IDFacultad = 1
  AND a.Cal_Equivalencia = 1
  AND a.Cal_Pase = 0
  AND a.Cal_Lec_ID_Ex = 0;
 
 
  UPDATE `SIU-SIUM`.SIUM_fiadm_calificacion AS a
INNER JOIN fiadm.lectivo AS lectivo
  ON a.fecha BETWEEN lectivo.fecini AND lectivo.fecfin
SET a.Cal_Lec_ID_Ex = lectivo.IDLectivo
WHERE a.IDFacultad = 1
  AND a.Cal_Equivalencia = 0
  AND a.Cal_Pase = 1
  AND a.Cal_Lec_ID_Ex = 0;








-- 1. Actualización para FIADM
UPDATE `SIU-SIUM`.SIUM_fiadm_calificacion c
SET 
  c.inscripcion_plan = (
    SELECT i1.Ins_Pla_ID
    FROM fiadm.inscripcion i1
    WHERE i1.IDDocumento = c.IDDocumento
      AND i1.IDTipoDoc = c.IDTipoDoc
      and i1.idlectivo = c.Cal_Lec_ID_Ex
      AND i1.Ins_Pla_ID != 0
      AND i1.Ins_Car_ID != 0
    )       
  ,
  c.inscripcion_carrera = (
    SELECT i1.Ins_Car_ID
    FROM fiadm.inscripcion i1
    WHERE i1.IDDocumento = c.IDDocumento
      AND i1.IDTipoDoc = c.IDTipoDoc
      and i1.idlectivo = c.Cal_Lec_ID_Ex
      AND i1.Ins_Pla_ID != 0
      AND i1.Ins_Car_ID != 0
    )       ,
  c.inscripcion_idlectivo = (
    SELECT i1.IDLectivo
      FROM fiadm.inscripcion i1
      WHERE i1.IDDocumento = c.IDDocumento
      AND i1.IDTipoDoc = c.IDTipoDoc
      and i1.idlectivo = c.Cal_Lec_ID_Ex
      AND i1.Ins_Pla_ID != 0
      AND i1.Ins_Car_ID != 0
    )       
WHERE YEAR(c.fecha) >= 2014;


-- 2. Actualización para FCEADM
UPDATE `SIU-SIUM`.SIUM_fceadm_calificacion c
SET 
  c.inscripcion_plan = (
    SELECT i1.Ins_Pla_ID
    FROM fceadm.inscripcion i1
    WHERE i1.IDDocumento = c.IDDocumento
      AND i1.IDTipoDoc = c.IDTipoDoc
      and i1.idlectivo = c.Cal_Lec_ID_Ex
      AND i1.Ins_Pla_ID != 0
      AND i1.Ins_Car_ID != 0
    )       
  ,
  c.inscripcion_carrera = (
    SELECT i1.Ins_Car_ID
    FROM fceadm.inscripcion i1
    WHERE i1.IDDocumento = c.IDDocumento
      AND i1.IDTipoDoc = c.IDTipoDoc
      and i1.idlectivo = c.Cal_Lec_ID_Ex
      AND i1.Ins_Pla_ID != 0
      AND i1.Ins_Car_ID != 0
    )       ,
  c.inscripcion_idlectivo = (
    SELECT i1.IDLectivo
      FROM fceadm.inscripcion i1
      WHERE i1.IDDocumento = c.IDDocumento
      AND i1.IDTipoDoc = c.IDTipoDoc
      and i1.idlectivo = c.Cal_Lec_ID_Ex
      AND i1.Ins_Pla_ID != 0
      AND i1.Ins_Car_ID != 0
    )       
WHERE YEAR(c.fecha) >= 2014;


-- 3. Actualización para FCJSADM
UPDATE `SIU-SIUM`.SIUM_fcjsadm_calificacion c
SET 
   c.inscripcion_plan = (
    SELECT i1.Ins_Pla_ID
    FROM fcjsadm.inscripcion i1
    WHERE i1.IDDocumento = c.IDDocumento
      AND i1.IDTipoDoc = c.IDTipoDoc
      and i1.idlectivo = c.Cal_Lec_ID_Ex
      AND i1.Ins_Pla_ID != 0
      AND i1.Ins_Car_ID != 0
    )       
  ,
  c.inscripcion_carrera = (
    SELECT i1.Ins_Car_ID
    FROM fcjsadm.inscripcion i1
    WHERE i1.IDDocumento = c.IDDocumento
      AND i1.IDTipoDoc = c.IDTipoDoc
      and i1.idlectivo = c.Cal_Lec_ID_Ex
      AND i1.Ins_Pla_ID != 0
      AND i1.Ins_Car_ID != 0
    )       ,
  c.inscripcion_idlectivo = (
    SELECT i1.IDLectivo
      FROM fcjsadm.inscripcion i1
      WHERE i1.IDDocumento = c.IDDocumento
      AND i1.IDTipoDoc = c.IDTipoDoc
      and i1.idlectivo = c.Cal_Lec_ID_Ex
      AND i1.Ins_Pla_ID != 0
      AND i1.Ins_Car_ID != 0
    )       
WHERE YEAR(c.fecha) >= 2014;

-- 4. Actualización para FAUADM
UPDATE `SIU-SIUM`.SIUM_fauadm_calificacion c
SET 
    c.inscripcion_plan = (
    SELECT i1.Ins_Pla_ID
    FROM fauadm.inscripcion i1
    WHERE i1.IDDocumento = c.IDDocumento
      AND i1.IDTipoDoc = c.IDTipoDoc
      and i1.idlectivo = c.Cal_Lec_ID_Ex
      AND i1.Ins_Pla_ID != 0
      AND i1.Ins_Car_ID != 0
    )       
  ,
  c.inscripcion_carrera = (
    SELECT i1.Ins_Car_ID
    FROM fauadm.inscripcion i1
    WHERE i1.IDDocumento = c.IDDocumento
      AND i1.IDTipoDoc = c.IDTipoDoc
      and i1.idlectivo = c.Cal_Lec_ID_Ex
      AND i1.Ins_Pla_ID != 0
      AND i1.Ins_Car_ID != 0
    )       ,
  c.inscripcion_idlectivo = (
    SELECT i1.IDLectivo
      FROM fauadm.inscripcion i1
      WHERE i1.IDDocumento = c.IDDocumento
      AND i1.IDTipoDoc = c.IDTipoDoc
      and i1.idlectivo = c.Cal_Lec_ID_Ex
      AND i1.Ins_Pla_ID != 0
      AND i1.Ins_Car_ID != 0
    )       
WHERE YEAR(c.fecha) >= 2014;

-- 5. Actualización para FCMADM
UPDATE `SIU-SIUM`.SIUM_fcmadm_calificacion c
SET 
   c.inscripcion_plan = (
    SELECT i1.Ins_Pla_ID
    FROM fcmadm.inscripcion i1
    WHERE i1.IDDocumento = c.IDDocumento
      AND i1.IDTipoDoc = c.IDTipoDoc
      and i1.idlectivo = c.Cal_Lec_ID_Ex
      AND i1.Ins_Pla_ID != 0
      AND i1.Ins_Car_ID != 0
    )       
  ,
  c.inscripcion_carrera = (
    SELECT i1.Ins_Car_ID
    FROM fcmadm.inscripcion i1
    WHERE i1.IDDocumento = c.IDDocumento
      AND i1.IDTipoDoc = c.IDTipoDoc
      and i1.idlectivo = c.Cal_Lec_ID_Ex
      AND i1.Ins_Pla_ID != 0
      AND i1.Ins_Car_ID != 0
    )       ,
  c.inscripcion_idlectivo = (
    SELECT i1.IDLectivo
      FROM fcmadm.inscripcion i1
      WHERE i1.IDDocumento = c.IDDocumento
      AND i1.IDTipoDoc = c.IDTipoDoc
      and i1.idlectivo = c.Cal_Lec_ID_Ex
      AND i1.Ins_Pla_ID != 0
      AND i1.Ins_Car_ID != 0
    )       
WHERE YEAR(c.fecha) >= 2014;

-- 6. Actualización para FCSADM
UPDATE `SIU-SIUM`.SIUM_fcsadm_calificacion c
SET 
   c.inscripcion_plan = (
    SELECT i1.Ins_Pla_ID
    FROM fcsadm.inscripcion i1
    WHERE i1.IDDocumento = c.IDDocumento
      AND i1.IDTipoDoc = c.IDTipoDoc
      and i1.idlectivo = c.Cal_Lec_ID_Ex
      AND i1.Ins_Pla_ID != 0
      AND i1.Ins_Car_ID != 0
    )       
  ,
  c.inscripcion_carrera = (
    SELECT i1.Ins_Car_ID
    FROM fcsadm.inscripcion i1
    WHERE i1.IDDocumento = c.IDDocumento
      AND i1.IDTipoDoc = c.IDTipoDoc
      and i1.idlectivo = c.Cal_Lec_ID_Ex
      AND i1.Ins_Pla_ID != 0
      AND i1.Ins_Car_ID != 0
    )       ,
  c.inscripcion_idlectivo = (
    SELECT i1.IDLectivo
      FROM fcsadm.inscripcion i1
      WHERE i1.IDDocumento = c.IDDocumento
      AND i1.IDTipoDoc = c.IDTipoDoc
      and i1.idlectivo = c.Cal_Lec_ID_Ex
      AND i1.Ins_Pla_ID != 0
      AND i1.Ins_Car_ID != 0
    )       
WHERE YEAR(c.fecha) >= 2014;











 

-- BUSCAMOS LA CARRERA DEL ESTUDIANTE Y PISAMOS LOS VALORES EN LA TABLA REGULARIDAD


-- FI
UPDATE `SIU-SIUM`.SIUM_fiadm_regularidad  c
SET 
  c._idplan_inscripcion = (
    SELECT i.Ins_Pla_ID
    FROM fiadm.inscripcion i
    WHERE i.IDDocumento = c.IDDocumento
      AND i.IDTipoDoc = c.IDTipoDoc
      and i.idlectivo = c.idlectivo
      AND i.Ins_Pla_ID != 0
      AND i.Ins_Car_ID != 0
      -- AND i.IDLectivo < 36
    ORDER BY i.IDLectivo DESC, i.Fecha DESC
    LIMIT 1
  ),
  c._idcarrera_inscripcion = (
    SELECT i.Ins_Car_ID
    FROM fiadm.inscripcion i
    WHERE i.IDDocumento = c.IDDocumento
      AND i.IDTipoDoc = c.IDTipoDoc
      and i.idlectivo = c.idlectivo
      AND i.Ins_Pla_ID != 0
      AND i.Ins_Car_ID != 0
    --  AND i.IDLectivo < 36
    ORDER BY i.IDLectivo DESC, i.Fecha DESC
    LIMIT 1
  ),
  c._geo_inscripcion = (
    SELECT i.IDLectivo
    FROM fiadm.inscripcion i
    WHERE i.IDDocumento = c.IDDocumento
      AND i.IDTipoDoc = c.IDTipoDoc
      and i.idlectivo = c.idlectivo
      AND i.Ins_Pla_ID != 0
      AND i.Ins_Car_ID != 0
    --  AND i.IDLectivo < 36
    ORDER BY i.IDLectivo DESC, i.Fecha DESC
    LIMIT 1
  )
WHERE  YEAR(c.fecha) >= 2014;




-- fce
UPDATE `SIU-SIUM`.SIUM_fceadm_regularidad  c
SET 
  c._idplan_inscripcion = (
    SELECT i.Ins_Pla_ID
    FROM fceadm.inscripcion i
    WHERE i.IDDocumento = c.IDDocumento
      AND i.IDTipoDoc = c.IDTipoDoc
      and i.idlectivo = c.idlectivo
      AND i.Ins_Pla_ID != 0
      AND i.Ins_Car_ID != 0
      -- AND i.IDLectivo < 36
    ORDER BY i.IDLectivo DESC, i.Fecha DESC
    LIMIT 1
  ),
  c._idcarrera_inscripcion = (
    SELECT i.Ins_Car_ID
    FROM fceadm.inscripcion i
    WHERE i.IDDocumento = c.IDDocumento
      AND i.IDTipoDoc = c.IDTipoDoc
      and i.idlectivo = c.idlectivo
      AND i.Ins_Pla_ID != 0
      AND i.Ins_Car_ID != 0
    --  AND i.IDLectivo < 36
    ORDER BY i.IDLectivo DESC, i.Fecha DESC
    LIMIT 1
  ),
  c._geo_inscripcion = (
    SELECT i.IDLectivo
    FROM fceadm.inscripcion i
    WHERE i.IDDocumento = c.IDDocumento
      AND i.IDTipoDoc = c.IDTipoDoc
      and i.idlectivo = c.idlectivo
      AND i.Ins_Pla_ID != 0
      AND i.Ins_Car_ID != 0
    --  AND i.IDLectivo < 36
    ORDER BY i.IDLectivo DESC, i.Fecha DESC
    LIMIT 1
  )
WHERE  YEAR(c.fecha) >= 2014;



-- FCJS
UPDATE `SIU-SIUM`.SIUM_fcjsadm_regularidad  c
SET 
  c._idplan_inscripcion = (
    SELECT i.Ins_Pla_ID
    FROM fcjsadm.inscripcion i
    WHERE i.IDDocumento = c.IDDocumento
      AND i.IDTipoDoc = c.IDTipoDoc
      and i.idlectivo = c.idlectivo
      AND i.Ins_Pla_ID != 0
      AND i.Ins_Car_ID != 0
      -- AND i.IDLectivo < 36
    ORDER BY i.IDLectivo DESC, i.Fecha DESC
    LIMIT 1
  ),
  c._idcarrera_inscripcion = (
    SELECT i.Ins_Car_ID
    FROM fcjsadm.inscripcion i
    WHERE i.IDDocumento = c.IDDocumento
      AND i.IDTipoDoc = c.IDTipoDoc
      and i.idlectivo = c.idlectivo
      AND i.Ins_Pla_ID != 0
      AND i.Ins_Car_ID != 0
    --  AND i.IDLectivo < 36
    ORDER BY i.IDLectivo DESC, i.Fecha DESC
    LIMIT 1
  ),
  c._geo_inscripcion = (
    SELECT i.IDLectivo
    FROM fcjsadm.inscripcion i
    WHERE i.IDDocumento = c.IDDocumento
      AND i.IDTipoDoc = c.IDTipoDoc
      and i.idlectivo = c.idlectivo
      AND i.Ins_Pla_ID != 0
      AND i.Ins_Car_ID != 0
    --  AND i.IDLectivo < 36
    ORDER BY i.IDLectivo DESC, i.Fecha DESC
    LIMIT 1
  )
WHERE  YEAR(c.fecha) >= 2014;





-- fauadm
UPDATE `SIU-SIUM`.SIUM_fauadm_regularidad  c
SET 
  c._idplan_inscripcion = (
    SELECT i.Ins_Pla_ID
    FROM fauadm.inscripcion i
    WHERE i.IDDocumento = c.IDDocumento
      AND i.IDTipoDoc = c.IDTipoDoc
      and i.idlectivo = c.idlectivo
      AND i.Ins_Pla_ID != 0
      AND i.Ins_Car_ID != 0
      -- AND i.IDLectivo < 36
    ORDER BY i.IDLectivo DESC, i.Fecha DESC
    LIMIT 1
  ),
  c._idcarrera_inscripcion = (
    SELECT i.Ins_Car_ID
    FROM fauadm.inscripcion i
    WHERE i.IDDocumento = c.IDDocumento
      AND i.IDTipoDoc = c.IDTipoDoc
      and i.idlectivo = c.idlectivo
      AND i.Ins_Pla_ID != 0
      AND i.Ins_Car_ID != 0
    --  AND i.IDLectivo < 36
    ORDER BY i.IDLectivo DESC, i.Fecha DESC
    LIMIT 1
  ),
  c._geo_inscripcion = (
    SELECT i.IDLectivo
    FROM fauadm.inscripcion i
    WHERE i.IDDocumento = c.IDDocumento
      AND i.IDTipoDoc = c.IDTipoDoc
      and i.idlectivo = c.idlectivo
      AND i.Ins_Pla_ID != 0
      AND i.Ins_Car_ID != 0
    --  AND i.IDLectivo < 36
    ORDER BY i.IDLectivo DESC, i.Fecha DESC
    LIMIT 1
  )
WHERE  YEAR(c.fecha) >= 2014;






-- fcsadm
UPDATE `SIU-SIUM`.SIUM_fcsadm_regularidad  c
SET 
  c._idplan_inscripcion = (
    SELECT i.Ins_Pla_ID
    FROM fcsadm.inscripcion i
    WHERE i.IDDocumento = c.IDDocumento
      AND i.IDTipoDoc = c.IDTipoDoc
      and i.idlectivo = c.idlectivo
      AND i.Ins_Pla_ID != 0
      AND i.Ins_Car_ID != 0
      -- AND i.IDLectivo < 36
    ORDER BY i.IDLectivo DESC, i.Fecha DESC
    LIMIT 1
  ),
  c._idcarrera_inscripcion = (
    SELECT i.Ins_Car_ID
    FROM fcsadm.inscripcion i
    WHERE i.IDDocumento = c.IDDocumento
      AND i.IDTipoDoc = c.IDTipoDoc
      and i.idlectivo = c.idlectivo
      AND i.Ins_Pla_ID != 0
      AND i.Ins_Car_ID != 0
    --  AND i.IDLectivo < 36
    ORDER BY i.IDLectivo DESC, i.Fecha DESC
    LIMIT 1
  ),
  c._geo_inscripcion = (
    SELECT i.IDLectivo
    FROM fcsadm.inscripcion i
    WHERE i.IDDocumento = c.IDDocumento
      AND i.IDTipoDoc = c.IDTipoDoc
      and i.idlectivo = c.idlectivo
      AND i.Ins_Pla_ID != 0
      AND i.Ins_Car_ID != 0
    --  AND i.IDLectivo < 36
    ORDER BY i.IDLectivo DESC, i.Fecha DESC
    LIMIT 1
  )
WHERE  YEAR(c.fecha) >= 2014;





-- fcmadm
UPDATE `SIU-SIUM`.SIUM_fcmadm_regularidad  c
SET 
  c._idplan_inscripcion = (
    SELECT i.Ins_Pla_ID
    FROM fcmadm.inscripcion i
    WHERE i.IDDocumento = c.IDDocumento
      AND i.IDTipoDoc = c.IDTipoDoc
      and i.idlectivo = c.idlectivo
      AND i.Ins_Pla_ID != 0
      AND i.Ins_Car_ID != 0
      -- AND i.IDLectivo < 36
    ORDER BY i.IDLectivo DESC, i.Fecha DESC
    LIMIT 1
  ),
  c._idcarrera_inscripcion = (
    SELECT i.Ins_Car_ID
    FROM fcmadm.inscripcion i
    WHERE i.IDDocumento = c.IDDocumento
      AND i.IDTipoDoc = c.IDTipoDoc
      and i.idlectivo = c.idlectivo
      AND i.Ins_Pla_ID != 0
      AND i.Ins_Car_ID != 0
    --  AND i.IDLectivo < 36
    ORDER BY i.IDLectivo DESC, i.Fecha DESC
    LIMIT 1
  ),
  c._geo_inscripcion = (
    SELECT i.IDLectivo
    FROM fcmadm.inscripcion i
    WHERE i.IDDocumento = c.IDDocumento
      AND i.IDTipoDoc = c.IDTipoDoc
      and i.idlectivo = c.idlectivo
      AND i.Ins_Pla_ID != 0
      AND i.Ins_Car_ID != 0
    --  AND i.IDLectivo < 36
    ORDER BY i.IDLectivo DESC, i.Fecha DESC
    LIMIT 1
  )
WHERE  YEAR(c.fecha) >= 2014;







PASOS PARA EXPORTAR
1. generara mig_periodos_lectivos
2. genera mig_comisiones
3. generar mig_actas_examen
4. generar mig_actas_examen_detalle