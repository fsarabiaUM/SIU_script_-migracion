-- FI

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
            )       ;
  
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
            )     ;
  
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
        WHERE   a.Cal_Pase = 1 and a.inscripcion_carrera is null and a.inscripcion_idlectivo  is null and a.inscripcion_plan  is null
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
      WHERE   a.Cal_Pase = 1 and a.inscripcion_carrera is null and a.inscripcion_idlectivo  is null and a.inscripcion_plan  is null
        AND a.fecha > '1999-12-31'
        AND EXISTS (
          SELECT 1 
          FROM SIUM_fiadm_inscripcion x 
          WHERE x.IDFacultad = a.IDFacultad 
            AND x.Ins_Pla_ID = a.IDPlan 
            AND x.IDDocumento = a.IDDocumento 
            AND x.IDTipoDoc = a.IDTipoDoc 
            AND x.Fecha <= a.fecha
        );






-- FCE
UPDATE `SIU-SIUM`.SIUM_fceadm_calificacion c
        SET 
          c.inscripcion_plan = (
            SELECT i1.Ins_Pla_ID
            FROM SIUM_fceadm_inscripcion i1
            WHERE i1.IDDocumento = c.IDDocumento
              AND i1.IDTipoDoc = c.IDTipoDoc
              and i1.idlectivo = c.Cal_Lec_ID_Ex
              AND i1.Ins_Pla_ID != 0
              AND i1.Ins_Car_ID != 0
            )       
          ,
          c.inscripcion_carrera = (
            SELECT i1.Ins_Car_ID
            FROM SIUM_fceadm_inscripcion i1
            WHERE i1.IDDocumento = c.IDDocumento
              AND i1.IDTipoDoc = c.IDTipoDoc
              and i1.idlectivo = c.Cal_Lec_ID_Ex
              AND i1.Ins_Pla_ID != 0
              AND i1.Ins_Car_ID != 0
            )       ,
          c.inscripcion_idlectivo = (
            SELECT i1.IDLectivo
              FROM SIUM_fceadm_inscripcion i1
              WHERE i1.IDDocumento = c.IDDocumento
              AND i1.IDTipoDoc = c.IDTipoDoc
              and i1.idlectivo = c.Cal_Lec_ID_Ex
              AND i1.Ins_Pla_ID != 0
              AND i1.Ins_Car_ID != 0
            )       ;
  
UPDATE `SIU-SIUM`.SIUM_fceadm_calificacion AS a
          SET 
              inscripcion_idlectivo = (
                  SELECT x.IDLectivo 
                  FROM SIUM_fceadm_inscripcion x 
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
                  FROM SIUM_fceadm_inscripcion x 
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
                  FROM SIUM_fceadm_inscripcion x 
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
              FROM SIUM_fceadm_inscripcion x 
              WHERE x.IDFacultad = a.IDFacultad 
                AND x.Ins_Pla_ID = a.IDPlan 
                AND x.IDDocumento = a.IDDocumento 
                AND x.IDTipoDoc = a.IDTipoDoc 
                AND x.Fecha >= a.fecha
            )     ;
  
UPDATE `SIU-SIUM`.SIUM_fceadm_calificacion AS a
          SET 
              inscripcion_idlectivo = (
                  SELECT x.IDLectivo 
                  FROM SIUM_fceadm_inscripcion x 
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
                  FROM SIUM_fceadm_inscripcion x 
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
                  FROM SIUM_fceadm_inscripcion x 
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
              FROM SIUM_fceadm_inscripcion x 
              WHERE x.IDFacultad = a.IDFacultad 
                AND x.Ins_Pla_ID = a.IDPlan 
                AND x.IDDocumento = a.IDDocumento 
                AND x.IDTipoDoc = a.IDTipoDoc 
                AND x.Fecha <= a.fecha
            );


