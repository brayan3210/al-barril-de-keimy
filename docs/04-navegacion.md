# Navegación (igual al prototipo de Figma)

Sacado de las interacciones del prototipo. Cada fila es «toque → pantalla destino».

## Nav inferior

Mesas → 02 · Comandas → 13 · Ventas → 09 · Inventario → 10 · Ajustes → 12.
El mesero solo ve **Mesas** y **Comandas**; el dueño ve las cinco.

## Sesión (desde la fase 1)

- Sin sesión, cualquier pantalla lleva a **01 Ingreso** (salvo 01b y la hoja del sistema visual).
- Con sesión, 01 y 01b llevan a **02 Mesas**: al volver a abrir la app sigue el mismo usuario.
- El mesero que intente abrir una pantalla del dueño vuelve a **02 Mesas**.
- El avatar de 02 Mesas y la cuenta de 12 Ajustes abren la hoja de sesión con «Cerrar sesión» → **01 Ingreso**.

## 1 · Acceso y mesas

| Pantalla | Toque | Destino |
| --- | --- | --- |
| 01 Ingreso | Continuar con Google | 02 Mesas |
| 01 Ingreso | Entrar con PIN de mesero | 01b PIN |
| 01b PIN | Atrás | 01 Ingreso |
| 01b PIN | Tecla ✓ (entrar) | 02 Mesas |
| 02 Mesas | Mesa libre | 03 Tomar pedido (la orden nace con el primer producto) |
| 02 Mesas | Mesa ocupada o por cobrar | 05 Revisar orden |
| 02 Mesas | Nueva orden | 02b Nueva orden |
| 02 Mesas | Para llevar · Domicilio sin órdenes abiertas | 02b Nueva orden |
| 02 Mesas | Para llevar · Domicilio con órdenes abiertas | Hoja con las abiertas (→ 05) y «Nueva…» (→ 02b) |
| 02b Nueva orden | Fondo oscuro · X | 02 Mesas |
| 02b Nueva orden | Crear orden y tomar pedido | 03 Tomar pedido |

## 2 · Pedido y comanda

| Pantalla | Toque | Destino |
| --- | --- | --- |
| 03 Tomar pedido | Atrás | 02 Mesas |
| 03 Tomar pedido | Fila de producto | 04 Nota para cocina |
| 03 Tomar pedido | Barra del carrito | 05 Revisar orden |
| 04 Nota para cocina | Fondo oscuro · X · Agregar | 03 Tomar pedido |
| 03 Tomar pedido | − de algo ya enviado | Hoja «Quitar de la orden» (motivo) |
| 05 Revisar orden | Atrás | 02 Mesas |
| 05 Revisar orden | Producto nuevo | 04 Nota para cocina (editar) |
| 05 Revisar orden | Producto en cocina | Hoja «Quitar de la orden» (motivo) |
| 05 Revisar orden | Enviar comanda | 14 Imprimir comanda |
| 05 Revisar orden | Cobrar mesa | 06 Cobrar efectivo |
| 13 Comandas | Reintentar · Reimprimir | 14 Imprimir comanda (reimprime) |
| 13 Comandas | Lista · Devolver | Se queda en 13 (cambia de filtro) |
| 14 Imprimir comanda | Atrás | 05 Revisar orden |
| 14 Imprimir comanda | Imprimir comanda | Envía a cocina, imprime → 13 Comandas |
| 14 Imprimir comanda | Solo pantalla | Envía a cocina sin imprimir → 13 Comandas |
| 14 Imprimir comanda | Cambiar | Hoja para elegir la impresora |

## 3 · Cobro de mesa

| Pantalla | Toque | Destino |
| --- | --- | --- |
| 05 Revisar orden | Propina sugerida | Hoja «Propina» |
| 06 Efectivo | Atrás | 05 Revisar orden |
| 06 Efectivo | Método Nequi · Método QR | 07 Nequi / QR (por lo que falta o la parte) |
| 06 Efectivo | Confirmar pago (cubre lo que falta) | 08 Pago confirmado |
| 06 Efectivo | Registrar abono (menos de lo que falta) | Se queda en 06 con lo que falta |
| 07 Nequi / QR | Atrás | 06 Efectivo |
| 07 Nequi / QR | Confirmar recibido (cubre lo que falta) | 08 Pago confirmado |
| 07 Nequi / QR | Confirmar recibido (abono) | 06 Efectivo con lo que falta |
| 08 Pago confirmado | Imprimir recibo · Compartir | 15 Imprimir recibo |
| 08 Pago confirmado | Liberar mesa | 02 Mesas |
| 15 Imprimir recibo | Atrás | 08 Pago confirmado |
| 15 Imprimir recibo | Imprimir recibo · Enviar WhatsApp | 02 Mesas |

## 4 · Administración (solo dueño)

| Pantalla | Toque | Destino |
| --- | --- | --- |
| 09 Ventas | Cerrar caja | 16 Cerrar caja |
| 09 Ventas | Hoy · Semana · Mes · Rango | Cambia el período (Rango abre el calendario) |
| 09 Ventas | Exportar ventas (CSV) | Menú de compartir de Android |
| 10 Inventario | Entrada de mercancía | 17 Entrada de mercancía |
| 11 Menú y precios | Atrás | 12 Ajustes |
| 12 Ajustes | Menú y precios | 11 Menú y precios |
| 12 Ajustes | Usuarios y PIN | Usuarios y PIN (sin diseño en el Figma) |
| 12 Ajustes | Mesas | Hoja «Mesas» (sin diseño en el Figma) |
| 12 Ajustes | Datos del negocio | Datos del negocio (sin diseño en el Figma) |
| 12 Ajustes | Medios de pago | Medios de pago (sin diseño en el Figma) |
| 12 Ajustes | Cuenta del dueño | Hoja de sesión |
| 16 Cerrar caja | Atrás | 09 Ventas |
| 16 Cerrar caja | Cerrar turno | Cierra el turno → 16b Imprimir cierre |
| 16 Cerrar caja | Registrar (base) · Faltan/Sobran | Hojas «Base de caja» y «Nota del cierre» |
| 16b Imprimir cierre | Atrás | 09 Ventas (el turno ya quedó cerrado) |
| 16b Imprimir cierre | Imprimir cierre · Solo pantalla | Cierra la sesión → 01 Ingreso |
| 17 Entrada de mercancía | Atrás · Guardar entrada | 10 Inventario |
