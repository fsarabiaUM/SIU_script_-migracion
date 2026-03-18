
update `SIU-SIUM`.SIUM_fiadm_calificacion  set
inscripcion_carrera  = null,
inscripcion_plan  = null,
inscripcion_idlectivo  = null
where IDFacultad  = 1
and Cal_Equivalencia  = 1
and Cal_Pase  = 0


  update `SIU-SIUM`.SIUM_fceadm_calificacion  set
  inscripcion_carrera  = null,
  inscripcion_plan  = null,
  inscripcion_idlectivo  = null
  where IDFacultad  = 5
  and Cal_Equivalencia  = 1
  and Cal_Pase  = 0



  update `SIU-SIUM`.SIUM_fcmadm_calificacion  set
  inscripcion_carrera  = null,
  inscripcion_plan  = null,
  inscripcion_idlectivo  = null
  where IDFacultad  = 14
  and Cal_Equivalencia  = 1
  and Cal_Pase  = 0


  
  update `SIU-SIUM`.SIUM_fcsadm_calificacion  set
  inscripcion_carrera  = null,
  inscripcion_plan  = null,
  inscripcion_idlectivo  = null
  where IDFacultad  = 4
  and Cal_Equivalencia  = 1
  and Cal_Pase  = 0


update `SIU-SIUM`.SIUM_fcjsadm_calificacion  set
inscripcion_carrera  = null,
inscripcion_plan  = null,
inscripcion_idlectivo  = null
where IDFacultad  = 3
and Cal_Equivalencia  = 1
and Cal_Pase  = 0




-- Marcamos como equivalencias las materias que no son equivalencias


update  `SIU-SIUM`.SIUM_fiadm_calificacion set
Cal_Equivalencia  = 1
where IDFacultad  = 1
and Cal_Equivalencia  = 0 and Cal_Pase  = 0
and Cal_Lec_ID_Ex  = 0

  update  `SIU-SIUM`.SIUM_fceadm_calificacion set
  Cal_Equivalencia  = 1
  where IDFacultad  = 5
  and Cal_Equivalencia  = 0 and Cal_Pase  = 0
  and Cal_Lec_ID_Ex  = 0

  update  `SIU-SIUM`.SIUM_fcmadm_calificacion set
  Cal_Equivalencia  = 1
  where IDFacultad  = 14
  and Cal_Equivalencia  = 0 and Cal_Pase  = 0
  and Cal_Lec_ID_Ex  = 0


  update  `SIU-SIUM`.SIUM_fcsadm_calificacion set
  Cal_Equivalencia  = 1
  where IDFacultad  = 4
  and Cal_Equivalencia  = 0 and Cal_Pase  = 0
  and Cal_Lec_ID_Ex  = 0


update  `SIU-SIUM`.SIUM_fiadm_calificacion set
Cal_Equivalencia  = 1
where IDFacultad  = 3
and Cal_Equivalencia  = 0 and Cal_Pase  = 0
and Cal_Lec_ID_Ex  = 0


-- ----------------------------------------------------------------------------------------------------- ---------------------------------------------------------------------------------------------------

-- 1. Actualización para FIADM
UPDATE `SIU-SIUM`.SIUM_fiadm_calificacion c
SET 
  c.inscripcion_plan = (
    SELECT i1.Ins_Pla_ID
    FROM SIUM_fiadm_inscripcion i1
    WHERE i1.IDDocumento = c.IDDocumento
      AND i1.IDTipoDoc = c.IDTipoDoc
      and i1.idlectivo = c.Cal_Lec_ID_Ex
      AND i1.Ins_Pla_ID != 0
      AND i1.Ins_Car_ID != 0
    )       
  ,
  c.inscripcion_carrera = (
    SELECT i1.Ins_Car_ID
    FROM SIUM_fiadm_inscripcion i1
    WHERE i1.IDDocumento = c.IDDocumento
      AND i1.IDTipoDoc = c.IDTipoDoc
      and i1.idlectivo = c.Cal_Lec_ID_Ex
      AND i1.Ins_Pla_ID != 0
      AND i1.Ins_Car_ID != 0
    )       ,
  c.inscripcion_idlectivo = (
    SELECT i1.IDLectivo
      FROM SIUM_fiadm_inscripcion i1
      WHERE i1.IDDocumento = c.IDDocumento
      AND i1.IDTipoDoc = c.IDTipoDoc
      and i1.idlectivo = c.Cal_Lec_ID_Ex
      AND i1.Ins_Pla_ID != 0
      AND i1.Ins_Car_ID != 0
    )       
  
  UPDATE `SIU-SIUM`.SIUM_fiadm_calificacion AS a
  SET 
      inscripcion_idlectivo = (
          SELECT x.IDLectivo 
          FROM SIUM_fiadm_inscripcion x 
          WHERE x.IDFacultad = a.IDFacultad 
            AND x.Ins_Pla_ID = a.IDPlan 
            AND x.IDDocumento = a.IDDocumento 
            AND x.IDTipoDoc = a.IDTipoDoc 
            AND x.Fecha >= a.fecha 
          ORDER BY x.Fecha 
          LIMIT 1
      ),
      inscripcion_carrera = (
          SELECT x.Ins_Car_ID 
          FROM SIUM_fiadm_inscripcion x 
          WHERE x.IDFacultad = a.IDFacultad 
            AND x.Ins_Pla_ID = a.IDPlan 
            AND x.IDDocumento = a.IDDocumento 
            AND x.IDTipoDoc = a.IDTipoDoc 
            AND x.Fecha >= a.fecha 
          ORDER BY x.Fecha 
          LIMIT 1
      ),
      inscripcion_plan = (
          SELECT x.Ins_Pla_ID 
          FROM SIUM_fiadm_inscripcion x 
          WHERE x.IDFacultad = a.IDFacultad 
            AND x.Ins_Pla_ID = a.IDPlan 
            AND x.IDDocumento = a.IDDocumento 
            AND x.IDTipoDoc = a.IDTipoDoc 
            AND x.Fecha >= a.fecha 
          ORDER BY x.Fecha 
          LIMIT 1
      )
  WHERE a.Cal_Equivalencia = 1
    AND a.Cal_Pase = 0
    AND a.fecha > '1999-12-31'
    AND EXISTS (
      SELECT 1 
      FROM SIUM_fiadm_inscripcion x 
      WHERE x.IDFacultad = a.IDFacultad 
        AND x.Ins_Pla_ID = a.IDPlan 
        AND x.IDDocumento = a.IDDocumento 
        AND x.IDTipoDoc = a.IDTipoDoc 
        AND x.Fecha >= a.fecha
    );
  
  UPDATE `SIU-SIUM`.SIUM_fiadm_calificacion AS a
  SET 
      inscripcion_idlectivo = (
          SELECT x.IDLectivo 
          FROM SIUM_fiadm_inscripcion x 
          WHERE x.IDFacultad = a.IDFacultad 
            AND x.Ins_Pla_ID = a.IDPlan 
            AND x.IDDocumento = a.IDDocumento 
            AND x.IDTipoDoc = a.IDTipoDoc 
            AND x.Fecha <= a.fecha 
          ORDER BY x.Fecha  desc
          LIMIT 1
      ),
      inscripcion_carrera = (
          SELECT x.Ins_Car_ID 
          FROM SIUM_fiadm_inscripcion x 
          WHERE x.IDFacultad = a.IDFacultad 
            AND x.Ins_Pla_ID = a.IDPlan 
            AND x.IDDocumento = a.IDDocumento 
            AND x.IDTipoDoc = a.IDTipoDoc 
            AND x.Fecha <= a.fecha 
          ORDER BY x.Fecha desc
          LIMIT 1
      ),
      inscripcion_plan = (
          SELECT x.Ins_Pla_ID 
          FROM SIUM_fiadm_inscripcion x 
          WHERE x.IDFacultad = a.IDFacultad 
            AND x.Ins_Pla_ID = a.IDPlan 
            AND x.IDDocumento = a.IDDocumento 
            AND x.IDTipoDoc = a.IDTipoDoc 
            AND x.Fecha <= a.fecha 
          ORDER BY x.Fecha desc
          LIMIT 1
      )
  WHERE a.Cal_Equivalencia = 1
    AND a.Cal_Pase = 0
    AND a.fecha > '1999-12-31'
    and a.inscripcion_carrera  is null
    AND EXISTS (
      SELECT 1 
      FROM SIUM_fiadm_inscripcion x 
      WHERE x.IDFacultad = a.IDFacultad 
        AND x.Ins_Pla_ID = a.IDPlan 
        AND x.IDDocumento = a.IDDocumento 
        AND x.IDTipoDoc = a.IDTipoDoc 
        AND x.Fecha <= a.fecha
    );
    