UPDATE `SIU-SIUM`.SIUM_fceadm_calificacion AS a
        SET 
            inscripcion_idlectivo = (
                SELECT x.IDLectivo 
                FROM SIUM_fceadm_inscripcion x 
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
                FROM SIUM_fceadm_inscripcion x 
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
                FROM SIUM_fceadm_inscripcion x 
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
            FROM SIUM_fceadm_inscripcion x 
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
              FROM SIUM_fceadm_inscripcion x 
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
              FROM SIUM_fceadm_inscripcion x 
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
              FROM SIUM_fceadm_inscripcion x 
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
          FROM SIUM_fceadm_inscripcion x 
          WHERE x.IDFacultad = a.IDFacultad 
            AND x.Ins_Pla_ID = a.IDPlan 
            AND x.IDDocumento = a.IDDocumento 
            AND x.IDTipoDoc = a.IDTipoDoc 
            AND x.Fecha <= a.fecha
        );


 



  -- FCM
  UPDATE `SIU-SIUM`.SIUM_fcmadm_calificacion c
        SET 
          c.inscripcion_plan = (
            SELECT i1.Ins_Pla_ID
            FROM SIUM_fcmadm_inscripcion i1
            WHERE i1.IDDocumento = c.IDDocumento
              AND i1.IDTipoDoc = c.IDTipoDoc
              and i1.idlectivo = c.Cal_Lec_ID_Ex
              AND i1.Ins_Pla_ID != 0
              AND i1.Ins_Car_ID != 0
            )       
          ,
          c.inscripcion_carrera = (
            SELECT i1.Ins_Car_ID
            FROM SIUM_fcmadm_inscripcion i1
            WHERE i1.IDDocumento = c.IDDocumento
              AND i1.IDTipoDoc = c.IDTipoDoc
              and i1.idlectivo = c.Cal_Lec_ID_Ex
              AND i1.Ins_Pla_ID != 0
              AND i1.Ins_Car_ID != 0
            )       ,
          c.inscripcion_idlectivo = (
            SELECT i1.IDLectivo
              FROM SIUM_fcmadm_inscripcion i1
              WHERE i1.IDDocumento = c.IDDocumento
              AND i1.IDTipoDoc = c.IDTipoDoc
              and i1.idlectivo = c.Cal_Lec_ID_Ex
              AND i1.Ins_Pla_ID != 0
              AND i1.Ins_Car_ID != 0
            )       ;
  
UPDATE `SIU-SIUM`.SIUM_fcmadm_calificacion AS a
          SET 
              inscripcion_idlectivo = (
                  SELECT x.IDLectivo 
                  FROM SIUM_fcmadm_inscripcion x 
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
                  FROM SIUM_fcmadm_inscripcion x 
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
                  FROM SIUM_fcmadm_inscripcion x 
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
              FROM SIUM_fcmadm_inscripcion x 
              WHERE x.IDFacultad = a.IDFacultad 
                AND x.Ins_Pla_ID = a.IDPlan 
                AND x.IDDocumento = a.IDDocumento 
                AND x.IDTipoDoc = a.IDTipoDoc 
                AND x.Fecha >= a.fecha
            )     ;
  
UPDATE `SIU-SIUM`.SIUM_fcmadm_calificacion AS a
          SET 
              inscripcion_idlectivo = (
                  SELECT x.IDLectivo 
                  FROM SIUM_fcmadm_inscripcion x 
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
                  FROM SIUM_fcmadm_inscripcion x 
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
                  FROM SIUM_fcmadm_inscripcion x 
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
              FROM SIUM_fcmadm_inscripcion x 
              WHERE x.IDFacultad = a.IDFacultad 
                AND x.Ins_Pla_ID = a.IDPlan 
                AND x.IDDocumento = a.IDDocumento 
                AND x.IDTipoDoc = a.IDTipoDoc 
                AND x.Fecha <= a.fecha
            );

UPDATE `SIU-SIUM`.SIUM_fcmadm_calificacion AS a
        SET 
            inscripcion_idlectivo = (
                SELECT x.IDLectivo 
                FROM SIUM_fcmadm_inscripcion x 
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
                FROM SIUM_fcmadm_inscripcion x 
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
                FROM SIUM_fcmadm_inscripcion x 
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
            FROM SIUM_fcmadm_inscripcion x 
            WHERE x.IDFacultad = a.IDFacultad 
              AND x.Ins_Pla_ID = a.IDPlan 
              AND x.IDDocumento = a.IDDocumento 
              AND x.IDTipoDoc = a.IDTipoDoc 
                AND x.Fecha >= a.fecha
          );  
 
