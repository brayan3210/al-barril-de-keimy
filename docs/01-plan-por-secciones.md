# Plan por secciones y fases

El proyecto avanza en dos tramos:

1. **Secciones de diseño (v0.1 a v0.5).** Cada sección del Figma se pasa a Flutter idéntica, con la navegación del prototipo y datos de muestra. Al final se puede recorrer la app completa en el celular.
2. **Fases de lógica (v0.6 en adelante).** Se conecta cada pantalla a la base local, la impresora, los pagos y el respaldo, siguiendo el orden del plan del producto. La app se usa en el tráiler desde **v1.0.0**.

Cada sección o fase vive en su rama, se une a `main` con merge `--no-ff` y se etiqueta. Ver [02-flujo-git.md](02-flujo-git.md).

## Tramo 1 · Secciones de diseño

| Versión | Rama | Pantallas del Figma | Hecho cuando |
| --- | --- | --- | --- |
| v0.1.0 | `seccion-0/sistema-visual` | Paleta, tipografía, reglas UI, logo, nav inferior | Tema, fuentes, íconos y componentes base listos; la app abre |
| v0.2.0 | `seccion-1/acceso-y-mesas` | 01 Ingreso con Google · 01b PIN mesero · 02 Mesas · 02b Nueva orden | Se entra, se ve el plano de mesas y se abre la hoja de nueva orden |
| v0.3.0 | `seccion-2/pedido-y-comanda` | 03 Tomar pedido · 04 Nota para cocina · 05 Revisar orden · 13 Comandas · 14 Imprimir comanda | Ticket de comanda en vista previa de 58 mm |
| v0.4.0 | `seccion-3/cobro` | 06 Efectivo · 07 Nequi / QR · 08 Pago confirmado · 15 Imprimir recibo | Ticket de recibo en vista previa |
| v0.5.0 | `seccion-4/administracion` | 09 Ventas · 10 Inventario · 11 Menú y precios · 12 Ajustes · 16 Cerrar caja · 16b Imprimir cierre · 17 Entrada de mercancía | Ticket de cierre en vista previa; prototipo completo navegable |

Los tres tickets de la sección 5 del Figma (comanda, recibo y cierre) se construyen dentro de la sección que los muestra (14, 15 y 16b).

## Tramo 2 · Fases de lógica

Basado en el «Plan de trabajo por fases» del documento del producto.

| Versión | Rama | Qué se hace |
| --- | --- | --- |
| v0.6.0 | `fase-1/base-local` | drift + tablas (categoría, producto, receta, insumo, mesa, orden, pago, turno, usuario, ajustes), carga del catálogo, ingreso con Google y PIN |
| v0.7.0 | `fase-2/pedido-y-comanda` | Pedido real por mesa, envíos parciales a cocina, impresora Bluetooth ESC/POS y comanda impresa |
| v1.0.0 | `fase-3/cobro` | Efectivo con cambio, Nequi / QR con referencia, pago mixto, recibo impreso y por WhatsApp. **Primer APK para el negocio** |
| v1.1.0 | `fase-4/panel-del-duenio` | Turnos, cierre de caja, ventas por método y por hora, top de productos, ticket de cierre |
| v1.2.0 | `fase-5/inventario-y-respaldo` | Insumos, recetas, descuento automático, alertas, entradas; respaldo y restauración en Drive |
| v1.3.0 | `fase-6/ajuste-en-campo` | Correcciones tras noches reales de servicio, exportar ventas a CSV |

## Decisiones tomadas

- **Un solo celular, todo local.** No hay servidor ni PC. La base SQLite del celular es la única fuente de verdad; Drive solo guarda copias.
- **Proyecto independiente de FoodTrack:** repositorio, base de datos, marca y diseño propios. No comparten código.

### Reglas de negocio que se reciclan de FoodTrack

Brayan pidió reciclar las reglas de FoodTrack que sirven aquí y dejar las demás. Cada una se aplica en la fase que la usa:

