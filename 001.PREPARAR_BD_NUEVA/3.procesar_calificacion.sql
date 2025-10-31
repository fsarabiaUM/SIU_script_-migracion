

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
-- WHERE YEAR(c.fecha) >= 2014;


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
-- WHERE YEAR(c.fecha) >= 2014;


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
-- WHERE YEAR(c.fecha) >= 2014;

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
-- WHERE YEAR(c.fecha) >= 2014;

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
-- WHERE YEAR(c.fecha) >= 2014;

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
-- WHERE YEAR(c.fecha) >= 2014;











 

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






 