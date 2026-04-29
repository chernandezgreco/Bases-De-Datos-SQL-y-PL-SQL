/*Ejercicio 5: cuando calculmaos una funcion de grupo s emanda al having despues del grupo by.
el having depende del gruoup by.

Realizar una consulta que muestre código de artículo, detalle y cantidad de egresos de
stock que se realizaron para ese artículo en el año 2012 (egresan los productos que
fueron vendidos). Mostrar solo aquellos que hayan tenido más egresos que en el 2011.*/
*/

SELECT prod_codigo, prod_detalle, sum(item_cantidad)
FROM item_factura join factura on fact_tipo+fact_sucursal+fact_numero = item_tipo+item_sucursal+item_numero
join producto on prod_codigo = item_producto
WHERE year(fact_fecha) = 2012
GROUP BY prod_codigo, prod_detalle
HAVING sum(item_cantidad)>(select isnull (sum (item_cantidad), 0)
from item_factura join factura on fact_tipo+fact_sucursal+fact_numero = item_tipo+item_sucursal+item_numero
where year(fact_fecha) =2011 and prod_codigo = item_producto)