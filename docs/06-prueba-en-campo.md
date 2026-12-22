# 06 · Prueba en campo

La fase 6 del plan es usar la app una o dos noches de servicio real y corregir lo que haga falta. Esta lista dice qué revisar antes y durante esas noches. Lo que salga se anota al final, en «Ajustes pendientes», y se arregla en una versión 1.3.x.

## Antes de la primera noche

1. **Google:** el proyecto de Google Cloud con el cliente Android (huella SHA-1 de la llave del APK) y el cliente web, como dice [05-google-y-drive.md](05-google-y-drive.md). Sin esto el dueño no puede entrar la primera vez.
2. **APK firmado:** `flutter build apk --release --dart-define-from-file=config/google.json` con la llave de `%USERPROFILE%\AlBarril-firma` ([03-guia-desarrollo.md](03-guia-desarrollo.md#firma-del-apk)). Guarda una copia de esa carpeta fuera del PC.
3. **Primer ingreso** en el celular del negocio con la cuenta de Google de Keimy. En **Ajustes**:
   - **Usuarios y PIN:** un PIN para Keimy (para entrar sin internet) y los meseros con su PIN.
   - **Datos del negocio:** teléfono de domicilios, NIT si lo hay, encabezado y pie del recibo.
   - **Medios de pago:** número de Nequi e imágenes de los QR (guardadas antes desde la app del banco).
   - **Mesas:** cuántas hay en el tráiler.
   - **Impresora térmica:** emparejarla en el Bluetooth de Android y elegirla; tocar «Probar».
   - **Menú y precios:** revisar los productos marcados con * en el plan, los precios y las recetas.
4. **Inventario:** poner el mínimo de cada insumo que se va a controlar y cargar lo que hay con una **Entrada de mercancía** (o con el conteo físico de cada insumo).
5. **Respaldo:** tocar «Respaldar ahora» una vez con internet: Google pide el permiso de Drive la primera vez.

## Durante el servicio

| Qué mirar | Por qué |
| --- | --- |
| La comanda sale completa y legible | Ancho de 32 caracteres y letra grande de 16: algunas térmicas cortan distinto. |
| El «·» y las mayúsculas del ticket | La app usa la página de códigos PC850; si sale un símbolo raro, hay que cambiarla. |
| El corte del papel | Si la térmica no corta, apagar «Corte automático» en la vista previa (se recuerda). |
| El logo del recibo | Se imprime como imagen de 1 bit; si sale muy grande o borroso, se ajusta el ancho. |
| La velocidad al tomar pedido | Anotar qué pantalla se demora y con cuántas órdenes abiertas. |
| Para llevar y domicilio | Que se encuentren fácil desde Mesas. |
| Pagos mixtos y cuentas divididas | Que el abono y la parte que falta se entiendan. |
| Nequi/QR | Que el QR se vea bien en pantalla y que el cajero confirme solo después de ver el dinero. |

## Al cerrar

1. Cobrar todas las cuentas (la app no deja cerrar con cuentas abiertas).
2. **Ventas → Cerrar caja:** registrar la base si no se registró, contar billetes y monedas, escribir la nota si hay diferencia.
3. **Imprimir y respaldar:** el ticket debe decir «Respaldo Drive OK …». Si dice «fallo», revisar internet y tocar «Respaldar ahora» en Ajustes.
4. **Exportar ventas (CSV)** desde Ventas si el contador lo pide: abre el menú de compartir de Android (correo, Drive, WhatsApp).

## Ajustes pendientes

Anotar aquí lo que salga de las noches de prueba (qué pasó, en qué pantalla y qué se espera):

- (vacío por ahora)
