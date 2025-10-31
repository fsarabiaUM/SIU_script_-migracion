SELECT sga_propuestas.propuesta,
sp.nombre as propuesta_nombre,
    sga_planes.plan,
    sga_planes.nombre as plan_nombre,
    sga_planes_versiones.plan_version,
    sga_elementos_plan.elemento_plan,
    sga_elementos_plan.elemento_revision,
    sga_elementos_revision.elemento,
    sga_elementos.codigo,
    sga_elementos_plan.nombre,
    sga_elementos_plan.nombre_abreviado,
    sga_elementos_plan.anio_de_cursada ,
    sga_elementos.entidad,
    sga_elementos.entidad_subtipo,
    sga_g3entidades_subtipos.nombre AS entidad_subtipo_nombre,
    sga_elementos.estado,
    sga_elementos_plan.creditos,
    sga_elementos_plan.horas_totales AS horas
   FROM sga_elementos_plan
    left JOIN sga_elementos_revision ON sga_elementos_revision.elemento_revision = sga_elementos_plan.elemento_revision
    left JOIN sga_planes_versiones ON sga_planes_versiones.plan_version = sga_elementos_plan.plan_version
    left JOIN sga_planes ON sga_planes.plan = sga_planes_versiones.plan
    left JOIN sga_propuestas ON sga_propuestas.propuesta = sga_planes.propuesta
    left JOIN sga_elementos ON sga_elementos.elemento = sga_elementos_revision.elemento
    left JOIN sga_g3entidades_subtipos ON sga_g3entidades_subtipos.entidad_subtipo = sga_elementos.entidad_subtipo
    left join sga_propuestas sp
    on sga_propuestas.propuesta = sp.propuesta 
  WHERE sga_g3entidades_subtipos.entidad_tipo = 2
  order by propuesta , sga_planes.nombre  , anio_de_cursada