-- ---------------------------------------------------------------------------------------------------
 -- 1. Actualización para FCJS
UPDATE `SIU-SIUM`.SIUM_fcjsadm_calificacion c
SET 
  c.inscripcion_plan = (
    SELECT i1.Ins_Pla_ID
    FROM SIUM_fcjsadm_inscripcion i1
    WHERE i1.IDDocumento = c.IDDocumento
      AND i1.IDTipoDoc = c.IDTipoDoc
      and i1.idlectivo = c.Cal_Lec_ID_Ex
      AND i1.Ins_Pla_ID != 0
      AND i1.Ins_Car_ID != 0
    )       
  ,
  c.inscripcion_carrera = (
    SELECT i1.Ins_Car_ID
    FROM SIUM_fcjsadm_inscripcion i1
    WHERE i1.IDDocumento = c.IDDocumento
      AND i1.IDTipoDoc = c.IDTipoDoc
      and i1.idlectivo = c.Cal_Lec_ID_Ex
      AND i1.Ins_Pla_ID != 0
      AND i1.Ins_Car_ID != 0
    )       ,
  c.inscripcion_idlectivo = (
    SELECT i1.IDLectivo
      FROM SIUM_fcjsadm_inscripcion i1
      WHERE i1.IDDocumento = c.IDDocumento
      AND i1.IDTipoDoc = c.IDTipoDoc
      and i1.idlectivo = c.Cal_Lec_ID_Ex
      AND i1.Ins_Pla_ID != 0
      AND i1.Ins_Car_ID != 0
    )       ;
  
  UPDATE `SIU-SIUM`.SIUM_fcjsadm_calificacion AS a
  SET 
      inscripcion_idlectivo = (
          SELECT x.IDLectivo 
          FROM SIUM_fcjsadm_inscripcion x 
          WHERE x.IDFacultad = a.IDFacultad 
            AND x.Ins_Pla_ID = a.IDPlan 
            AND x.IDDocumento = a.IDDocumento 
            AND x.IDTipoDoc = a.IDTipoDoc 
            AND x.Fecha >= a.fecha 
          ORDER BY x.Fecha 
          LIMIT 1
      ),
      inscripcion_carrera = (
          SELECT x.Ins_Car_ID 
          FROM SIUM_fcjsadm_inscripcion x 
          WHERE x.IDFacultad = a.IDFacultad 
            AND x.Ins_Pla_ID = a.IDPlan 
            AND x.IDDocumento = a.IDDocumento 
            AND x.IDTipoDoc = a.IDTipoDoc 
            AND x.Fecha >= a.fecha 
          ORDER BY x.Fecha 
          LIMIT 1
      ),
      inscripcion_plan = (
          SELECT x.Ins_Pla_ID 
          FROM SIUM_fcjsadm_inscripcion x 
          WHERE x.IDFacultad = a.IDFacultad 
            AND x.Ins_Pla_ID = a.IDPlan 
            AND x.IDDocumento = a.IDDocumento 
            AND x.IDTipoDoc = a.IDTipoDoc 
            AND x.Fecha >= a.fecha 
          ORDER BY x.Fecha 
          LIMIT 1
      )
  WHERE a.Cal_Equivalencia = 1
    AND a.Cal_Pase = 0
    AND a.fecha > '1999-12-31'
    AND EXISTS (
      SELECT 1 
      FROM SIUM_fcjsadm_inscripcion x 
      WHERE x.IDFacultad = a.IDFacultad 
        AND x.Ins_Pla_ID = a.IDPlan 
        AND x.IDDocumento = a.IDDocumento 
        AND x.IDTipoDoc = a.IDTipoDoc 
        AND x.Fecha >= a.fecha
    )     ;
  
  UPDATE `SIU-SIUM`.SIUM_fcjsadm_calificacion AS a
  SET 
      inscripcion_idlectivo = (
          SELECT x.IDLectivo 
          FROM SIUM_fcjsadm_inscripcion x 
          WHERE x.IDFacultad = a.IDFacultad 
            AND x.Ins_Pla_ID = a.IDPlan 
            AND x.IDDocumento = a.IDDocumento 
            AND x.IDTipoDoc = a.IDTipoDoc 
            AND x.Fecha <= a.fecha 
          ORDER BY x.Fecha  desc
          LIMIT 1
      ),
      inscripcion_carrera = (
          SELECT x.Ins_Car_ID 
          FROM SIUM_fcjsadm_inscripcion x 
          WHERE x.IDFacultad = a.IDFacultad 
            AND x.Ins_Pla_ID = a.IDPlan 
            AND x.IDDocumento = a.IDDocumento 
            AND x.IDTipoDoc = a.IDTipoDoc 
            AND x.Fecha <= a.fecha 
          ORDER BY x.Fecha desc
          LIMIT 1
      ),
      inscripcion_plan = (
          SELECT x.Ins_Pla_ID 
          FROM SIUM_fcjsadm_inscripcion x 
          WHERE x.IDFacultad = a.IDFacultad 
            AND x.Ins_Pla_ID = a.IDPlan 
            AND x.IDDocumento = a.IDDocumento 
            AND x.IDTipoDoc = a.IDTipoDoc 
            AND x.Fecha <= a.fecha 
          ORDER BY x.Fecha desc
          LIMIT 1
      )
  WHERE a.Cal_Equivalencia = 1
    AND a.Cal_Pase = 0
    AND a.fecha > '1999-12-31'
    and a.inscripcion_carrera  is null
    AND EXISTS (
      SELECT 1 
      FROM SIUM_fcjsadm_inscripcion x 
      WHERE x.IDFacultad = a.IDFacultad 
        AND x.Ins_Pla_ID = a.IDPlan 
        AND x.IDDocumento = a.IDDocumento 
        AND x.IDTipoDoc = a.IDTipoDoc 
        AND x.Fecha <= a.fecha
    );


    UPDATE `SIU-SIUM`.SIUM_fcjsadm_calificacion AS a
