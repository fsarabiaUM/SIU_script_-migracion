 

insert into mig_llamados_mesa(
turno_examen_nombre
,anio_academico
,llamado_nombre
,mesa_examen_nombre
,actividad_codigo
,fecha
,hora_inicio
,hora_fin
,espacio
,legajo_pre
,legajo_voc
,legajo_sup
,_idfacultad
,_idlectivo
,_idllamado
,_geo_id
,idmateria)
select turno,lectivo.Lec_Reducido ,
(select llamado_nombre from `SIU-SIUM`.mig_llamados where mig_llamados._idfacultad = llamados_tipo.idfacultad
and mig_llamados._idlectivo = llamados_tipo.idlectivo
and mig_llamados._idllamado = llamados_tipo.idllamado
) as llamado_nombre,concat(fac_acron,'_Lectivo_',lectivo.Lec_Reducido,'_',geo_iniciales,'_',actividades.codigo,'_',mesaexa.fecha) as mesa_examen_nombre,actividades.codigo,
mesaexa.fecha,'08:00' as hora_inicio,'22:00'   hora_fin, null  as   espacio, '' as legajo_pre, '' as legajo_voc , '' as legajo_sup ,
matxcarrera.IDFacultad,
mesaexa.IDLectivo,
 mesaexa.IDLlamado,
 ubicacion_sium,
 mesaexa.idmateria
from fiadm.matxcarrera 
inner join `SIU-SIUM`.actividades
on matxcarrera.IDFacultad = actividades._idfacultad
and matxcarrera.IDPlan = actividades._idplan
and matxcarrera.IDCarrera = actividades._idcarrera
and matxcarrera.IDMateria = actividades._idmateria
inner join fiadm.mesaexa on 
matxcarrera.IDFacultad = mesaexa.IDFacultad and 
matxcarrera.IDPlan = mesaexa.IDPlan and 
matxcarrera.IDMateria = mesaexa.IDMateria
inner join fiadm.lectivo
on mesaexa.IDLectivo = lectivo.IDLectivo
inner join fiadm.facultad
on matxcarrera.IDFacultad = facultad.idfacultad
inner join `SIU-SIUM`.llamados_tipo
on mesaexa.IDFacultad = llamados_tipo.idfacultad
and mesaexa.IDLectivo = llamados_tipo.idlectivo
and mesaexa.IDLlamado = llamados_tipo.idllamado
union
select turno,lectivo.Lec_Reducido ,
(select llamado_nombre from `SIU-SIUM`.mig_llamados where mig_llamados._idfacultad = llamados_tipo.idfacultad
and mig_llamados._idlectivo = llamados_tipo.idlectivo
and mig_llamados._idllamado = llamados_tipo.idllamado
) as llamado_nombre,concat(fac_acron,'_Lectivo_',lectivo.Lec_Reducido,'_',geo_iniciales,'_',actividades.codigo,'_',mesaexa.fecha) as mesa_examen_nombre,actividades.codigo,
mesaexa.fecha,'08:00' as hora_inicio,'22:00'   hora_fin, null  as   espacio, '' as legajo_pre, '' as legajo_voc , '' as legajo_sup ,
matxcarrera.IDFacultad,
mesaexa.IDLectivo,
 mesaexa.IDLlamado,
 ubicacion_sium,
 mesaexa.idmateria
