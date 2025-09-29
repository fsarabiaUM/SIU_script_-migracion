CREATE TABLE `mig_llamados` (
  `turno_examen_nombre` varchar(100) NOT NULL COMMENT 'Nombre del turno de examen',
  `anio_academico` int(11) NOT NULL COMMENT 'Año académico',
  `llamado_nombre` varchar(100) NOT NULL COMMENT 'Nombre del llamado',
  `fecha_inicio` date NOT NULL COMMENT 'Fecha de inicio del llamado. Fecha mayor o igual a la fecha de inicio del turno',
  `fecha_fin` date NOT NULL COMMENT 'Fecha de finalización del llamado. Fecha mayor a la fecha de inicio del llamado y menor o igual a la fecha de finalización del turno de examen',
  `_idfacultad` int(11) DEFAULT NULL,
  `_idlectivo` int(11) DEFAULT NULL,
  `_idllamado` int(11) DEFAULT NULL,
  `_id` int(11) NOT NULL AUTO_INCREMENT,
  `_es_especial` varchar(100) DEFAULT 'N',
  `_geo_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1023 DEFAULT CHARSET=latin1;

-- FI
 INSERT INTO `SIU-SIUM`.mig_llamados
(turno_examen_nombre, anio_academico, llamado_nombre, fecha_inicio, fecha_fin, `_idfacultad`, `_idlectivo`, `_idllamado`,`_geo_id`)
select * from (
select nombre as turno_examen_nombre ,anio_academico,nombre,
(select feini from fiadm.llamado l  where l.IDFacultad= `_idfacultad` and l. idlectivo = `_idlectivo` and l.idllamado = `_idllamado`) as fecha_inicio ,
(select fefin from fiadm.llamado l  where l.IDFacultad= `_idfacultad` and l. idlectivo = `_idlectivo` and l.idllamado = `_idllamado`) as fecha_fin ,
 `_idfacultad`  , `_idlectivo` ,`_idllamado` ,  mig_mesas.`_geo_id` 
from mig_mesas  where `_idfacultad`  = (select idfacultad from fiadm.facultad)
group by `_idfacultad`  , `_idlectivo` ,`_idllamado` 
) as tabla where not fecha_inicio  is NULL  and not fecha_fin is null
 
 


-- FCE
 INSERT INTO `SIU-SIUM`.mig_llamados
(turno_examen_nombre, anio_academico, llamado_nombre, fecha_inicio, fecha_fin, `_idfacultad`, `_idlectivo`, `_idllamado`,`_geo_id`)
select * from (
select nombre as turno_examen_nombre ,anio_academico,nombre,
(select feini from fceadm.llamado l  where l.IDFacultad= `_idfacultad` and l. idlectivo = `_idlectivo` and l.idllamado = `_idllamado`) as fecha_inicio ,
(select fefin from fceadm.llamado l  where l.IDFacultad= `_idfacultad` and l. idlectivo = `_idlectivo` and l.idllamado = `_idllamado`) as fecha_fin ,
 `_idfacultad`  , `_idlectivo` ,`_idllamado` ,  mig_mesas.`_geo_id` 
from mig_mesas  where `_idfacultad`  = (select idfacultad from fceadm.facultad)
group by `_idfacultad`  , `_idlectivo` ,`_idllamado` 
) as tabla where not fecha_inicio  is NULL  and not fecha_fin is null
 

-- FCJS
 INSERT INTO `SIU-SIUM`.mig_llamados
(turno_examen_nombre, anio_academico, llamado_nombre, fecha_inicio, fecha_fin, `_idfacultad`, `_idlectivo`, `_idllamado`,`_geo_id`)
select * from (
select nombre as turno_examen_nombre ,anio_academico,nombre,
(select feini from fcjsadm.llamado l  where l.IDFacultad= `_idfacultad` and l. idlectivo = `_idlectivo` and l.idllamado = `_idllamado`) as fecha_inicio ,
(select fefin from fcjsadm.llamado l  where l.IDFacultad= `_idfacultad` and l. idlectivo = `_idlectivo` and l.idllamado = `_idllamado`) as fecha_fin ,
 `_idfacultad`  , `_idlectivo` ,`_idllamado` ,  mig_mesas.`_geo_id` 
from mig_mesas  where `_idfacultad`  = (select idfacultad from fcjsadm.facultad)
group by `_idfacultad`  , `_idlectivo` ,`_idllamado` 
) as tabla where not fecha_inicio  is NULL  and not fecha_fin is null

-- FAUD
 INSERT INTO `SIU-SIUM`.mig_llamados
(turno_examen_nombre, anio_academico, llamado_nombre, fecha_inicio, fecha_fin, `_idfacultad`, `_idlectivo`, `_idllamado`,`_geo_id`)
select * from (
select nombre as turno_examen_nombre ,anio_academico,nombre,
(select feini from fauadm.llamado l  where l.IDFacultad= `_idfacultad` and l. idlectivo = `_idlectivo` and l.idllamado = `_idllamado`) as fecha_inicio ,
(select fefin from fauadm.llamado l  where l.IDFacultad= `_idfacultad` and l. idlectivo = `_idlectivo` and l.idllamado = `_idllamado`) as fecha_fin ,
 `_idfacultad`  , `_idlectivo` ,`_idllamado` ,  mig_mesas.`_geo_id` 
from mig_mesas  where `_idfacultad`  = (select idfacultad from fauadm.facultad)
group by `_idfacultad`  , `_idlectivo` ,`_idllamado` 
) as tabla where not fecha_inicio  is NULL  and not fecha_fin is null


-- FCS
 INSERT INTO `SIU-SIUM`.mig_llamados
(turno_examen_nombre, anio_academico, llamado_nombre, fecha_inicio, fecha_fin, `_idfacultad`, `_idlectivo`, `_idllamado`,`_geo_id`)
select * from (
select nombre as turno_examen_nombre ,anio_academico,nombre,
(select feini from fcsadm.llamado l  where l.IDFacultad= `_idfacultad` and l. idlectivo = `_idlectivo` and l.idllamado = `_idllamado`) as fecha_inicio ,
(select fefin from fcsadm.llamado l  where l.IDFacultad= `_idfacultad` and l. idlectivo = `_idlectivo` and l.idllamado = `_idllamado`) as fecha_fin ,
 `_idfacultad`  , `_idlectivo` ,`_idllamado` ,  mig_mesas.`_geo_id` 
from mig_mesas  where `_idfacultad`  = (select idfacultad from fcsadm.facultad)
group by `_idfacultad`  , `_idlectivo` ,`_idllamado` 
) as tabla where not fecha_inicio  is NULL  and not fecha_fin is null


-- FCM
 INSERT INTO `SIU-SIUM`.mig_llamados
(turno_examen_nombre, anio_academico, llamado_nombre, fecha_inicio, fecha_fin, `_idfacultad`, `_idlectivo`, `_idllamado`,`_geo_id`)
select * from (
select nombre as turno_examen_nombre ,anio_academico,nombre,
(select feini from fcmadm.llamado l  where l.IDFacultad= `_idfacultad` and l. idlectivo = `_idlectivo` and l.idllamado = `_idllamado`) as fecha_inicio ,
(select fefin from fcmadm.llamado l  where l.IDFacultad= `_idfacultad` and l. idlectivo = `_idlectivo` and l.idllamado = `_idllamado`) as fecha_fin ,
 `_idfacultad`  , `_idlectivo` ,`_idllamado` ,  mig_mesas.`_geo_id` 
from mig_mesas  where `_idfacultad`  = (select idfacultad from fcmadm.facultad)
group by `_idfacultad`  , `_idlectivo` ,`_idllamado` 
) as tabla where not fecha_inicio  is NULL  and not fecha_fin is null




--------------------------------------------  ACTUALIZAMOS LAS MESAS ESPECIALES

-- FCM
update  mig_llamados set `_es_especial`  = 'S' where `_idfacultad`  = (select idfacultad from fcmadm.facultad)
and   CONCAT(`_idfacultad`,'_',`_idlectivo`,'_',`_idllamado`) in (
'14_24_10','14_24_100','14_24_101','14_24_102','14_24_106','14_24_107','14_24_108','14_24_109','14_24_11',
'14_24_110','14_24_111','14_24_112','14_24_113','14_24_114','14_24_115','14_24_117','14_24_118','14_24_119',
'14_24_12','14_24_120','14_24_121','14_24_122','14_24_125','14_24_126','14_24_127','14_24_128','14_24_129',
'14_24_130','14_24_133','14_24_134','14_24_135','14_24_136','14_24_137','14_24_138','14_24_139','14_24_141',
'14_24_142','14_24_143','14_24_144','14_24_145','14_24_146','14_24_147','14_24_148','14_24_149','14_24_150',
'14_24_151','14_24_152','14_24_153','14_24_154','14_24_155','14_24_156','14_24_157','14_24_158','14_24_159','14_24_16',
'14_24_160','14_24_161','14_24_162','14_24_163','14_24_164','14_24_165','14_24_166','14_24_167','14_24_168',
'14_24_169','14_24_17','14_24_170','14_24_171','14_24_172','14_24_173','14_24_174','14_24_175','14_24_176',
'14_24_177','14_24_178','14_24_18','14_24_19','14_24_2','14_24_20','14_24_21','14_24_22','14_24_23','14_24_24',
'14_24_25','14_24_26','14_24_27','14_24_28','14_24_29','14_24_3','14_24_32','14_24_33','14_24_36','14_24_38',
'14_24_39','14_24_4','14_24_40','14_24_41','14_24_42','14_24_43','14_24_44','14_24_45','14_24_46','14_24_47',
'14_24_48','14_24_49','14_24_5','14_24_50','14_24_51','14_24_52','14_24_53','14_24_54','14_24_55','14_24_56',
'14_24_57','14_24_58','14_24_59','14_24_6','14_24_60','14_24_61','14_24_67','14_24_68','14_24_69','14_24_7',
'14_24_70','14_24_71','14_24_72','14_24_73','14_24_74','14_24_75','14_24_76','14_24_77','14_24_8','14_24_80',
'14_24_81','14_24_82','14_24_83','14_24_84','14_24_85','14_24_86','14_24_9','14_24_91','14_24_92','14_24_93',
'14_24_94','14_24_95','14_24_96','14_25_10','14_25_100','14_25_101','14_25_102','14_25_103','14_25_104','14_25_105',
'14_25_106','14_25_107','14_25_108','14_25_109','14_25_11','14_25_110','14_25_113','14_25_114','14_25_117','14_25_118',
'14_25_119','14_25_122','14_25_123','14_25_124','14_25_126','14_25_127','14_25_128','14_25_129','14_25_130','14_25_131',
'14_25_132','14_25_133','14_25_134','14_25_136','14_25_138','14_25_140','14_25_141','14_25_142','14_25_143','14_25_145',
'14_25_146','14_25_147','14_25_148','14_25_149','14_25_15','14_25_152','14_25_153','14_25_154','14_25_155','14_25_156',
'14_25_158','14_25_159','14_25_16','14_25_160','14_25_161','14_25_162','14_25_163','14_25_164','14_25_165','14_25_166',
'14_25_17','14_25_18','14_25_19','14_25_20','14_25_21','14_25_22','14_25_24','14_25_25','14_25_28','14_25_29','14_25_30',
'14_25_31','14_25_32','14_25_33','14_25_34','14_25_35','14_25_36','14_25_37','14_25_38','14_25_39','14_25_40','14_25_41',
'14_25_42','14_25_43','14_25_44','14_25_45','14_25_46','14_25_47','14_25_48','14_25_49','14_25_50','14_25_51','14_25_52',
'14_25_53','14_25_55','14_25_56','14_25_57','14_25_58','14_25_59','14_25_60','14_25_61','14_25_62','14_25_63','14_25_68',
'14_25_69','14_25_70','14_25_71','14_25_72','14_25_73','14_25_74','14_25_75','14_25_76','14_25_77','14_25_78','14_25_79',
'14_25_80','14_25_81','14_25_82','14_25_83','14_25_84','14_25_85','14_25_86','14_25_87','14_25_88','14_25_89','14_25_90',
'14_25_91','14_25_94','14_25_95','14_25_96','14_25_97','14_25_98','14_25_99','14_26_100','14_26_102','14_26_103','14_26_105',
'14_26_106','14_26_107','14_26_108','14_26_11','14_26_112','14_26_114','14_26_115','14_26_116','14_26_117','14_26_118','14_26_119',
'14_26_12','14_26_120','14_26_122','14_26_123','14_26_124','14_26_125','14_26_126','14_26_127','14_26_129','14_26_13','14_26_130',
'14_26_131','14_26_132','14_26_133','14_26_134','14_26_135','14_26_136','14_26_137','14_26_138','14_26_139','14_26_14','14_26_140',
'14_26_141','14_26_142','14_26_143','14_26_144','14_26_145','14_26_146','14_26_147','14_26_148','14_26_149','14_26_15','14_26_150',
'14_26_151','14_26_152','14_26_153','14_26_154','14_26_157','14_26_158','14_26_159','14_26_16','14_26_160','14_26_161','14_26_162',
'14_26_163','14_26_164','14_26_165','14_26_166','14_26_167','14_26_168','14_26_169','14_26_17','14_26_170','14_26_171','14_26_172',
'14_26_173','14_26_174','14_26_175','14_26_176','14_26_177','14_26_178','14_26_179','14_26_18','14_26_180','14_26_181','14_26_182',
'14_26_183','14_26_184','14_26_185','14_26_186','14_26_187','14_26_188','14_26_189','14_26_19','14_26_190','14_26_191','14_26_192',
'14_26_193','14_26_194','14_26_196','14_26_197','14_26_198','14_26_199','14_26_20','14_26_200','14_26_201','14_26_202',
'14_26_203','14_26_204','14_26_205','14_26_206','14_26_207','14_26_208','14_26_209','14_26_21','14_26_210','14_26_211',
'14_26_212','14_26_213','14_26_214','14_26_215','14_26_216','14_26_217','14_26_218','14_26_219','14_26_22','14_26_220','14_26_221',
'14_26_26','14_26_27','14_26_28','14_26_29','14_26_30','14_26_31','14_26_32','14_26_33','14_26_34','14_26_37','14_26_38','14_26_39',
'14_26_40','14_26_41','14_26_42','14_26_44','14_26_48','14_26_50','14_26_51','14_26_52','14_26_53','14_26_54','14_26_55','14_26_58',
'14_26_59','14_26_60','14_26_61','14_26_62','14_26_63','14_26_64','14_26_65','14_26_66','14_26_70','14_26_71','14_26_72','14_26_73',
'14_26_74','14_26_76','14_26_77','14_26_79','14_26_80','14_26_81','14_26_82','14_26_83','14_26_84','14_26_85','14_26_88','14_26_90',
'14_26_93','14_26_94','14_26_95','14_26_96','14_26_97','14_26_98','14_26_99','14_27_1','14_27_100','14_27_101','14_27_102',
'14_27_103','14_27_104','14_27_105','14_27_106','14_27_107','14_27_108','14_27_11','14_27_111','14_27_112','14_27_113','14_27_114',
'14_27_115','14_27_116','14_27_117','14_27_118','14_27_119','14_27_13','14_27_133','14_27_14','14_27_144','14_27_145','14_27_146',
'14_27_147','14_27_148','14_27_149','14_27_15','14_27_150','14_27_151','14_27_152','14_27_153','14_27_154','14_27_155','14_27_156',
'14_27_157','14_27_158','14_27_159','14_27_16','14_27_160','14_27_161','14_27_162','14_27_163','14_27_164','14_27_165','14_27_166',
'14_27_167','14_27_168','14_27_169','14_27_17','14_27_170','14_27_171','14_27_17701','14_27_17702','14_27_17703','14_27_17704','14_27_17705',
'14_27_17706','14_27_17707','14_27_17708','14_27_17709','14_27_178','14_27_179','14_27_18','14_27_180','14_27_181','14_27_182','14_27_183',
'14_27_184','14_27_185','14_27_186','14_27_187','14_27_188','14_27_189','14_27_190','14_27_191','14_27_192','14_27_193','14_27_194',
'14_27_195','14_27_198','14_27_199','14_27_28','14_27_29','14_27_30','14_27_31','14_27_32','14_27_33','14_27_34','14_27_35',
'14_27_36','14_27_37','14_27_38','14_27_39','14_27_42','14_27_43','14_27_44','14_27_45','14_27_47','14_27_48','14_27_49',
'14_27_50','14_27_51','14_27_52','14_27_53','14_27_54','14_27_55','14_27_56','14_27_57','14_27_58','14_27_60','14_27_61',
'14_27_62','14_27_63','14_27_64','14_27_65','14_27_66','14_27_68','14_27_69','14_27_70','14_27_71','14_27_72','14_27_73',
'14_27_74','14_27_75','14_27_76','14_27_77','14_27_78','14_27_79','14_27_80','14_27_81','14_27_82','14_27_83','14_27_84',
'14_27_85','14_27_86','14_27_87','14_27_88','14_27_89','14_27_90','14_27_91','14_27_92','14_27_93','14_27_94','14_27_95',
'14_27_96','14_27_97','14_27_98','14_27_99','14_28_25','14_28_26','14_28_28','14_28_29','14_28_30','14_28_31','14_28_32',
'14_28_33','14_28_34','14_28_35','14_28_36','14_28_37','14_28_38','14_28_39','14_28_40','14_28_41','14_28_42','14_28_43',
'14_28_44','14_28_45','14_28_46','14_28_47','14_29_1','14_29_11','14_29_12','14_29_13','14_29_14','14_29_15','14_29_16',
'14_29_17','14_29_18','14_29_19','14_29_20','14_29_21','14_29_22','14_29_23','14_29_24','14_29_25','14_29_26','14_29_27',
'14_29_28','14_29_29','14_29_30','14_29_31','14_29_32','14_29_33','14_30_1','14_30_11','14_30_12','14_30_13','14_30_14',
'14_30_15','14_30_16','14_30_17','14_30_20','14_30_21','14_30_22','14_30_23','14_30_24','14_30_25','14_30_26','14_30_27',
'14_30_31','14_30_34','14_30_35','14_31_1','14_31_11','14_31_12','14_31_13','14_31_16','14_31_17','14_31_18','14_31_19',
'14_31_20','14_31_21','14_31_22','14_31_23','14_31_24','14_31_25','14_31_26','14_31_27','14_31_33','14_31_34','14_31_35',
'14_32_1','14_32_12','14_32_15','14_32_16','14_32_17','14_32_18','14_32_19','14_32_2','14_32_20','14_32_21','14_32_22',
'14_32_26','14_32_27','14_32_30','14_32_31','14_32_32','14_32_33','14_33_10','14_33_12','14_33_13','14_33_15','14_33_19',
'14_33_20','14_33_21','14_33_24','14_33_25','14_33_26','14_33_27','14_33_28','14_33_29','14_33_30','14_33_31','14_33_32',
'14_33_33','14_33_34','14_33_35','14_34_10','14_34_11','14_34_14','14_34_15','14_34_16','14_34_17','14_34_18',
'14_34_19','14_34_20','14_34_21','14_34_22','14_34_23','14_34_25','14_34_26','14_34_27','14_34_30','14_34_33','14_34_34',
'14_34_35','14_34_36','14_34_37','14_34_38','14_34_39','14_35_11','14_35_16','14_35_17','14_35_18','14_35_19','14_35_20',
'14_35_23','14_35_25','14_35_26','14_35_27','14_35_9'
)

-- Actualizamos nombres de turnos mesas especiales

-- FCM
update mig_llamados SET 
turno_examen_nombre  = CONCAT('FCM_',( 
select Geo_Iniciales from  fcmadm.geografica where Geo_ID = `_geo_id`  ),'_Turno Especial_',anio_academico)
where mig_llamados.`_es_especial`  = 'S' and `_idfacultad`  = 14

-- Actualizamos llamados de turnos mesas comunes

-- FCM
update mig_llamados SET 
turno_examen_nombre  = CONCAT('FCM_',( 
select Geo_Iniciales from  fcmadm.geografica where Geo_ID = `_geo_id`  ),'_Turno_',DATE_FORMAT(fecha_inicio, '%M'), '_',anio_academico)
where mig_llamados.`_es_especial`  = 'N' and `_idfacultad`  = 14










-- mig_llamados
SELECT 
    mig_llamados.turno_examen_nombre ,
    anio_academico,
   mig_llamados.llamado_nombre ,
    DATE_FORMAT(MIN(mig_llamados.fecha_inicio), '%d/%m/%Y') AS fecha_inicio,
    DATE_FORMAT(MAX(mig_llamados.fecha_fin), '%d/%m/%Y') AS fecha_fin
FROM mig_llamados 
GROUP BY mig_llamados.turno_examen_nombre, anio_academico, mig_llamados.llamado_nombre ;









/******************************* NUEVO **************************************************/

select  a.turno_examen_nombre ,a.llamado_nombre  , anio_academico , 1 as tipo_turno, min(fecha) as fecha_inicio , max(fecha) as fecha_fin  from mig_actas_examen a where a.`_idfacultad`  =5 
and a.`_cal_equivalencia`  = 0
group by a.llamado_nombre 

-- fcjs
select  a.turno_examen_nombre ,anio_academico ,a.llamado_nombre  ,   min(fecha) as fecha_inicio , max(fecha) as fecha_fin  from mig_actas_examen a where a.`_idfacultad`  = 3
and a.`_cal_equivalencia`  = 0
group by a.llamado_nombre 




select  a.turno_examen_nombre ,anio_academico ,a.llamado_nombre  ,   DATE_FORMAT( min(fecha), '%d/%m/%Y') as fecha_inicio , DATE_FORMAT( max(fecha), '%d/%m/%Y') as fecha_fin  from mig_actas_examen a
 where a.`_idfacultad`  = 14
and a.`_cal_equivalencia`  = 0
group by a.llamado_nombre     