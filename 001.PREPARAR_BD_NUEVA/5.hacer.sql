--  Cargamos equivalencias que deberian ser equivalencias
 
 -- FI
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
-- ------------------------------------------------------------------------------------------

  -- FE
 UPDATE `SIU-SIUM`.SIUM_fceadm_calificacion AS a
INNER JOIN fceadm.lectivo AS lectivo
  ON a.fecha BETWEEN lectivo.fecini AND lectivo.fecfin
SET a.Cal_Lec_ID_Ex = lectivo.IDLectivo
WHERE a.IDFacultad = 5
  AND a.Cal_Equivalencia = 1
  AND a.Cal_Pase = 0
  AND a.Cal_Lec_ID_Ex = 0;
  
  UPDATE `SIU-SIUM`.SIUM_fceadm_calificacion AS a
INNER JOIN fceadm.lectivo AS lectivo
  ON a.fecha BETWEEN lectivo.fecini AND lectivo.fecfin
SET a.Cal_Lec_ID_Ex = lectivo.IDLectivo
WHERE a.IDFacultad = 5
  AND a.Cal_Equivalencia = 0
  AND a.Cal_Pase = 1
  AND a.Cal_Lec_ID_Ex = 0;
-- ------------------------------------------------------------------------------------------

  -- FCJS
  UPDATE `SIU-SIUM`.SIUM_fcjsadm_calificacion AS a
INNER JOIN fcjsadm.lectivo AS lectivo
  ON a.fecha BETWEEN lectivo.fecini AND lectivo.fecfin
SET a.Cal_Lec_ID_Ex = lectivo.IDLectivo
WHERE a.IDFacultad = 3
  AND a.Cal_Equivalencia = 1
  AND a.Cal_Pase = 0
  AND a.Cal_Lec_ID_Ex = 0;

UPDATE `SIU-SIUM`.SIUM_fcjsadm_calificacion AS a
INNER JOIN fcjsadm.lectivo AS lectivo
  ON a.fecha BETWEEN lectivo.fecini AND lectivo.fecfin
SET a.Cal_Lec_ID_Ex = lectivo.IDLectivo
WHERE a.IDFacultad = 3
  AND a.Cal_Equivalencia = 0
  AND a.Cal_Pase = 1
  AND a.Cal_Lec_ID_Ex = 0;

  -- FAUD
 -- FAUD
 UPDATE `SIU-SIUM`.SIUM_fauadm_calificacion AS a
INNER JOIN fauadm.lectivo AS lectivo
  ON a.fecha BETWEEN lectivo.fecini AND lectivo.fecfin
SET a.Cal_Lec_ID_Ex = lectivo.IDLectivo
WHERE a.IDFacultad = 2
  AND a.Cal_Equivalencia = 1
  AND a.Cal_Pase = 0
  AND a.Cal_Lec_ID_Ex = 0;
  
  UPDATE `SIU-SIUM`.SIUM_fauadm_calificacion AS a
INNER JOIN fauadm.lectivo AS lectivo
  ON a.fecha BETWEEN lectivo.fecini AND lectivo.fecfin
SET a.Cal_Lec_ID_Ex = lectivo.IDLectivo
WHERE a.IDFacultad = 2
  AND a.Cal_Equivalencia = 0
  AND a.Cal_Pase = 1
  AND a.Cal_Lec_ID_Ex = 0;

  -- FCM
 
 UPDATE `SIU-SIUM`.SIUM_fcmadm_calificacion AS a
INNER JOIN fcmadm.lectivo AS lectivo
  ON a.fecha BETWEEN lectivo.fecini AND lectivo.fecfin
SET a.Cal_Lec_ID_Ex = lectivo.IDLectivo
WHERE a.IDFacultad = 14
  AND a.Cal_Equivalencia = 1
  AND a.Cal_Pase = 0
  AND a.Cal_Lec_ID_Ex = 0;
  
  UPDATE `SIU-SIUM`.SIUM_fcmadm_calificacion AS a
INNER JOIN fcmadm.lectivo AS lectivo
  ON a.fecha BETWEEN lectivo.fecini AND lectivo.fecfin
SET a.Cal_Lec_ID_Ex = lectivo.IDLectivo
WHERE a.IDFacultad = 14
  AND a.Cal_Equivalencia = 0
  AND a.Cal_Pase = 1
  AND a.Cal_Lec_ID_Ex = 0;

  
  -- FCS
  UPDATE `SIU-SIUM`.SIUM_fcsadm_calificacion AS a
INNER JOIN fcsadm.lectivo AS lectivo
  ON a.fecha BETWEEN lectivo.fecini AND lectivo.fecfin
SET a.Cal_Lec_ID_Ex = lectivo.IDLectivo
WHERE a.IDFacultad = 4
  AND a.Cal_Equivalencia = 1
  AND a.Cal_Pase = 0
  AND a.Cal_Lec_ID_Ex = 0;

UPDATE `SIU-SIUM`.SIUM_fcsadm_calificacion AS a
INNER JOIN fcsadm.lectivo AS lectivo
  ON a.fecha BETWEEN lectivo.fecini AND lectivo.fecfin
SET a.Cal_Lec_ID_Ex = lectivo.IDLectivo
WHERE a.IDFacultad = 4
  AND a.Cal_Equivalencia = 0
  AND a.Cal_Pase = 1
  AND a.Cal_Lec_ID_Ex = 0;