from fauadm.matxcarrera 
inner join `SIU-SIUM`.actividades
on matxcarrera.IDFacultad = actividades._idfacultad
and matxcarrera.IDPlan = actividades._idplan
and matxcarrera.IDCarrera = actividades._idcarrera
and matxcarrera.IDMateria = actividades._idmateria
inner join fauadm.mesaexa on 
matxcarrera.IDFacultad = mesaexa.IDFacultad and 
matxcarrera.IDPlan = mesaexa.IDPlan and 
matxcarrera.IDMateria = mesaexa.IDMateria
inner join fauadm.lectivo
on mesaexa.IDLectivo = lectivo.IDLectivo
inner join fauadm.facultad
on matxcarrera.IDFacultad = facultad.idfacultad
inner join `SIU-SIUM`.llamados_tipo
on mesaexa.IDFacultad = llamados_tipo.idfacultad
and mesaexa.IDLectivo = llamados_tipo.idlectivo
and mesaexa.IDLlamado = llamados_tipo.idllamado
union
select turno,lectivo.Lec_Reducido ,
(select llamado_nombre from `SIU-SIUM`.mig_llamados where mig_llamados._idfacultad = llamados_tipo.idfacultad
and mig_llamados._idlectivo = llamados_tipo.idlectivo
and mig_llamados._idllamado = llamados_tipo.idllamado
) as llamado_nombre,concat(fac_acron,'_Lectivo_',lectivo.Lec_Reducido,'_',geo_iniciales,'_',actividades.codigo,'_',mesaexa.fecha) as mesa_examen_nombre,actividades.codigo,
mesaexa.fecha,'08:00' as hora_inicio,'22:00'   hora_fin, null  as   espacio, '' as legajo_pre, '' as legajo_voc , '' as legajo_sup ,
matxcarrera.IDFacultad,
mesaexa.IDLectivo,
 mesaexa.IDLlamado,
 ubicacion_sium,
 mesaexa.idmateria
from fceadm.matxcarrera 
inner join `SIU-SIUM`.actividades
on matxcarrera.IDFacultad = actividades._idfacultad
and matxcarrera.IDPlan = actividades._idplan
and matxcarrera.IDCarrera = actividades._idcarrera
and matxcarrera.IDMateria = actividades._idmateria
inner join fceadm.mesaexa on 
matxcarrera.IDFacultad = mesaexa.IDFacultad and 
matxcarrera.IDPlan = mesaexa.IDPlan and 
matxcarrera.IDMateria = mesaexa.IDMateria
inner join fceadm.lectivo
on mesaexa.IDLectivo = lectivo.IDLectivo
inner join fceadm.facultad
on matxcarrera.IDFacultad = facultad.idfacultad
inner join `SIU-SIUM`.llamados_tipo
on mesaexa.IDFacultad = llamados_tipo.idfacultad
and mesaexa.IDLectivo = llamados_tipo.idlectivo
and mesaexa.IDLlamado = llamados_tipo.idllamado
union
select turno,lectivo.Lec_Reducido ,
(select llamado_nombre from `SIU-SIUM`.mig_llamados where mig_llamados._idfacultad = llamados_tipo.idfacultad
and mig_llamados._idlectivo = llamados_tipo.idlectivo
and mig_llamados._idllamado = llamados_tipo.idllamado
) as llamado_nombre,concat(fac_acron,'_Lectivo_',lectivo.Lec_Reducido,'_',geo_iniciales,'_',actividades.codigo,'_',mesaexa.fecha) as mesa_examen_nombre,actividades.codigo,
mesaexa.fecha,'08:00' as hora_inicio,'22:00'   hora_fin, null  as   espacio, '' as legajo_pre, '' as legajo_voc , '' as legajo_sup ,
matxcarrera.IDFacultad,
mesaexa.IDLectivo,
 mesaexa.IDLlamado,
 ubicacion_sium,
 mesaexa.idmateria