SET 
    inscripcion_idlectivo = (
        SELECT x.IDLectivo 
        FROM fcjsadm.inscripcion x 
        WHERE x.IDFacultad = a.IDFacultad 
          AND x.Ins_Pla_ID = a.IDPlan 
          AND x.IDDocumento = a.IDDocumento 
          AND x.IDTipoDoc = a.IDTipoDoc 
          AND x.Fecha >= a.fecha 
        ORDER BY x.Fecha 
        LIMIT 1
    ),
    inscripcion_carrera = (
        SELECT x.Ins_Car_ID 
        FROM fcjsadm.inscripcion x 
        WHERE x.IDFacultad = a.IDFacultad 
          AND x.Ins_Pla_ID = a.IDPlan 
          AND x.IDDocumento = a.IDDocumento 
          AND x.IDTipoDoc = a.IDTipoDoc 
          AND x.Fecha >= a.fecha 
        ORDER BY x.Fecha 
        LIMIT 1
    ),
    inscripcion_plan = (
        SELECT x.Ins_Pla_ID 
        FROM fcjsadm.inscripcion x 
        WHERE x.IDFacultad = a.IDFacultad 
          AND x.Ins_Pla_ID = a.IDPlan 
          AND x.IDDocumento = a.IDDocumento 
          AND x.IDTipoDoc = a.IDTipoDoc 
          AND x.Fecha >= a.fecha 
        ORDER BY x.Fecha 
        LIMIT 1
    )
WHERE   a.Cal_Pase = 1 and a.inscripcion_carrera is null and a.inscripcion_idlectivo  is null and a.inscripcion_plan  is null
  AND a.fecha > '1999-12-31'
  AND EXISTS (
    SELECT 1 
    FROM fcjsadm.inscripcion x 
    WHERE x.IDFacultad = a.IDFacultad 
      AND x.Ins_Pla_ID = a.IDPlan 
      AND x.IDDocumento = a.IDDocumento 
      AND x.IDTipoDoc = a.IDTipoDoc 
      AND x.Fecha >= a.fecha
  );
 
UPDATE `SIU-SIUM`.SIUM_fcjsadm_calificacion AS a
SET 
    inscripcion_idlectivo = (
        SELECT x.IDLectivo 
        FROM fcjsadm.inscripcion x 
        WHERE x.IDFacultad = a.IDFacultad 
          AND x.Ins_Pla_ID = a.IDPlan 
          AND x.IDDocumento = a.IDDocumento 
          AND x.IDTipoDoc = a.IDTipoDoc 
          AND x.Fecha <= a.fecha 
        ORDER BY x.Fecha  desc
        LIMIT 1
    ),
    inscripcion_carrera = (
        SELECT x.Ins_Car_ID 
        FROM fcjsadm.inscripcion x 
        WHERE x.IDFacultad = a.IDFacultad 
          AND x.Ins_Pla_ID = a.IDPlan 
          AND x.IDDocumento = a.IDDocumento 
          AND x.IDTipoDoc = a.IDTipoDoc 
          AND x.Fecha <= a.fecha 
        ORDER BY x.Fecha desc
        LIMIT 1
    ),
    inscripcion_plan = (
        SELECT x.Ins_Pla_ID 
        FROM fcjsadm.inscripcion x 
        WHERE x.IDFacultad = a.IDFacultad 
          AND x.Ins_Pla_ID = a.IDPlan 
          AND x.IDDocumento = a.IDDocumento 
          AND x.IDTipoDoc = a.IDTipoDoc 
          AND x.Fecha <= a.fecha 
        ORDER BY x.Fecha desc
        LIMIT 1
    )
WHERE   a.Cal_Pase = 1 and a.inscripcion_carrera is null and a.inscripcion_idlectivo  is null and a.inscripcion_plan  is null
  AND a.fecha > '1999-12-31'
   AND EXISTS (
    SELECT 1 
    FROM fcjsadm.inscripcion x 
    WHERE x.IDFacultad = a.IDFacultad 
      AND x.Ins_Pla_ID = a.IDPlan 
      AND x.IDDocumento = a.IDDocumento 
      AND x.IDTipoDoc = a.IDTipoDoc 
      AND x.Fecha <= a.fecha
  );


