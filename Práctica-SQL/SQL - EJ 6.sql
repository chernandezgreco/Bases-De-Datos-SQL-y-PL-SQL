-- 6)
/*

Mostrar para todos los rubros de artículos código, detalle, cantidad de artículos de ese
rubro y stock total de ese rubro de artículos. Solo tener en cuenta aquellos artículos que
tengan un stock mayor al del artículo ‘00000000’ en el depósito ‘00’.

*/

SELECT sum(isnull(stoc_cantidad, 0)), rubr_id, rubr_detalle, count(distinct (prod_codigo)) -- cuenta una sola vez por el distinct
FROM Rubro left join Producto on prod_rubro = rubr_id
left join Stock on prod_codigo = stoc_producto -- si hacemso un join solo perdemos el left join de arriba. ya que es acumulativo. intersecta el left join con otro join.
and prod_codigo in (SELECT stoc_producto FROM stock -- usa el and en el join para filtrar
GROUP BY stoc_producto
HAVING sum(stoc_cantidad) > (SELECT stoc_cantidad FROM stock WHERE stoc_producto = '00000000'
and stoc_deposito = '00'))
GROUP BY rubr_id, rubr_detalle
ORDER BY 4