| Regla de FoodTrack | Aquí | Fase |
| --- | --- | --- |
| El turno no se cierra a medianoche: lo que se vende después sigue en el mismo turno hasta «Cerrar caja». | Sí | 4 |
| Un turno = un cierre con número correlativo; cerrado queda solo para leer. | Sí | 4 |
| El turno nace con la primera orden. | Sí | 2 |
| Comandar nunca se bloquea por inventario: si un insumo se acaba, queda en negativo y se avisa. | Sí | 5 |
| El inventario se descuenta por receta al enviar a cocina; lo anulado devuelve sus insumos. | Sí | 5 |
| Quitar algo ya enviado a cocina exige motivo y queda registrado; no se borran órdenes ni comandas. | Sí | 2 |
| Una orden con todo anulado y sin pagos deja la mesa libre y no cuenta como venta. | Sí | 2 |
| La cuenta se cierra solo cuando los pagos suman el total (pago mixto o dividido). | Sí | 3 |
| Efectivo esperado = base + lo cobrado en efectivo (también la parte en efectivo de un pago mixto). | Sí | 4 |
| Las diferencias de caja no se borran: se cierra con nota o queda «Sin justificar». | Sí | 4 |
| No se cierra caja con cuentas abiertas. | Sí | 4 |
| La base de caja se registra una sola vez por turno y no tiene valor por defecto. | Sí | 4 |
| Ventas del turno = solo lo cobrado; se compara con el mismo día de la semana anterior. | Sí | 4 |
| PIN de 4 dígitos guardado solo como hash, con bloqueo creciente tras varios fallos. | Sí | 1 |
| El dueño puede entrar con PIN cuando no hay internet. | Sí | 1 |
| Referencia de Nequi/QR opcional (aquí el dueño puede volverla obligatoria, como dice el plan). | Sí | 3 |
| Respaldo al cerrar caja; se guardan 30 días y uno por mes. | Sí | 5 |
| APK firmado con una llave propia guardada fuera del repositorio. | Sí | 3 |
| Arqueo a ciegas (cifras ocultas hasta contar). | No: el Figma de 16 muestra el esperado. | — |
| Servidor, cola de sincronización, números provisionales, varios teléfonos y vinculación. | No: aquí hay un solo celular. | — |
| Conciliación de Nequi/QR y corrección del medio de pago. | No: no tiene diseño en el Figma. | — |
| Respaldos cifrados, informe del mes por correo, PDF y Excel. | No: el respaldo va a la carpeta privada de la app en el Drive del dueño; para el contador se exporta CSV (fase 6). | — |
| Actualizar la app desde la app. | No: el APK se instala directo. | — |

## Preguntas de diseño abiertas

El Figma no define estos casos; se resuelven antes de la fase que los toca:

- **02b con tipo «Mesa»:** la hoja no dice cómo se elige la mesa. *Resuelto en la fase 2:* con el tipo Mesa la hoja muestra las mesas libres para elegir una.
- **02b para llevar:** se ocultan dirección y valor del domicilio (solo aplican a domicilios).
- **01b «Nuevo» mesero:** no tiene destino en el prototipo; los meseros se crean en Ajustes → Usuarios (fase 1).
- **Nav del mesero:** el Figma solo dibuja la de 5 pestañas; con 2 pestañas se reparten parejas.
- **Datos entre pantallas:** *resuelto en la fase 2:* 02, 03, 04, 05, 13 y 14 leen y guardan la orden real.
- **03 · quitar algo ya enviado:** *resuelto en la fase 2 con la regla de FoodTrack:* lo que no se ha enviado se quita con el contador; lo que ya está en cocina abre la hoja «Quitar de la orden», que pide cantidad y motivo y deja registrado quién lo quitó.
- **03 · buscar producto:** el botón de la lupa no tiene pantalla de resultados en el Figma.
- **03 · barra de la orden sin productos nuevos:** dice «Todo enviado a cocina» (texto que no está en el Figma).
- **13 · filtro y «Lista»:** *resuelto en la fase 2:* el filtro y «Lista» funcionan; una comanda lista muestra «Devolver» (no está en el Figma) por si se marcó por error. La comanda resaltada en naranja es la que no se imprimió.
- **14 · «Cambiar» impresora:** *resuelto en la fase 2:* abre la lista de equipos emparejados en el Bluetooth del celular. El modelo PT-210 es el del prototipo; el real se confirma con Keimy.
- **Nombre «Coca-Cola 1,5 L»:** el catálogo, la 13 y la 17 lo escriben con coma; la 05 y la 10 del Figma dicen «1.5 L». Se dejó con coma en todas.
- **Ticket de comanda:** *regla definida en la fase 2:* sin tildes, productos en mayúsculas y en letra grande (16 caracteres), «1,5 L» se junta a «1,5L» si no cabe y una palabra corta («al», «de»…) no queda sola al final del renglón. Así sale idéntico al Figma. El pie dice «Caja 1», como el Figma (hay un solo celular).
- **«2 personas» en la comanda:** la orden puede guardar cuántas personas son, pero ninguna pantalla del Figma lo pregunta; mientras no se anote, ese texto no sale.
- **«Conectada · papel OK»:** la app no puede saber si hay papel, así que dice solo «Conectada», y solo después de una impresión que salió bien. Antes dice «sin probar» y, si falla, «sin conexión».
- **Página de códigos:** los tickets van sin tildes; el «·» del Figma se manda en la página PC850, que traen casi todas las térmicas genéricas. Si la del tráiler imprime un símbolo raro, se cambia en la fase 6.
- **Para llevar y Domicilio con órdenes abiertas:** el prototipo siempre abre 02b. Si ya hay órdenes abiertas de ese tipo, la app primero las lista (para volver a ellas) con un botón para crear otra.
- **Número Nequi del Figma:** 07, 12 y el recibo traen un número que parece del negocio. Como el repositorio es público, la app muestra **300 000 0000** de ejemplo; el real se escribe en el celular (Ajustes → Medios de pago) y nunca se sube.
- **06 · dividir cuenta:** *resuelto en la fase 3:* al dividir entre N se cobra lo que falta en N partes (redondeadas a $100; la última cuadra el total). Debajo del total sale «Parte 1 de 2 · total $82.000» (no está en el Figma).
- **06 · recibido menor que el total y pago mixto:** *resuelto en la fase 3 con la regla de FoodTrack (la cuenta se cierra solo cuando los pagos suman el total):* si el cliente entrega menos, el botón dice «Registrar abono» y el resto se cobra con otro medio. La nota de 06 ya no nombra un botón «Pago mixto» que no existe: explica cómo hacerlo.
- **06 · lo recibido:** arranca en «Exacto» (lo más rápido en la caja); los billetes sugeridos siguen como en el Figma.
- **07 · QR Bancolombia / Bre-B:** *resuelto en la fase 3:* el selector cambia entre Nequi y QR; las dos usan la misma tarjeta con la imagen que el dueño carga en Ajustes → Medios de pago.
- **07 · sin imagen de QR:** la app no muestra un QR de ejemplo (llevaría el pago a ninguna parte): muestra «Carga la imagen del QR en Ajustes → Medios de pago».
- **07 · foto del comprobante:** *resuelto en la fase 3:* abre la cámara y la foto queda guardada en el celular con el pago.
- **08 · resumen:** *resuelto en la fase 3:* muestra el pago real; con varios medios dice «Mixto».
- **05 · propina:** tocar «Propina sugerida» abre una hoja con «Sin propina» y «10 %» (sin diseño propio). Se suma al total y sale en el recibo.
- **Medios de pago:** pantalla sin diseño en el Figma: número de Nequi, imagen del QR de Nequi y del QR Bancolombia/Bre-B (de la galería) y «Pedir siempre la referencia».
- **15 · recibo por WhatsApp:** comparte una imagen del recibo con el menú de Android; el cajero elige WhatsApp y el chat (sin API de pago, como dice el plan).
- **15 · ícono de «Enviar por WhatsApp»:** el Figma usa el ojo (en 08 usa compartir); se dejó el ojo.
- **12 · «Usuarios y PIN»:** el Figma dice «Keimy (dueño) · Andrés (mesero)», pero 01b muestra 3 meseros. Con datos reales, la app dice «3 meseros» cuando hay más de uno.
- **09 · Semana, Mes y Rango:** *resuelto en la fase 4:* suman los turnos de los últimos 7 días, del mes o del rango elegido (calendario de Android) y se comparan con el período anterior. «Hoy» es el turno abierto o el último. La bajada sale en rojo con la flecha hacia abajo (el Figma solo dibuja la subida).
- **09 · ventas por hora:** *resuelto en la fase 4:* barras con lo cobrado en cada hora, en el orden del servicio (después de medianoche va al final).
- **16 · sobra dinero o cuadra exacto:** si sobra, «Sobran $X · agrega una nota» (no está en el Figma); tocarlo abre la hoja para escribir la nota. Las diferencias no se borran: el ticket lleva la nota o «Sin justificar» (regla de FoodTrack).
- **16 · base de caja:** si el turno no tiene base, en lugar del valor sale «Registrar»; se registra una sola vez y no tiene valor por defecto (regla de FoodTrack). Sin base no se cierra.
- **16 · conteo:** arranca en cero; el Figma muestra un conteo de ejemplo.
- **16b · «Imprimir y respaldar» y «Solo respaldar»:** el turno ya quedó cerrado en 16 («Cerrar turno»); estos botones imprimen y cierran la sesión → 01, como en el prototipo. El respaldo a Drive llega en la fase 5 (hasta entonces el ticket dice «Respaldo Drive pendiente»).
- **10 · lupa y filtros:** *resueltos en la fase 5:* la lupa abre un campo de búsqueda y los filtros (Todo, Bebidas, Insumos, Bajo stock) funcionan.
- **10 · color y largo de la barra:** *regla definida en la fase 5, sacada del Figma:* roja en el mínimo o por debajo, amarilla hasta 1,5 veces el mínimo y verde por encima. El largo compara lo que hay con cuatro veces el mínimo (coincide con cinco de las ocho barras del Figma; las otras tres cambian unos píxeles).
- **10 · insumos sin controlar:** los que no tienen mínimo ni existencias (por ejemplo, las bebidas que el negocio aún no cuenta) no salen en la lista hasta que se les pone mínimo o llega una entrada; un botón al final los muestra. Tocar un insumo abre el conteo físico (deja un ajuste registrado) y el mínimo; «Agregar insumo» crea uno nuevo.
- **17 · total de la factura:** el Figma dice $503.200, pero 24 × $5.200 + 24 × $2.900 + 10 × $28.000 + 40 × $700 = **$502.400**. La app muestra la suma, que se recalcula con cada contador.
- **17 · agregar producto y foto de la factura:** *resuelto en la fase 5:* «Agregar producto» elige el insumo y su costo por unidad; tocar un producto cambia su costo; la foto abre la cámara. «Guardar entrada» suma al inventario y guarda el último costo. La pantalla arranca vacía (el Figma muestra una factura de ejemplo).
- **11 · «Al barril 11»:** el catálogo tiene 10 productos al barril (25 en total, como dice el mismo Figma). La app cuenta desde el catálogo y muestra 10.
- **11 · categorías, precio, recetas y productos nuevos:** *resuelto en las fases 2 y 5:* las categorías cambian la lista, el precio se edita tocándolo, el nombre abre la receta (qué insumos descuenta) y «+» agrega un producto. La tarjeta de receta muestra la receta real del producto (el Figma escribe «1 pan · 150 g carne de res · 1 tajada queso · salsas»; la app pone el nombre de cada insumo y no cuenta las salsas).
- **Recetas iniciales:** la base nace con las bebidas (1 und cada una), la hamburguesa (receta de ejemplo del Figma), el wrap (1 tortilla), la rellena y la mixta (1 rellena). Las de las picadas y el sándwich están por confirmar con Keimy.
- **12 · correo del dueño:** el Figma muestra un correo que parece real. Como el repositorio es público, la app usa **keimy@ejemplo.com**; el real llega con el ingreso de Google (fase 1).
- **12 · opciones sin pantalla:** *resueltas en las fases 1 a 5* con los componentes de la app: impresora (elegir y probar), medios de pago, usuarios y PIN, mesas, datos del negocio, «Respaldar ahora» y «Restaurar» (lista de respaldos y confirmación). El detalle de la impresora se corta en el Figma; la app lo termina en «…».
- **09 · exportar ventas:** botón al final de Ventas (no está en el Figma): comparte un CSV con las órdenes cobradas del período (separado por «;», con tildes legibles en Excel).
- **Ajuste en campo:** las correcciones de velocidad y textos salen de noches reales de servicio; la lista de qué revisar está en [06-prueba-en-campo.md](06-prueba-en-campo.md).
- **02 · «Respaldado»:** el chip sale verde si hubo un respaldo en las últimas 36 horas; si no, dorado con «Sin respaldo».

## Pendientes por confirmar con Keimy (del plan)

- Modelo exacto de la impresora térmica.
- Productos marcados con * en el catálogo.
- Número Nequi y QR que se mostrarán al cliente.
- Validar el logo vectorizado contra el letrero.
