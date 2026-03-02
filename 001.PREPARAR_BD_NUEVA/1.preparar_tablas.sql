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


-- TRUNCATE TABLE `SIU-SIUM`.SIUM_fiadm_regularidad;
-- TRUNCATE TABLE `SIU-SIUM`.SIUM_fiadm_inscripcion;
-- TRUNCATE TABLE `SIU-SIUM`.SIUM_fiadm_calificacion;

-- TRUNCATE TABLE `SIU-SIUM`.SIUM_fceadm_regularidad;
-- TRUNCATE TABLE `SIU-SIUM`.SIUM_fceadm_inscripcion;
-- TRUNCATE TABLE `SIU-SIUM`.SIUM_fceadm_calificacion;

-- TRUNCATE TABLE `SIU-SIUM`.SIUM_fcjsadm_regularidad;
-- TRUNCATE TABLE `SIU-SIUM`.SIUM_fcjsadm_inscripcion;
-- TRUNCATE TABLE `SIU-SIUM`.SIUM_fcjsadm_calificacion;

-- TRUNCATE TABLE `SIU-SIUM`.SIUM_fauadm_regularidad;
-- TRUNCATE TABLE `SIU-SIUM`.SIUM_fauadm_inscripcion;
-- TRUNCATE TABLE `SIU-SIUM`.SIUM_fauadm_calificacion;

-- TRUNCATE TABLE `SIU-SIUM`.SIUM_fcmadm_regularidad;
-- TRUNCATE TABLE `SIU-SIUM`.SIUM_fcmadm_inscripcion;
-- TRUNCATE TABLE `SIU-SIUM`.SIUM_fcmadm_calificacion;

-- TRUNCATE TABLE `SIU-SIUM`.SIUM_fcsadm_regularidad;
-- TRUNCATE TABLE `SIU-SIUM`.SIUM_fcsadm_inscripcion;
-- TRUNCATE TABLE `SIU-SIUM`.SIUM_fcsadm_calificacion;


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

-- Indices para Calificaciones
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