UPDATE `SIU-SIUM`.SIUM_fcmadm_calificacion AS a
      SET 
          inscripcion_idlectivo = (
              SELECT x.IDLectivo 
              FROM SIUM_fcmadm_inscripcion x 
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
              FROM SIUM_fcmadm_inscripcion x 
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
              FROM SIUM_fcmadm_inscripcion x 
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
          FROM SIUM_fcmadm_inscripcion x 
          WHERE x.IDFacultad = a.IDFacultad 
            AND x.Ins_Pla_ID = a.IDPlan 
            AND x.IDDocumento = a.IDDocumento 
            AND x.IDTipoDoc = a.IDTipoDoc 
            AND x.Fecha <= a.fecha
        );



                  -- 3. Actualización para FCMADM
                          -- 2. Actualización para FCMADM 

                      --    IMPORTANTE MEDICAS - Cambiar carreras
                          
                    -- fase 1 - anterior al lectivo 34  ( 2022 ), se establece plan anterior
                 --   update `SIU-SIUM`.SIUM_fcmadm_inscripcion  set 
               --     Ins_Pla_ID   = 2
              --      , Ins_Car_ID  = 2
              --      where Ins_Pla_ID   = 5
             --       and Ins_Car_ID  = 1
           --         and IDLectivo  <=33

					-- para todos los inscriptos en 2023 que no sea 1º año, corresponde al 
               --     update `SIU-SIUM`.SIUM_fcmadm_inscripcion  set 
                --    Ins_Pla_ID   = 2
               --     , Ins_Car_ID  = 2
              --      where Ins_Pla_ID   = 5
               --     and Ins_Car_ID  = 1
               --     and IDLectivo = 34
              --      and curso <> 1


                    -- fase 2 todos los que son de segundo en adelante pero no arrancaron en primero en el lectivo 34 ( 2022 )
                --    UPDATE `SIU-SIUM`.SIUM_fcmadm_inscripcion AS t1
                --    LEFT JOIN (
               --       SELECT DISTINCT iddocumento 
               --       FROM `SIU-SIUM`.SIUM_fcmadm_inscripcion 
              --        WHERE Ins_Pla_ID = 5
              --            AND Ins_Car_ID = 1
               --           AND curso = 1
              --            AND IDLectivo = 34
              --      ) AS t2 ON t1.IDDocumento = t2.iddocumento
              --      SET 
              --        t1.Ins_Pla_ID = 2,
              --        t1.Ins_Car_ID = 2
             --       WHERE t1.Ins_Pla_ID = 5
             --         AND t1.Ins_Car_ID = 1
             --         AND t1.curso >= 2
                      --  AND t1.IDLectivo = 35
             --         AND t2.iddocumento IS NULL;
                    



  
 -- FCS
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
            )       ;
  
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
            )     ;
  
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
        WHERE   a.Cal_Pase = 1 and a.inscripcion_carrera is null and a.inscripcion_idlectivo  is null and a.inscripcion_plan  is null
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
      WHERE   a.Cal_Pase = 1 and a.inscripcion_carrera is null and a.inscripcion_idlectivo  is null and a.inscripcion_plan  is null
        AND a.fecha > '1999-12-31'
        AND EXISTS (
          SELECT 1 
          FROM SIUM_fcsadm_inscripcion x 
          WHERE x.IDFacultad = a.IDFacultad 
            AND x.Ins_Pla_ID = a.IDPlan 
            AND x.IDDocumento = a.IDDocumento 
            AND x.IDTipoDoc = a.IDTipoDoc 
            AND x.Fecha <= a.fecha
        );