-- ----------------------------------------------------------------------------------------------------- ---------------------------------------------------------------------------------------------------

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
  
  UPDATE `SIU-SIUM`.SIUM_fceadm_calificacion AS a
  SET 
      inscripcion_idlectivo = (
          SELECT x.IDLectivo 
          FROM fceadm.inscripcion x 
          WHERE x.IDFacultad = a.IDFacultad 
            AND x.Ins_Pla_ID = a.IDPlan 
            AND x.IDDocumento = a.IDDocumento 
            AND x.IDTipoDoc = a.IDTipoDoc 
            AND x.Fecha >= a.fecha 
          ORDER BY x.Fecha 
          LIMIT 1
      ),
      inscripcion_carrera = (
          SELECT x.Ins_Car_ID 
          FROM fceadm.inscripcion x 
          WHERE x.IDFacultad = a.IDFacultad 
            AND x.Ins_Pla_ID = a.IDPlan 
            AND x.IDDocumento = a.IDDocumento 
            AND x.IDTipoDoc = a.IDTipoDoc 
            AND x.Fecha >= a.fecha 
          ORDER BY x.Fecha 
          LIMIT 1
      ),
      inscripcion_plan = (
          SELECT x.Ins_Pla_ID 
          FROM fceadm.inscripcion x 
          WHERE x.IDFacultad = a.IDFacultad 
            AND x.Ins_Pla_ID = a.IDPlan 
            AND x.IDDocumento = a.IDDocumento 
            AND x.IDTipoDoc = a.IDTipoDoc 
            AND x.Fecha >= a.fecha 
          ORDER BY x.Fecha 
          LIMIT 1
      )
  WHERE a.Cal_Equivalencia = 1
    AND a.Cal_Pase = 0
    AND a.fecha > '1999-12-31'
    AND EXISTS (
      SELECT 1 
      FROM fceadm.inscripcion x 
      WHERE x.IDFacultad = a.IDFacultad 
        AND x.Ins_Pla_ID = a.IDPlan 
        AND x.IDDocumento = a.IDDocumento 
        AND x.IDTipoDoc = a.IDTipoDoc 
        AND x.Fecha >= a.fecha
    );
  
  UPDATE `SIU-SIUM`.SIUM_fceadm_calificacion AS a
  SET 
      inscripcion_idlectivo = (
          SELECT x.IDLectivo 
          FROM fceadm.inscripcion x 
          WHERE x.IDFacultad = a.IDFacultad 
            AND x.Ins_Pla_ID = a.IDPlan 
            AND x.IDDocumento = a.IDDocumento 
            AND x.IDTipoDoc = a.IDTipoDoc 
            AND x.Fecha <= a.fecha 
          ORDER BY x.Fecha  desc
          LIMIT 1
      ),
      inscripcion_carrera = (
          SELECT x.Ins_Car_ID 
          FROM fceadm.inscripcion x 
          WHERE x.IDFacultad = a.IDFacultad 
            AND x.Ins_Pla_ID = a.IDPlan 
            AND x.IDDocumento = a.IDDocumento 
            AND x.IDTipoDoc = a.IDTipoDoc 
            AND x.Fecha <= a.fecha 
          ORDER BY x.Fecha desc
          LIMIT 1
      ),
      inscripcion_plan = (
          SELECT x.Ins_Pla_ID 
          FROM fceadm.inscripcion x 
          WHERE x.IDFacultad = a.IDFacultad 
            AND x.Ins_Pla_ID = a.IDPlan 
            AND x.IDDocumento = a.IDDocumento 
            AND x.IDTipoDoc = a.IDTipoDoc 
            AND x.Fecha <= a.fecha 
          ORDER BY x.Fecha desc
          LIMIT 1
      )
  WHERE a.Cal_Equivalencia = 1
    AND a.Cal_Pase = 0
    AND a.fecha > '1999-12-31'
    and a.inscripcion_carrera  is null
    AND EXISTS (
      SELECT 1 
      FROM fceadm.inscripcion x 
      WHERE x.IDFacultad = a.IDFacultad 
        AND x.Ins_Pla_ID = a.IDPlan 
        AND x.IDDocumento = a.IDDocumento 
        AND x.IDTipoDoc = a.IDTipoDoc 
        AND x.Fecha <= a.fecha
    );


--nuevo cambio hay que hacer siempre !!!
-- FCE
UPDATE `SIU-SIUM`.SIUM_fceadm_calificacion AS a
SET 
    inscripcion_idlectivo = (
        SELECT x.IDLectivo 
        FROM fceadm.inscripcion x 
        WHERE x.IDFacultad = a.IDFacultad 
          AND x.Ins_Pla_ID = a.IDPlan 
          AND x.IDDocumento = a.IDDocumento 
          AND x.IDTipoDoc = a.IDTipoDoc 
          AND x.Fecha >= a.fecha 
        ORDER BY x.Fecha 
        LIMIT 1
    ),
    inscripcion_carrera = (
        SELECT x.Ins_Car_ID 
        FROM fceadm.inscripcion x 
        WHERE x.IDFacultad = a.IDFacultad 
          AND x.Ins_Pla_ID = a.IDPlan 
          AND x.IDDocumento = a.IDDocumento 
          AND x.IDTipoDoc = a.IDTipoDoc 
          AND x.Fecha >= a.fecha 
        ORDER BY x.Fecha 
        LIMIT 1
    ),
    inscripcion_plan = (
        SELECT x.Ins_Pla_ID 
        FROM fceadm.inscripcion x 
        WHERE x.IDFacultad = a.IDFacultad 
          AND x.Ins_Pla_ID = a.IDPlan 
          AND x.IDDocumento = a.IDDocumento 
          AND x.IDTipoDoc = a.IDTipoDoc 
          AND x.Fecha >= a.fecha 
        ORDER BY x.Fecha 
        LIMIT 1
    )
WHERE   a.Cal_Pase = 1 and a.inscripcion_carrera is null and a.inscripcion_idlectivo  is null and a.inscripcion_plan  is null
  AND a.fecha > '1999-12-31'
  AND EXISTS (
    SELECT 1 
    FROM fceadm.inscripcion x 
    WHERE x.IDFacultad = a.IDFacultad 
      AND x.Ins_Pla_ID = a.IDPlan 
      AND x.IDDocumento = a.IDDocumento 
      AND x.IDTipoDoc = a.IDTipoDoc 
      AND x.Fecha >= a.fecha
  );
 
