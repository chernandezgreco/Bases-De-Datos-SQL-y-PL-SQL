/*
ANOTACIONES CLASE 28/04
Ejercicio 5: cuando calculmaos una funcion de grupo s emanda al having despues del grupo by.
el having depende del gruoup by.


5)Realizar una consulta que muestre código de artículo, detalle y cantidad de egresos de
stock que se realizaron para ese artículo en el año 2012 (egresan los productos que
fueron vendidos). Mostrar solo aquellos que hayan tenido más egresos que en el 2011.*/


SELECT prod_codigo, prod_detalle, sum(item_cantidad)
FROM item_factura join factura on fact_tipo+fact_sucursal+fact_numero = item_tipo+item_sucursal+item_numero
join producto on prod_codigo = item_producto
WHERE year(fact_fecha) = 2012
GROUP BY prod_codigo, prod_detalle
HAVING sum(item_cantidad)>(select isnull (sum (item_cantidad), 0)
from item_factura join factura on fact_tipo+fact_sucursal+fact_numero = item_tipo+item_sucursal+item_numero
where year(fact_fecha) =2011 and prod_codigo = item_producto)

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

-- 7)
/*
Generar una consulta que muestre para cada artículo código, detalle, mayor precio
menor precio y % de la diferencia de precios (respecto del menor Ej.: menor precio =
10, mayor precio =12 => mostrar 20 %). Mostrar solo aquellos artículos que posean
stock.
*/
--AMBOS ESTAN BIEN (el 2 mejor)

--forma 1: no e siterativa
SELECT prod_codigo, prod_detalle, MAX(item_precio) as maximoPrecio, MIN(item_precio) minimoPrecio, STR((MAX(item_precio) - MIN(item_precio))/ MIN(item_precio) * 100, 6, 2) as diferenciaDePrecios
FROM Producto
JOIN STOCK on stoc_producto = prod_codigo
JOIN Item_Factura ON item_producto = prod_codigo
WHERE stoc_cantidad > 0
GROUP BY prod_codigo, prod_detalle

--forma 2: es mas rapido que el de arriba. es mas estatica que la de arriba. no hace falta cambiar la estructuta del sel si se agregan campos

SELECT prod_codigo, prod_detalle, MAX(item_precio) as maximoPrecio, MIN(item_precio) minimoPrecio, STR((MAX(item_precio) - MIN(item_precio))/ MIN(item_precio) * 100, 6, 2) as diferenciaDePrecios
FROM Producto
JOIN STOCK on stoc_producto = prod_codigo
JOIN Item_Factura ON item_producto = prod_codigo
WHERE prod_codigo in (SELECT distinct stoc_producto FROM stock WHERE stoc_cantidad > 0)
GROUP BY prod_codigo, prod_detalle

-- el right solo se usa cuanod ya tenes un select y tenes q mandarke una cosa mas ademas de lo que esta

-- 8)
/*
Mostrar para el o los artículos que tengan stock en todos los depósitos, nombre del
artículo, stock del depósito que más stock tiene.
*/