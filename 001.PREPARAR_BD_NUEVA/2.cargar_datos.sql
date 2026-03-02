-- delete from `SIU-SIUM`.SIUM_fiadm_regularidad
-- delete from `SIU-SIUM`.SIUM_fiadm_inscripcion
-- delete from `SIU-SIUM`.SIUM_fiadm_calificacion
INSERT INTO `SIU-SIUM`.SIUM_fiadm_regularidad SELECT * FROM fiadm.regularidad where IDFacultad = 1;
INSERT INTO `SIU-SIUM`.SIUM_fiadm_inscripcion SELECT * FROM fiadm.inscripcion where IDFacultad = 1;
INSERT INTO `SIU-SIUM`.SIUM_fiadm_calificacion SELECT * FROM fiadm.calificacion where IDFacultad = 1;

-- delete from `SIU-SIUM`.SIUM_fceadm_regularidad
-- delete from `SIU-SIUM`.SIUM_fceadm_inscripcion
-- delete from `SIU-SIUM`.SIUM_fceadm_calificacion
INSERT INTO `SIU-SIUM`.SIUM_fceadm_regularidad(
IDDocumento,IDTipoDoc,IDLectivo,IDFacultad,IDPlan,IDMateria,fecha,Reg_Externa,Reg_Observ,Reg_Impresa,Reg_Vencimiento,Reg_ID) 
SELECT IDDocumento, IDTipoDoc, IDLectivo, IDFacultad, IDPlan, IDMateria, fecha, Reg_Externa, Reg_Observ, Reg_Impresa, Reg_Vencimiento, Reg_ID
FROM fceadm.regularidad where IDFacultad = 5;

INSERT INTO `SIU-SIUM`.SIUM_fceadm_inscripcion(IDFacultad
,IDDocumento,IDTipoDoc,IDLectivo,Fecha,Chequera,Matricula,Factura,Curso,Ins_Pla_ID,Ins_Car_ID,Ins_Geo_ID
,Ins_Asentado,Ins_Provisoria,Ins_Barras,Ins_Cohorte,Ins_Remota,Ins_Imprimir,Ins_Edad,Ins_Observaciones
,Ins_OffsetPago,Ins_Libre,Ins_Div_ID,Ins_Debe_Matricula,Ins_ID,created,updated) 
SELECT IDFacultad, IDDocumento, IDTipoDoc, IDLectivo, Fecha, Chequera, Matricula, Factura, Curso, Ins_Pla_ID, Ins_Car_ID, Ins_Geo_ID, Ins_Asentado, Ins_Provisoria, Ins_Barras, Ins_Cohorte, Ins_Remota, Ins_Imprimir, Ins_Edad, Ins_Observaciones, Ins_OffsetPago, Ins_Libre, Ins_Div_ID, Ins_Debe_Matricula, Ins_ID, created, updated
FROM fceadm.inscripcion where IDFacultad = 5;

INSERT INTO `SIU-SIUM`.SIUM_fceadm_calificacion(IDDocumento
,IDTipoDoc,IDFacultad,IDPlan,IDMateria,fecha,calif,libro,folio,Cal_Promociona,Cal_Equivalencia,automatica,Cal_Pase
,Cal_Geo_ID,Cal_Lec_ID_Rg,Cal_Lec_ID_Ex,Cal_Lla_ID_Ex,Cal_Calif_Esc,id) 
SELECT IDDocumento, IDTipoDoc, IDFacultad, IDPlan, IDMateria, fecha, calif, libro, folio, Cal_Promociona, Cal_Equivalencia, automatica, Cal_Pase, Cal_Geo_ID, Cal_Lec_ID_Rg, Cal_Lec_ID_Ex, Cal_Lla_ID_Ex, Cal_Calif_Esc, id FROM fceadm.calificacion where IDFacultad = 5;

-- delete from `SIU-SIUM`.SIUM_fcjsadm_regularidad
-- delete from `SIU-SIUM`.SIUM_fcjsadm_inscripcion
-- delete from `SIU-SIUM`.SIUM_fcjsadm_calificacion
INSERT INTO `SIU-SIUM`.SIUM_fcjsadm_regularidad SELECT * FROM fcjsadm.regularidad where IDFacultad = 3;
INSERT INTO `SIU-SIUM`.SIUM_fcjsadm_inscripcion SELECT * FROM fcjsadm.inscripcion where IDFacultad = 3;
INSERT INTO `SIU-SIUM`.SIUM_fcjsadm_calificacion SELECT * FROM fcjsadm.calificacion where IDFacultad = 3;