from fcjsadm.matxcarrera 
inner join `SIU-SIUM`.actividades
on matxcarrera.IDFacultad = actividades._idfacultad
and matxcarrera.IDPlan = actividades._idplan
and matxcarrera.IDCarrera = actividades._idcarrera
and matxcarrera.IDMateria = actividades._idmateria
inner join fcjsadm.mesaexa on 
matxcarrera.IDFacultad = mesaexa.IDFacultad and 
matxcarrera.IDPlan = mesaexa.IDPlan and 
matxcarrera.IDMateria = mesaexa.IDMateria
inner join fcjsadm.lectivo
on mesaexa.IDLectivo = lectivo.IDLectivo
inner join fcjsadm.facultad
on matxcarrera.IDFacultad = facultad.idfacultad
inner join `SIU-SIUM`.llamados_tipo
on mesaexa.IDFacultad = llamados_tipo.idfacultad
and mesaexa.IDLectivo = llamados_tipo.idlectivo
and mesaexa.IDLlamado = llamados_tipo.idllamado
union
select turno,lectivo.Lec_Reducido ,
(select llamado_nombre from `SIU-SIUM`.mig_llamados where mig_llamados._idfacultad = llamados_tipo.idfacultad
and mig_llamados._idlectivo = llamados_tipo.idlectivo
and mig_llamados._idllamado = llamados_tipo.idllamado
) as llamado_nombre,concat(fac_acron,'_Lectivo_',lectivo.Lec_Reducido,'_',geo_iniciales,'_',actividades.codigo,'_',mesaexa.fecha) as mesa_examen_nombre,actividades.codigo,
mesaexa.fecha,'08:00' as hora_inicio,'22:00'   hora_fin, null  as   espacio, '' as legajo_pre, '' as legajo_voc , '' as legajo_sup ,
matxcarrera.IDFacultad,
mesaexa.IDLectivo,
 mesaexa.IDLlamado,
 ubicacion_sium,
 mesaexa.idmateria
from fcmadm.matxcarrera 
inner join `SIU-SIUM`.actividades
on matxcarrera.IDFacultad = actividades._idfacultad
and matxcarrera.IDPlan = actividades._idplan
and matxcarrera.IDCarrera = actividades._idcarrera
and matxcarrera.IDMateria = actividades._idmateria
inner join fcmadm.mesaexa on 
matxcarrera.IDFacultad = mesaexa.IDFacultad and 
matxcarrera.IDPlan = mesaexa.IDPlan and 
matxcarrera.IDMateria = mesaexa.IDMateria
inner join fcmadm.lectivo
on mesaexa.IDLectivo = lectivo.IDLectivo
inner join fcmadm.facultad
on matxcarrera.IDFacultad = facultad.idfacultad
inner join `SIU-SIUM`.llamados_tipo
on mesaexa.IDFacultad = llamados_tipo.idfacultad
and mesaexa.IDLectivo = llamados_tipo.idlectivo
and mesaexa.IDLlamado = llamados_tipo.idllamado
union
select turno,lectivo.Lec_Reducido ,
(select llamado_nombre from `SIU-SIUM`.mig_llamados where mig_llamados._idfacultad = llamados_tipo.idfacultad
and mig_llamados._idlectivo = llamados_tipo.idlectivo
and mig_llamados._idllamado = llamados_tipo.idllamado
) as llamado_nombre,concat(fac_acron,'_Lectivo_',lectivo.Lec_Reducido,'_',geo_iniciales,'_',actividades.codigo,'_',mesaexa.fecha) as mesa_examen_nombre,actividades.codigo,
mesaexa.fecha,'08:00' as hora_inicio,'22:00'   hora_fin, null  as   espacio, '' as legajo_pre, '' as legajo_voc , '' as legajo_sup ,
matxcarrera.IDFacultad,
mesaexa.IDLectivo,
 mesaexa.IDLlamado,
 ubicacion_sium,
 mesaexa.idmateria
from fcsadm.matxcarrera 
inner join `SIU-SIUM`.actividades
on matxcarrera.IDFacultad = actividades._idfacultad
and matxcarrera.IDPlan = actividades._idplan
and matxcarrera.IDCarrera = actividades._idcarrera
and matxcarrera.IDMateria = actividades._idmateria
inner join fcsadm.mesaexa on 
matxcarrera.IDFacultad = mesaexa.IDFacultad and 
matxcarrera.IDPlan = mesaexa.IDPlan and 
matxcarrera.IDMateria = mesaexa.IDMateria
inner join fcsadm.lectivo
on mesaexa.IDLectivo = lectivo.IDLectivo
inner join fcsadm.facultad
on matxcarrera.IDFacultad = facultad.idfacultad
inner join `SIU-SIUM`.llamados_tipo
on mesaexa.IDFacultad = llamados_tipo.idfacultad
and mesaexa.IDLectivo = llamados_tipo.idlectivo
and mesaexa.IDLlamado = llamados_tipo.idllamado