UPDATE `SIU-SIUM`.SIUM_fceadm_calificacion AS a
SET 
    inscripcion_idlectivo = (
        SELECT x.IDLectivo 
        FROM fceadm.inscripcion x 
        WHERE x.IDFacultad = a.IDFacultad 
          AND x.Ins_Pla_ID = a.IDPlan 
          AND x.IDDocumento = a.IDDocumento 
          AND x.IDTipoDoc = a.IDTipoDoc 
          AND x.Fecha <= a.fecha 
        ORDER BY x.Fecha  desc
        LIMIT 1
    ),
    inscripcion_carrera = (
        SELECT x.Ins_Car_ID 
        FROM fceadm.inscripcion x 
        WHERE x.IDFacultad = a.IDFacultad 
          AND x.Ins_Pla_ID = a.IDPlan 
          AND x.IDDocumento = a.IDDocumento 
          AND x.IDTipoDoc = a.IDTipoDoc 
          AND x.Fecha <= a.fecha 
        ORDER BY x.Fecha desc
        LIMIT 1
    ),
    inscripcion_plan = (
        SELECT x.Ins_Pla_ID 
        FROM fceadm.inscripcion x 
        WHERE x.IDFacultad = a.IDFacultad 
          AND x.Ins_Pla_ID = a.IDPlan 
          AND x.IDDocumento = a.IDDocumento 
          AND x.IDTipoDoc = a.IDTipoDoc 
          AND x.Fecha <= a.fecha 
        ORDER BY x.Fecha desc
        LIMIT 1
    )
WHERE   a.Cal_Pase = 1 and a.inscripcion_carrera is null and a.inscripcion_idlectivo  is null and a.inscripcion_plan  is null
  AND a.fecha > '1999-12-31'
   AND EXISTS (
    SELECT 1 
    FROM fceadm.inscripcion x 
    WHERE x.IDFacultad = a.IDFacultad 
      AND x.Ins_Pla_ID = a.IDPlan 
      AND x.IDDocumento = a.IDDocumento 
      AND x.IDTipoDoc = a.IDTipoDoc 
      AND x.Fecha <= a.fecha
  );








-- 1. Actualización para FCS

-- ---------------------------------------------------------------------------------------------------

UPDATE `SIU-SIUM`.SIUM_fcsadm_calificacion c
SET 
  c.inscripcion_plan = (
    SELECT i1.Ins_Pla_ID
    FROM SIUM_fcsadm_inscripcion i1
    WHERE i1.IDDocumento = c.IDDocumento
      AND i1.IDTipoDoc = c.IDTipoDoc
      and i1.idlectivo = c.Cal_Lec_ID_Ex
      AND i1.Ins_Pla_ID != 0
      AND i1.Ins_Car_ID != 0
    )       
  ,
  c.inscripcion_carrera = (
    SELECT i1.Ins_Car_ID
    FROM SIUM_fcsadm_inscripcion i1
    WHERE i1.IDDocumento = c.IDDocumento
      AND i1.IDTipoDoc = c.IDTipoDoc
      and i1.idlectivo = c.Cal_Lec_ID_Ex
      AND i1.Ins_Pla_ID != 0
      AND i1.Ins_Car_ID != 0
    )       ,
  c.inscripcion_idlectivo = (
    SELECT i1.IDLectivo
      FROM SIUM_fcsadm_inscripcion i1
      WHERE i1.IDDocumento = c.IDDocumento
      AND i1.IDTipoDoc = c.IDTipoDoc
      and i1.idlectivo = c.Cal_Lec_ID_Ex
      AND i1.Ins_Pla_ID != 0
      AND i1.Ins_Car_ID != 0
    )       
  
  UPDATE `SIU-SIUM`.SIUM_fcsadm_calificacion AS a
  SET 
      inscripcion_idlectivo = (
          SELECT x.IDLectivo 
          FROM SIUM_fcsadm_inscripcion x 
          WHERE x.IDFacultad = a.IDFacultad 
            AND x.Ins_Pla_ID = a.IDPlan 
            AND x.IDDocumento = a.IDDocumento 
            AND x.IDTipoDoc = a.IDTipoDoc 
            AND x.Fecha >= a.fecha 
          ORDER BY x.Fecha 
          LIMIT 1
      ),
      inscripcion_carrera = (
          SELECT x.Ins_Car_ID 
          FROM SIUM_fcsadm_inscripcion x 
          WHERE x.IDFacultad = a.IDFacultad 
            AND x.Ins_Pla_ID = a.IDPlan 
            AND x.IDDocumento = a.IDDocumento 
            AND x.IDTipoDoc = a.IDTipoDoc 
            AND x.Fecha >= a.fecha 
          ORDER BY x.Fecha 
          LIMIT 1
      ),
      inscripcion_plan = (
          SELECT x.Ins_Pla_ID 
          FROM SIUM_fcsadm_inscripcion x 
          WHERE x.IDFacultad = a.IDFacultad 
            AND x.Ins_Pla_ID = a.IDPlan 
            AND x.IDDocumento = a.IDDocumento 
            AND x.IDTipoDoc = a.IDTipoDoc 
            AND x.Fecha >= a.fecha 
          ORDER BY x.Fecha 
          LIMIT 1
      )
  WHERE a.Cal_Equivalencia = 1
    AND a.Cal_Pase = 0
    AND a.fecha > '1999-12-31'
    AND EXISTS (
      SELECT 1 
      FROM SIUM_fcsadm_inscripcion x 
      WHERE x.IDFacultad = a.IDFacultad 
        AND x.Ins_Pla_ID = a.IDPlan 
        AND x.IDDocumento = a.IDDocumento 
        AND x.IDTipoDoc = a.IDTipoDoc 
        AND x.Fecha >= a.fecha
    );
  
  UPDATE `SIU-SIUM`.SIUM_fcsadm_calificacion AS a
  SET 
      inscripcion_idlectivo = (
          SELECT x.IDLectivo 
          FROM SIUM_fcsadm_inscripcion x 
          WHERE x.IDFacultad = a.IDFacultad 
            AND x.Ins_Pla_ID = a.IDPlan 
            AND x.IDDocumento = a.IDDocumento 
            AND x.IDTipoDoc = a.IDTipoDoc 
            AND x.Fecha <= a.fecha 
          ORDER BY x.Fecha  desc
          LIMIT 1
      ),
      inscripcion_carrera = (
          SELECT x.Ins_Car_ID 
          FROM SIUM_fcsadm_inscripcion x 
          WHERE x.IDFacultad = a.IDFacultad 
            AND x.Ins_Pla_ID = a.IDPlan 
            AND x.IDDocumento = a.IDDocumento 
            AND x.IDTipoDoc = a.IDTipoDoc 
            AND x.Fecha <= a.fecha 
          ORDER BY x.Fecha desc
          LIMIT 1
      ),
      inscripcion_plan = (
          SELECT x.Ins_Pla_ID 
          FROM SIUM_fcsadm_inscripcion x 
          WHERE x.IDFacultad = a.IDFacultad 
            AND x.Ins_Pla_ID = a.IDPlan 
            AND x.IDDocumento = a.IDDocumento 
            AND x.IDTipoDoc = a.IDTipoDoc 
            AND x.Fecha <= a.fecha 
          ORDER BY x.Fecha desc
          LIMIT 1
      )
  WHERE a.Cal_Equivalencia = 1
    AND a.Cal_Pase = 0
    AND a.fecha > '1999-12-31'
    and a.inscripcion_carrera  is null
    AND EXISTS (
      SELECT 1 
      FROM SIUM_fcsadm_inscripcion x 
      WHERE x.IDFacultad = a.IDFacultad 
        AND x.Ins_Pla_ID = a.IDPlan 
        AND x.IDDocumento = a.IDDocumento 
        AND x.IDTipoDoc = a.IDTipoDoc 
        AND x.Fecha <= a.fecha
    );








    -- ---------------------------------------------------------------------------------------------------
    -- ---------------------------------------------------------------------------------------------------
  -- 3. Actualización para FCMADM
       -- 2. Actualización para FCMADM 

       IMPORTANTE MEDICAS - Cambiar carreras
