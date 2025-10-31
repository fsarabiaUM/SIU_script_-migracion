select d.codigo , a.permite_promocion   from sga_elementos_plan a
inner join sga_elementos_revision  s
on a.elemento_revision  = s.elemento_revision 
inner join sga_elementos d
on s.elemento  = d.elemento 
 where not d.codigo  is null
 and  a.permite_promocion   = 'S'