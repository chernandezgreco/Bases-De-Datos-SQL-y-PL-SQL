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