fase 1 - anterior al lectivo 35  ( 2022 ), se establece plan anterior
update `SIU-SIUM`.SIUM_fcmadm_inscripcion  set 
	Ins_Pla_ID   = 2
	, Ins_Car_ID  = 2
where Ins_Pla_ID   = 5
and Ins_Car_ID  = 1
and IDLectivo  <=34


update `SIU-SIUM`.SIUM_fcmadm_inscripcion  set 
	Ins_Pla_ID   = 2
	, Ins_Car_ID  = 2
where Ins_Pla_ID   = 5
and Ins_Car_ID  = 1
and IDLectivo = 35
and curso <> 1


fase 2 todos los que son de segundo en adelante pero no arrancaron en primero en el lectivo 35 ( 2022 )
UPDATE `SIU-SIUM`.SIUM_fcmadm_inscripcion AS t1
LEFT JOIN (
    SELECT DISTINCT iddocumento 
    FROM `SIU-SIUM`.SIUM_fcmadm_inscripcion 
    WHERE Ins_Pla_ID = 5
        AND Ins_Car_ID = 1
        AND curso = 1
        AND IDLectivo = 35
) AS t2 ON t1.IDDocumento = t2.iddocumento
SET 
    t1.Ins_Pla_ID = 2,
    t1.Ins_Car_ID = 2
WHERE t1.Ins_Pla_ID = 5
    AND t1.Ins_Car_ID = 1
    AND t1.curso > 2
    AND t1.IDLectivo = 36
    AND t2.iddocumento IS NULL;














UPDATE `SIU-SIUM`.SIUM_fcmadm_calificacion c SET  c.inscripcion_plan = ( SELECT
i1.Ins_Pla_ID FROM `SIU-SIUM`.SIUM_fcmadm_inscripcion i1 WHERE i1.IDDocumento = c.IDDocumento AND i1.IDTipoDoc =
c.IDTipoDoc and i1.idlectivo = c.Cal_Lec_ID_Ex AND i1.Ins_Pla_ID != 0 AND i1.Ins_Car_ID != 0 )        ,
c.inscripcion_carrera = ( SELECT i1.Ins_Car_ID FROM `SIU-SIUM`.SIUM_fcmadm_inscripcion i1 WHERE i1.IDDocumento =
c.IDDocumento AND i1.IDTipoDoc = c.IDTipoDoc and i1.idlectivo = c.Cal_Lec_ID_Ex AND i1.Ins_Pla_ID != 0 AND i1.Ins_Car_ID
!= 0 ), c.inscripcion_idlectivo = ( SELECT i1.IDLectivo FROM `SIU-SIUM`.SIUM_fcmadm_inscripcion i1 WHERE
i1.IDDocumento = c.IDDocumento AND i1.IDTipoDoc = c.IDTipoDoc and i1.idlectivo = c.Cal_Lec_ID_Ex AND i1.Ins_Pla_ID != 0
AND i1.Ins_Car_ID != 0 );



UPDATE `SIU-SIUM`.SIUM_fcmadm_calificacion AS a SET inscripcion_idlectivo = (SELECT x.IDLectivo FROM `SIU-SIUM`.SIUM_fcmadm_inscripcion x 
WHERE x.IDFacultad = a.IDFacultad AND x.Ins_Pla_ID = a.IDPlan AND x.IDDocumento = a.IDDocumento AND x.IDTipoDoc = a.IDTipoDoc AND x.Fecha >= a.fecha ORDER BY x.Fecha LIMIT 1),
inscripcion_carrera = (SELECT x.Ins_Car_ID FROM `SIU-SIUM`.SIUM_fcmadm_inscripcion x WHERE x.IDFacultad = a.IDFacultad 
AND x.Ins_Pla_ID = a.IDPlan AND x.IDDocumento = a.IDDocumento AND x.IDTipoDoc = a.IDTipoDoc AND x.Fecha >= a.fecha ORDER BY x.Fecha LIMIT 1),
inscripcion_plan = (SELECT x.Ins_Pla_ID FROM `SIU-SIUM`.SIUM_fcmadm_inscripcion x WHERE x.IDFacultad = a.IDFacultad AND x.Ins_Pla_ID = a.IDPlan 
AND x.IDDocumento = a.IDDocumento AND x.IDTipoDoc = a.IDTipoDoc AND x.Fecha >= a.fecha ORDER BY x.Fecha LIMIT 1)
WHERE a.Cal_Equivalencia = 1 AND a.Cal_Pase = 0 AND a.fecha > '1999-12-31'
AND EXISTS ( SELECT 1 FROM `SIU-SIUM`.SIUM_fcmadm_inscripcion x WHERE x.IDFacultad = a.IDFacultad AND x.Ins_Pla_ID = a.IDPlan AND x.IDDocumento = a.IDDocumento 
AND x.IDTipoDoc = a.IDTipoDoc AND x.Fecha >= a.fecha );
  


