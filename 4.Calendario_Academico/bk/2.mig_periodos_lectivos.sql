
-- delete from mig_periodos_lectivos

insert into mig_periodos_lectivos
  SELECT rtrim(ltrim(concat(nombre,' ' , tabla.carrera , '-' ,tabla.plan) )) as nombre, descripcion, anio_academico, periodo_generico, fecha_inicio, fecha_fin, fecha_inicio_dictado, fecha_fin_dictado, fecha_tope_movimientos, fecha_inactivacion, fecha_publicacion_comision
 ,tabla.idfacultad, tabla.idplan,tabla.idcarrera FROM     (select distinct a.IDFacultad, a.IDPlan, d.plan_siu , a.IDCarrera ,d.carrera_siu,c.nombre as carrera ,p.nombre as plan  from fiadm.matxcarrera a 
 inner join `SIU-SIUM`.propuesta d
 on a.IDFacultad  = d.idfacultad 
 and a.IDPlan  = d.id_plan 
 and a.IDCarrera  = d.idcarrera 
 left join fiadm.carrera  c
 on   a.IDFacultad= c.IDFacultad
 and a.IDPlan = c.IDPlan
 and a.IDCarrera= c.IDCarrera
 left join fiadm.plan p
 on  c.IDFacultad = p.IDFacultad
 and c.IDPlan = p.IDPlan
  where not carrera_siu  is null
   and a.idfacultad = (select idfacultad from fiadm.facultad)
) as tabla 
inner join mig_periodos_lectivos_años  
union
 SELECT rtrim(ltrim(concat(nombre,' ' , tabla.carrera , '-' ,tabla.plan) )) as nombre, descripcion, anio_academico, periodo_generico, fecha_inicio, fecha_fin, fecha_inicio_dictado, fecha_fin_dictado, fecha_tope_movimientos, fecha_inactivacion, fecha_publicacion_comision
 ,tabla.idfacultad, tabla.idplan,tabla.idcarrera FROM     (select distinct a.IDFacultad, a.IDPlan, d.plan_siu , a.IDCarrera ,d.carrera_siu,c.nombre as carrera ,p.nombre as plan  from fceadm.matxcarrera a 
 inner join `SIU-SIUM`.propuesta d
 on a.IDFacultad  = d.idfacultad 
 and a.IDPlan  = d.id_plan 
 and a.IDCarrera  = d.idcarrera 
 left join fceadm.carrera  c
 on   a.IDFacultad= c.IDFacultad
 and a.IDPlan = c.IDPlan
 and a.IDCarrera= c.IDCarrera
 left join fceadm.plan p
 on  c.IDFacultad = p.IDFacultad
 and c.IDPlan = p.IDPlan
  where not carrera_siu  is null
   and a.idfacultad = (select idfacultad from fceadm.facultad)
) as tabla 
inner join mig_periodos_lectivos_años
 union
 SELECT rtrim(ltrim(concat(nombre,' ' , tabla.carrera , '-' ,tabla.plan) )) as nombre, descripcion, anio_academico, periodo_generico, fecha_inicio, fecha_fin, fecha_inicio_dictado, fecha_fin_dictado, fecha_tope_movimientos, fecha_inactivacion, fecha_publicacion_comision
 ,tabla.idfacultad, tabla.idplan,tabla.idcarrera FROM     (select distinct a.IDFacultad, a.IDPlan, d.plan_siu , a.IDCarrera ,d.carrera_siu,c.nombre as carrera ,p.nombre as plan  from fcjsadm.matxcarrera a 
 inner join `SIU-SIUM`.propuesta d
 on a.IDFacultad  = d.idfacultad 
 and a.IDPlan  = d.id_plan 
 and a.IDCarrera  = d.idcarrera 
 left join fcjsadm.carrera  c
 on   a.IDFacultad= c.IDFacultad
 and a.IDPlan = c.IDPlan
 and a.IDCarrera= c.IDCarrera
 left join fcjsadm.plan p
 on  c.IDFacultad = p.IDFacultad
 and c.IDPlan = p.IDPlan
  where not carrera_siu  is null
 and a.idfacultad = (select idfacultad from fcjsadm.facultad)
) as tabla 
inner join mig_periodos_lectivos_años
union
 SELECT rtrim(ltrim(concat(nombre,' ' , tabla.carrera , '-' ,tabla.plan) )) as nombre, descripcion, anio_academico, periodo_generico, fecha_inicio, fecha_fin, fecha_inicio_dictado, fecha_fin_dictado, fecha_tope_movimientos, fecha_inactivacion, fecha_publicacion_comision
 ,tabla.idfacultad, tabla.idplan,tabla.idcarrera FROM     (select distinct a.IDFacultad, a.IDPlan, d.plan_siu , a.IDCarrera ,d.carrera_siu,c.nombre as carrera ,p.nombre as plan  from fauadm.matxcarrera a 
 inner join `SIU-SIUM`.propuesta d
 on a.IDFacultad  = d.idfacultad 
 and a.IDPlan  = d.id_plan 
 and a.IDCarrera  = d.idcarrera 
 left join fauadm.carrera  c
 on   a.IDFacultad= c.IDFacultad
 and a.IDPlan = c.IDPlan
 and a.IDCarrera= c.IDCarrera
 left join fauadm.plan p
 on  c.IDFacultad = p.IDFacultad
 and c.IDPlan = p.IDPlan
  where not carrera_siu  is null
   and a.idfacultad = (select idfacultad from fauadm.facultad)
) as tabla 
inner join mig_periodos_lectivos_años
union
 SELECT rtrim(ltrim(concat(nombre,' ' , tabla.carrera , '-' ,tabla.plan) )) as nombre, descripcion, anio_academico, periodo_generico, fecha_inicio, fecha_fin, fecha_inicio_dictado, fecha_fin_dictado, fecha_tope_movimientos, fecha_inactivacion, fecha_publicacion_comision
 ,tabla.idfacultad, tabla.idplan,tabla.idcarrera FROM     (select distinct a.IDFacultad, a.IDPlan, d.plan_siu , a.IDCarrera ,d.carrera_siu,c.nombre as carrera ,p.nombre as plan  from fcsadm.matxcarrera a 
 inner join `SIU-SIUM`.propuesta d
 on a.IDFacultad  = d.idfacultad 
 and a.IDPlan  = d.id_plan 
 and a.IDCarrera  = d.idcarrera 
 left join fcsadm.carrera  c
 on   a.IDFacultad= c.IDFacultad
 and a.IDPlan = c.IDPlan
 and a.IDCarrera= c.IDCarrera
 left join fcsadm.plan p
 on  c.IDFacultad = p.IDFacultad
 and c.IDPlan = p.IDPlan
  where not carrera_siu  is null
   and a.idfacultad = (select idfacultad from fcsadm.facultad)
) as tabla 
inner join mig_periodos_lectivos_años
union
  SELECT rtrim(ltrim(concat(nombre,' ' , tabla.carrera , '-' ,tabla.plan) )) as nombre, descripcion, anio_academico, periodo_generico, fecha_inicio, fecha_fin, fecha_inicio_dictado, fecha_fin_dictado, fecha_tope_movimientos, fecha_inactivacion, fecha_publicacion_comision
 ,tabla.idfacultad, tabla.idplan,tabla.idcarrera FROM     (select distinct a.IDFacultad, a.IDPlan, d.plan_siu , a.IDCarrera ,d.carrera_siu,c.nombre as carrera ,p.nombre as plan  from fcmadm.matxcarrera a 
 inner join `SIU-SIUM`.propuesta d
 on a.IDFacultad  = d.idfacultad 
 and a.IDPlan  = d.id_plan 
 and a.IDCarrera  = d.idcarrera 
 left join fcmadm.carrera  c
 on   a.IDFacultad= c.IDFacultad
 and a.IDPlan = c.IDPlan
 and a.IDCarrera= c.IDCarrera
 left join fcmadm.plan p
 on  c.IDFacultad = p.IDFacultad
 and c.IDPlan = p.IDPlan
  where not carrera_siu  is null
   and a.idfacultad = (select idfacultad from fcmadm.facultad)
) as tabla 
inner join mig_periodos_lectivos_años

 

 