-- FAU
UPDATE `SIU-SIUM`.SIUM_fauadm_calificacion c
        SET 
          c.inscripcion_plan = (
            SELECT i1.Ins_Pla_ID
            FROM SIUM_fauadm_inscripcion i1
            WHERE i1.IDDocumento = c.IDDocumento
              AND i1.IDTipoDoc = c.IDTipoDoc
              and i1.idlectivo = c.Cal_Lec_ID_Ex
              AND i1.Ins_Pla_ID != 0
              AND i1.Ins_Car_ID != 0
            )       
          ,
          c.inscripcion_carrera = (
            SELECT i1.Ins_Car_ID
            FROM SIUM_fauadm_inscripcion i1
            WHERE i1.IDDocumento = c.IDDocumento
              AND i1.IDTipoDoc = c.IDTipoDoc
              and i1.idlectivo = c.Cal_Lec_ID_Ex
              AND i1.Ins_Pla_ID != 0
              AND i1.Ins_Car_ID != 0
            )       ,
          c.inscripcion_idlectivo = (
            SELECT i1.IDLectivo
              FROM SIUM_fauadm_inscripcion i1
              WHERE i1.IDDocumento = c.IDDocumento
              AND i1.IDTipoDoc = c.IDTipoDoc
              and i1.idlectivo = c.Cal_Lec_ID_Ex
              AND i1.Ins_Pla_ID != 0
              AND i1.Ins_Car_ID != 0
            )       ;
  
UPDATE `SIU-SIUM`.SIUM_fauadm_calificacion AS a
          SET 
              inscripcion_idlectivo = (
                  SELECT x.IDLectivo 
                  FROM SIUM_fauadm_inscripcion x 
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
                  FROM SIUM_fauadm_inscripcion x 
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
                  FROM SIUM_fauadm_inscripcion x 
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
              FROM SIUM_fauadm_inscripcion x 
              WHERE x.IDFacultad = a.IDFacultad 
                AND x.Ins_Pla_ID = a.IDPlan 
                AND x.IDDocumento = a.IDDocumento 
                AND x.IDTipoDoc = a.IDTipoDoc 
                AND x.Fecha >= a.fecha
            )     ;
  
UPDATE `SIU-SIUM`.SIUM_fauadm_calificacion AS a
          SET 
              inscripcion_idlectivo = (
                  SELECT x.IDLectivo 
                  FROM SIUM_fauadm_inscripcion x 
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
                  FROM SIUM_fauadm_inscripcion x 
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
                  FROM SIUM_fauadm_inscripcion x 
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
              FROM SIUM_fauadm_inscripcion x 
              WHERE x.IDFacultad = a.IDFacultad 
                AND x.Ins_Pla_ID = a.IDPlan 
                AND x.IDDocumento = a.IDDocumento 
                AND x.IDTipoDoc = a.IDTipoDoc 
                AND x.Fecha <= a.fecha
            );


UPDATE `SIU-SIUM`.SIUM_fauadm_calificacion AS a
        SET 
            inscripcion_idlectivo = (
                SELECT x.IDLectivo 
                FROM SIUM_fauadm_inscripcion x 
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
                FROM SIUM_fauadm_inscripcion x 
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
                FROM SIUM_fauadm_inscripcion x 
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
            FROM SIUM_fauadm_inscripcion x 
            WHERE x.IDFacultad = a.IDFacultad 
              AND x.Ins_Pla_ID = a.IDPlan 
              AND x.IDDocumento = a.IDDocumento 
              AND x.IDTipoDoc = a.IDTipoDoc 
                AND x.Fecha >= a.fecha
          );  
 
UPDATE `SIU-SIUM`.SIUM_fauadm_calificacion AS a
      SET 
          inscripcion_idlectivo = (
              SELECT x.IDLectivo 
              FROM SIUM_fauadm_inscripcion x 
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
              FROM SIUM_fauadm_inscripcion x 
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
              FROM SIUM_fauadm_inscripcion x 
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
          FROM SIUM_fauadm_inscripcion x 
          WHERE x.IDFacultad = a.IDFacultad 
            AND x.Ins_Pla_ID = a.IDPlan 
            AND x.IDDocumento = a.IDDocumento 
            AND x.IDTipoDoc = a.IDTipoDoc 
            AND x.Fecha <= a.fecha
        );





-- FCJS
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
            )  ;
  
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
          WHERE a.Cal_Equivalencia = 1
            AND a.Cal_Pase = 0
            AND a.fecha > '1999-12-31'
            AND EXISTS (
              SELECT 1 
              FROM fcjsadm.inscripcion x 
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
          WHERE a.Cal_Equivalencia = 1
            AND a.Cal_Pase = 0
            AND a.fecha > '1999-12-31'
            and a.inscripcion_carrera  is null
            AND EXISTS (
              SELECT 1 
              FROM fcjsadm.inscripcion x 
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
 