UPDATE `SIU-SIUM`.SIUM_fcmadm_calificacion AS a SET inscripcion_idlectivo = (SELECT x.IDLectivo FROM `SIU-SIUM`.SIUM_fcmadm_inscripcion x WHERE x.IDFacultad = a.IDFacultad AND x.Ins_Pla_ID = a.IDPlan AND x.IDDocumento = a.IDDocumento AND x.IDTipoDoc = a.IDTipoDoc AND x.Fecha <= a.fecha ORDER BY x.Fecha  desc LIMIT 1),
inscripcion_carrera = (SELECT x.Ins_Car_ID FROM `SIU-SIUM`.SIUM_fcmadm_inscripcion x WHERE x.IDFacultad = a.IDFacultad AND x.Ins_Pla_ID = a.IDPlan AND x.IDDocumento = a.IDDocumento AND x.IDTipoDoc = a.IDTipoDoc AND x.Fecha <= a.fecha ORDER BY x.Fecha desc LIMIT 1),
inscripcion_plan = (SELECT x.Ins_Pla_ID FROM `SIU-SIUM`.SIUM_fcmadm_inscripcion x WHERE x.IDFacultad = a.IDFacultad AND x.Ins_Pla_ID = a.IDPlan AND x.IDDocumento = a.IDDocumento AND x.IDTipoDoc = a.IDTipoDoc AND x.Fecha <= a.fecha ORDER BY x.Fecha desc LIMIT 1 )
WHERE a.Cal_Equivalencia = 1 AND a.Cal_Pase = 0 AND a.fecha > '1999-12-31' and a.inscripcion_carrera  is null AND EXISTS (
SELECT 1 FROM `SIU-SIUM`.SIUM_fcmadm_inscripcion x WHERE x.IDFacultad = a.IDFacultad AND x.Ins_Pla_ID = a.IDPlan AND x.IDDocumento = a.IDDocumento 
AND x.IDTipoDoc = a.IDTipoDoc AND x.Fecha <= a.fecha);


-- nuevo cambio hay que hacer siempre !!!
-- FCM

UPDATE `SIU-SIUM`.SIUM_fcmadm_calificacion AS a SET  inscripcion_idlectivo = (SELECT x.IDLectivo FROM `SIU-SIUM`.SIUM_fcmadm_inscripcion x 
WHERE x.IDFacultad = a.IDFacultad AND x.Ins_Pla_ID = a.IDPlan AND x.IDDocumento = a.IDDocumento AND x.IDTipoDoc = a.IDTipoDoc AND x.Fecha >= a.fecha ORDER BY x.Fecha LIMIT 1),
inscripcion_carrera = (SELECT x.Ins_Car_ID FROM `SIU-SIUM`.SIUM_fcmadm_inscripcion x WHERE x.IDFacultad = a.IDFacultad 
AND x.Ins_Pla_ID = a.IDPlan AND x.IDDocumento = a.IDDocumento  AND x.IDTipoDoc = a.IDTipoDoc AND x.Fecha >= a.fecha ORDER BY x.Fecha LIMIT 1),
inscripcion_plan = (SELECT x.Ins_Pla_ID FROM `SIU-SIUM`.SIUM_fcmadm_inscripcion x WHERE x.IDFacultad = a.IDFacultad 
AND x.Ins_Pla_ID = a.IDPlan AND x.IDDocumento = a.IDDocumento AND x.IDTipoDoc = a.IDTipoDoc AND x.Fecha >= a.fecha ORDER BY x.Fecha LIMIT 1)
WHERE a.Cal_Pase = 1 and a.inscripcion_carrera is null and a.inscripcion_idlectivo  is null and a.inscripcion_plan  is null
AND a.fecha > '1999-12-31' AND EXISTS (SELECT 1 FROM `SIU-SIUM`.SIUM_fcmadm_inscripcion x WHERE x.IDFacultad = a.IDFacultad 
AND x.Ins_Pla_ID = a.IDPlan AND x.IDDocumento = a.IDDocumento AND x.IDTipoDoc = a.IDTipoDoc AND x.Fecha >= a.fecha);
 

UPDATE `SIU-SIUM`.SIUM_fcmadm_calificacion AS a SET inscripcion_idlectivo = (SELECT x.IDLectivo FROM `SIU-SIUM`.SIUM_fcmadm_inscripcion x WHERE x.IDFacultad = a.IDFacultad AND x.Ins_Pla_ID = a.IDPlan AND x.IDDocumento = a.IDDocumento AND x.IDTipoDoc = a.IDTipoDoc AND x.Fecha <= a.fecha ORDER BY x.Fecha  desc LIMIT 1),
 inscripcion_carrera = (SELECT x.Ins_Car_ID FROM `SIU-SIUM`.SIUM_fcmadm_inscripcion x WHERE x.IDFacultad = a.IDFacultad AND x.Ins_Pla_ID = a.IDPlan AND x.IDDocumento = a.IDDocumento AND x.IDTipoDoc = a.IDTipoDoc AND x.Fecha <= a.fecha ORDER BY x.Fecha desc LIMIT 1),
 inscripcion_plan = (SELECT x.Ins_Pla_ID FROM `SIU-SIUM`.SIUM_fcmadm_inscripcion x WHERE x.IDFacultad = a.IDFacultad AND x.Ins_Pla_ID = a.IDPlan AND x.IDDocumento = a.IDDocumento AND x.IDTipoDoc = a.IDTipoDoc AND x.Fecha <= a.fecha ORDER BY x.Fecha desc LIMIT 1)
