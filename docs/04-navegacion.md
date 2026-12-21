# Navegación (igual al prototipo de Figma)

Sacado de las interacciones del prototipo. Cada fila es «toque → pantalla destino».

## Nav inferior

Mesas → 02 · Comandas → 13 · Ventas → 09 · Inventario → 10 · Ajustes → 12.
El mesero solo ve **Mesas** y **Comandas**; el dueño ve las cinco.

## 1 · Acceso y mesas

| Pantalla | Toque | Destino |
| --- | --- | --- |
| 01 Ingreso | Continuar con Google | 02 Mesas |
| 01 Ingreso | Entrar con PIN de mesero | 01b PIN |
| 01b PIN | Atrás | 01 Ingreso |
| 01b PIN | Tecla ✓ (entrar) | 02 Mesas |
| 02 Mesas | Mesa libre (1, 4, 6, 8, 9) | 03 Tomar pedido |
| 02 Mesas | Mesa ocupada o por cobrar (2, 3, 5, 7) | 05 Revisar orden |
| 02 Mesas | Para llevar · Domicilio · Nueva orden | 02b Nueva orden |
| 02b Nueva orden | Fondo oscuro · X | 02 Mesas |
| 02b Nueva orden | Crear orden y tomar pedido | 03 Tomar pedido |

## 2 · Pedido y comanda

| Pantalla | Toque | Destino |
| --- | --- | --- |
| 03 Tomar pedido | Atrás | 02 Mesas |
| 03 Tomar pedido | Fila de producto | 04 Nota para cocina |
| 03 Tomar pedido | Barra del carrito | 05 Revisar orden |
| 04 Nota para cocina | Fondo oscuro · X · Agregar | 03 Tomar pedido |
| 05 Revisar orden | Atrás | 02 Mesas |
| 05 Revisar orden | Enviar comanda | 14 Imprimir comanda |
| 05 Revisar orden | Cobrar mesa | 06 Cobrar efectivo |
| 13 Comandas | Reintentar · Reimprimir | 14 Imprimir comanda |
| 14 Imprimir comanda | Atrás | 05 Revisar orden |
| 14 Imprimir comanda | Imprimir comanda · Solo pantalla | 13 Comandas |

## 3 · Cobro de mesa

| Pantalla | Toque | Destino |
| --- | --- | --- |
| 06 Efectivo | Atrás | 05 Revisar orden |
| 06 Efectivo | Método Nequi · Método QR | 07 Nequi / QR |
| 06 Efectivo | Confirmar pago | 08 Pago confirmado |
| 07 Nequi / QR | Atrás | 06 Efectivo |
| 07 Nequi / QR | Confirmar recibido | 08 Pago confirmado |
| 08 Pago confirmado | Imprimir recibo · Compartir | 15 Imprimir recibo |
| 08 Pago confirmado | Liberar mesa | 02 Mesas |
| 15 Imprimir recibo | Atrás | 08 Pago confirmado |
| 15 Imprimir recibo | Imprimir recibo · Enviar WhatsApp | 02 Mesas |

## 4 · Administración (solo dueño)

| Pantalla | Toque | Destino |
| --- | --- | --- |
| 09 Ventas | Cerrar caja | 16 Cerrar caja |
| 10 Inventario | Entrada de mercancía | 17 Entrada de mercancía |
| 11 Menú y precios | Atrás | 12 Ajustes |
| 12 Ajustes | Menú y precios | 11 Menú y precios |
| 16 Cerrar caja | Atrás | 09 Ventas |
| 16 Cerrar caja | Cerrar turno | 16b Imprimir cierre |
| 16b Imprimir cierre | Atrás | 16 Cerrar caja |
| 16b Imprimir cierre | Imprimir cierre · Solo pantalla | 01 Ingreso |
| 17 Entrada de mercancía | Atrás · Guardar entrada | 10 Inventario |
