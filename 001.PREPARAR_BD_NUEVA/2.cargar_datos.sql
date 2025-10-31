-- delete from `SIU-SIUM`.SIUM_fiadm_regularidad
-- delete from `SIU-SIUM`.SIUM_fiadm_inscripcion
-- delete from `SIU-SIUM`.SIUM_fiadm_calificacion
INSERT INTO `SIU-SIUM`.SIUM_fiadm_regularidad SELECT * FROM fiadm.regularidad where IDFacultad = 1;
INSERT INTO `SIU-SIUM`.SIUM_fiadm_inscripcion SELECT * FROM fiadm.inscripcion where IDFacultad = 1;
INSERT INTO `SIU-SIUM`.SIUM_fiadm_calificacion SELECT * FROM fiadm.calificacion where IDFacultad = 1;

-- delete from `SIU-SIUM`.SIUM_fceadm_regularidad
-- delete from `SIU-SIUM`.SIUM_fceadm_inscripcion
-- delete from `SIU-SIUM`.SIUM_fceadm_calificacion
INSERT INTO `SIU-SIUM`.SIUM_fceadm_regularidad SELECT * FROM fceadm.regularidad where IDFacultad = 5;
INSERT INTO `SIU-SIUM`.SIUM_fceadm_inscripcion SELECT * FROM fceadm.inscripcion where IDFacultad = 5;
INSERT INTO `SIU-SIUM`.SIUM_fceadm_calificacion SELECT * FROM fceadm.calificacion where IDFacultad = 5;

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
INSERT INTO `SIU-SIUM`.SIUM_fcmadm_regularidad SELECT * FROM fcmadm.regularidad where IDFacultad = 14;
INSERT INTO `SIU-SIUM`.SIUM_fcmadm_inscripcion SELECT * FROM fcmadm.inscripcion where IDFacultad = 14;
INSERT INTO `SIU-SIUM`.SIUM_fcmadm_calificacion SELECT * FROM fcmadm.calificacion where IDFacultad = 14;

-- delete from `SIU-SIUM`.SIUM_fcsadm_regularidad
-- delete from `SIU-SIUM`.SIUM_fcsadm_inscripcion
-- delete from `SIU-SIUM`.SIUM_fcsadm_calificacion
INSERT INTO `SIU-SIUM`.SIUM_fcsadm_regularidad SELECT * FROM fcsadm.regularidad where IDFacultad = 4;
INSERT INTO `SIU-SIUM`.SIUM_fcsadm_inscripcion SELECT * FROM fcsadm.inscripcion where IDFacultad = 4;
INSERT INTO `SIU-SIUM`.SIUM_fcsadm_calificacion SELECT * FROM fcsadm.calificacion where IDFacultad = 4;