WHERE   a.Cal_Pase = 1 and a.inscripcion_carrera is null and a.inscripcion_idlectivo  is null and a.inscripcion_plan  is null
 AND a.fecha > '1999-12-31' AND EXISTS (SELECT 1 FROM `SIU-SIUM`.SIUM_fcmadm_inscripcion x WHERE x.IDFacultad = a.IDFacultad AND x.Ins_Pla_ID = a.IDPlan AND x.IDDocumento = a.IDDocumento AND x.IDTipoDoc = a.IDTipoDoc AND x.Fecha <= a.fecha);


                                        


-- nuevo cambio hay que hacer siempre !!!
-- FCS
UPDATE
	`SIU-SIUM`.SIUM_fcsadm_calificacion AS a SET
	inscripcion_idlectivo = (
	SELECT
		x.IDLectivo
	FROM
		`SIU-SIUM`.SIUM_fcsadm_inscripcion x
	WHERE
		x.IDFacultad = a.IDFacultad
		AND x.Ins_Pla_ID = a.IDPlan
		AND x.IDDocumento = a.IDDocumento
		AND x.IDTipoDoc = a.IDTipoDoc
		AND x.Fecha >= a.fecha
	ORDER BY
		x.Fecha
	LIMIT 1),
	inscripcion_carrera = (
	SELECT
		x.Ins_Car_ID
	FROM
		`SIU-SIUM`.SIUM_fcsadm_inscripcion x
	WHERE
		x.IDFacultad = a.IDFacultad
		AND x.Ins_Pla_ID = a.IDPlan
		AND x.IDDocumento = a.IDDocumento
		AND x.IDTipoDoc = a.IDTipoDoc
		AND x.Fecha >= a.fecha
	ORDER BY
		x.Fecha
	LIMIT 1),
	inscripcion_plan = (
	SELECT
		x.Ins_Pla_ID
	FROM
		`SIU-SIUM`.SIUM_fcsadm_inscripcion x
	WHERE
		x.IDFacultad = a.IDFacultad
		AND x.Ins_Pla_ID = a.IDPlan
		AND x.IDDocumento = a.IDDocumento
		AND x.IDTipoDoc = a.IDTipoDoc
		AND x.Fecha >= a.fecha
	ORDER BY
		x.Fecha
	LIMIT 1)
WHERE
	a.Cal_Pase = 1
	and a.inscripcion_carrera is null
	and a.inscripcion_idlectivo is null
	and a.inscripcion_plan is null
	AND a.fecha > '1999-12-31'
	AND EXISTS (
	SELECT
		1
	FROM
		`SIU-SIUM`.SIUM_fcsadm_inscripcion x
	WHERE
		x.IDFacultad = a.IDFacultad
		AND x.Ins_Pla_ID = a.IDPlan
		AND x.IDDocumento = a.IDDocumento
		AND x.IDTipoDoc = a.IDTipoDoc
		AND x.Fecha >= a.fecha);


UPDATE
	`SIU-SIUM`.SIUM_fcsadm_calificacion AS a SET
	inscripcion_idlectivo = (
	SELECT
		x.IDLectivo
	FROM
		`SIU-SIUM`.SIUM_fcsadm_inscripcion x
	WHERE
		x.IDFacultad = a.IDFacultad
		AND x.Ins_Pla_ID = a.IDPlan
		AND x.IDDocumento = a.IDDocumento
		AND x.IDTipoDoc = a.IDTipoDoc
		AND x.Fecha <= a.fecha
	ORDER BY
		x.Fecha desc
	LIMIT 1),
	inscripcion_carrera = (
	SELECT
		x.Ins_Car_ID
	FROM
		`SIU-SIUM`.SIUM_fcsadm_inscripcion x
	WHERE
		x.IDFacultad = a.IDFacultad
		AND x.Ins_Pla_ID = a.IDPlan
		AND x.IDDocumento = a.IDDocumento
		AND x.IDTipoDoc = a.IDTipoDoc
		AND x.Fecha <= a.fecha
	ORDER BY
		x.Fecha desc
	LIMIT 1),
	inscripcion_plan = (
	SELECT
		x.Ins_Pla_ID
	FROM
		`SIU-SIUM`.SIUM_fcsadm_inscripcion x
	WHERE
		x.IDFacultad = a.IDFacultad
		AND x.Ins_Pla_ID = a.IDPlan
		AND x.IDDocumento = a.IDDocumento
		AND x.IDTipoDoc = a.IDTipoDoc
		AND x.Fecha <= a.fecha
	ORDER BY
		x.Fecha desc
	LIMIT 1)
WHERE
	a.Cal_Pase = 1
	and a.inscripcion_carrera is null
	and a.inscripcion_idlectivo is null
	and a.inscripcion_plan is null
	AND a.fecha > '1999-12-31'
	AND EXISTS (
	SELECT
		1
	FROM
		`SIU-SIUM`.SIUM_fcsadm_inscripcion x
	WHERE
		x.IDFacultad = a.IDFacultad
		AND x.Ins_Pla_ID = a.IDPlan
		AND x.IDDocumento = a.IDDocumento
		AND x.IDTipoDoc = a.IDTipoDoc
		AND x.Fecha <= a.fecha);



-- ------------------------------------------------------------------------------------------------
 

 

-- ---------------------------------------------------------------------------------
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
WHERE  YEAR(c.fecha) >= 2000;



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
WHERE  YEAR(c.fecha) >= 2000;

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
WHERE  YEAR(c.fecha) >= 2000;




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
WHERE  YEAR(c.fecha) >= 2000;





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
WHERE  YEAR(c.fecha) >= 2000;




-- fcmadm
UPDATE `SIU-SIUM`.SIUM_fcmadm_regularidad  c
SET 
  c._idplan_inscripcion = (
    SELECT i.Ins_Pla_ID
    FROM SIUM_fcmadm_inscripcion i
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
    FROM SIUM_fcmadm_inscripcion i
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
    FROM SIUM_fcmadm_inscripcion i
    WHERE i.IDDocumento = c.IDDocumento
      AND i.IDTipoDoc = c.IDTipoDoc
      and i.idlectivo = c.idlectivo
      AND i.Ins_Pla_ID != 0
      AND i.Ins_Car_ID != 0
    --  AND i.IDLectivo < 36
    ORDER BY i.IDLectivo DESC, i.Fecha DESC
    LIMIT 1
  )
WHERE  YEAR(c.fecha) >= 2000;
 