-- delete from `SIU-SIUM`.SIUM_fauadm_regularidad
-- delete from `SIU-SIUM`.SIUM_fauadm_inscripcion
-- delete from `SIU-SIUM`.SIUM_fauadm_calificacion
INSERT INTO `SIU-SIUM`.SIUM_fauadm_regularidad SELECT * FROM fauadm.regularidad where IDFacultad = 2;
INSERT INTO `SIU-SIUM`.SIUM_fauadm_inscripcion SELECT * FROM fauadm.inscripcion where IDFacultad = 2;
INSERT INTO `SIU-SIUM`.SIUM_fauadm_calificacion SELECT * FROM fauadm.calificacion where IDFacultad = 2;

-- delete from `SIU-SIUM`.SIUM_fcmadm_regularidad
-- delete from `SIU-SIUM`.SIUM_fcmadm_inscripcion
-- delete from `SIU-SIUM`.SIUM_fcmadm_calificacion
INSERT INTO `SIU-SIUM`.SIUM_fcmadm_regularidad(
IDDocumento,IDTipoDoc,IDLectivo,IDFacultad,IDPlan,IDMateria,fecha,Reg_Externa,Reg_Observ,Reg_Impresa,Reg_Vencimiento,Reg_ID) 
SELECT IDDocumento, IDTipoDoc, IDLectivo, IDFacultad, IDPlan, IDMateria, fecha, Reg_Externa, Reg_Observ, Reg_Impresa, Reg_Vencimiento, Reg_ID
FROM fcmadm.regularidad where IDFacultad = 14;

INSERT INTO `SIU-SIUM`.SIUM_fcmadm_inscripcion(IDFacultad
,IDDocumento,IDTipoDoc,IDLectivo,Fecha,Chequera,Matricula,Factura,Curso,Ins_Pla_ID,Ins_Car_ID,Ins_Geo_ID
,Ins_Asentado,Ins_Provisoria,Ins_Barras,Ins_Cohorte,Ins_Remota,Ins_Imprimir,Ins_Edad,Ins_Observaciones
,Ins_OffsetPago,Ins_Libre,Ins_Div_ID,Ins_Debe_Matricula,Ins_ID,created,updated) 
SELECT IDFacultad, IDDocumento, IDTipoDoc, IDLectivo, Fecha, Chequera, Matricula, Factura, Curso, Ins_Pla_ID, Ins_Car_ID, Ins_Geo_ID, Ins_Asentado, Ins_Provisoria, Ins_Barras, Ins_Cohorte, Ins_Remota, Ins_Imprimir, Ins_Edad, Ins_Observaciones, Ins_OffsetPago, Ins_Libre, Ins_Div_ID, Ins_Debe_Matricula, Ins_ID, created, updated
FROM fcmadm.inscripcion where IDFacultad = 14;

INSERT INTO `SIU-SIUM`.SIUM_fcmadm_calificacion(IDDocumento
,IDTipoDoc,IDFacultad,IDPlan,IDMateria,fecha,calif,libro,folio,Cal_Promociona,Cal_Equivalencia,automatica,Cal_Pase
,Cal_Geo_ID,Cal_Lec_ID_Rg,Cal_Lec_ID_Ex,Cal_Lla_ID_Ex,Cal_Calif_Esc,id) 
SELECT IDDocumento, IDTipoDoc, IDFacultad, IDPlan, IDMateria, fecha, calif, libro, folio, Cal_Promociona, Cal_Equivalencia, automatica, Cal_Pase, Cal_Geo_ID, Cal_Lec_ID_Rg, Cal_Lec_ID_Ex, Cal_Lla_ID_Ex, Cal_Calif_Esc, id
FROM fcmadm.calificacion where IDFacultad = 14;


-- delete from `SIU-SIUM`.SIUM_fcsadm_regularidad
-- delete from `SIU-SIUM`.SIUM_fcsadm_inscripcion
-- delete from `SIU-SIUM`.SIUM_fcsadm_calificacion
INSERT INTO `SIU-SIUM`.SIUM_fcsadm_regularidad SELECT * FROM fcsadm.regularidad where IDFacultad = 4;
INSERT INTO `SIU-SIUM`.SIUM_fcsadm_inscripcion SELECT * FROM fcsadm.inscripcion where IDFacultad = 4;
INSERT INTO `SIU-SIUM`.SIUM_fcsadm_calificacion SELECT * FROM fcsadm.calificacion where IDFacultad = 4;
