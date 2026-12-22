# Guía de desarrollo

## Arquitectura: todo en el celular

No hay servidor ni PC. La app corre sola en un Android:

```
┌──────────────── Celular del negocio ────────────────┐
│  Pantallas (Flutter)                                │
│     │                                               │
│  Repositorios  ──►  SQLite local (drift)  ◄── única │
│     │                                       fuente  │
│     ├──► Impresora térmica Bluetooth (ESC/POS)      │
│     └──► Google Drive del dueño (solo copias)       │
└─────────────────────────────────────────────────────┘
```

- La base SQLite es la **única fuente de verdad**. Drive solo guarda copias del archivo (al cerrar caja y con «Respaldar ahora»).
- Las pantallas leen y guardan por **repositorios** (`lib/datos/repos/`), que reciben `Servicios` desde el contexto (`context.servicios`). Las consultas «en vivo» de drift (`watch`) redibujan la pantalla cuando cambia la base. Desde la fase 5 todas las pantallas salen de la base; los datos del Figma viven solo en las pruebas (`test/ayudas/demo.dart`). Si algún día hacen falta dos celulares, se cambian los repositorios por Firestore sin tocar las pantallas.
- Cada ítem de una orden guarda el **precio del momento**, así un cambio de precio no altera reportes pasados.
- Ventas, pagos, anulaciones y movimientos de inventario **solo se agregan**: no se editan ni se borran; los totales se calculan a partir de ellos.
- La hora sale de `Reloj` (`servicios.reloj`), nunca de `DateTime.now()` en una pantalla: las pruebas usan un reloj fijo para que las capturas no cambien.

### Base local

- Esquema en `lib/datos/base/tablas.dart` (usuarios, ajustes, categorías, productos, insumos, recetas, entradas, movimientos, turnos, órdenes, ítems, anulaciones, comandas y pagos). El esquema completo nació en la fase 1 para que las fases siguientes no necesiten migraciones antes de la v1.0.0.
- Una base nueva se carga con `Semilla`: el catálogo de 25 productos del plan, los insumos del Figma y las recetas conocidas.
- Tras cambiar `tablas.dart` se regenera el código: `dart run build_runner build`.
- Pruebas: `BaseDatos.memoria()` abre una base en memoria; `test/ayudas/demo.dart` carga los datos del Figma (usuarios, órdenes, turno) para que las capturas sigan iguales.

## Carpetas

```
lib/
  main.dart                 arranque, orientación vertical, barra de estado
  app/
    app.dart                MaterialApp, tema, servicios y sesión
    rutas.dart              todas las rutas (go_router) y la guardia de sesión
    servicios.dart          base, repositorios, reloj y servicios del celular
    sesion.dart             quién entró: dueño (Google o PIN) o mesero (PIN)
    reloj.dart              hora del celular (fija en las pruebas)
  core/
    tema/                   colores, tipografía y tema (tokens del Figma)
    formato/                pesos colombianos ($54.000) y horas (6:02 p. m.)
    widgets/                componentes compartidos: ícono, logo, botones,
                            contador, campos, hojas, encabezados, ticket,
                            vista de impresión, nav
  datos/
    base/                   tablas drift, base y carga inicial
    repos/                  repositorios (ajustes, usuarios, …)
  servicios/
    cuenta_google.dart      ingreso del dueño y token de Drive
    impresion/              ESC/POS, tickets (comanda, recibo, cierre) e impresora
    respaldo/               copias en el Drive del dueño (appDataFolder)
    fotos.dart              cámara y galería (comprobantes, facturas, QR)
    exportar_csv.dart       ventas para el contador
android/app/src/main/kotlin/…/
  ImpresoraBluetooth.kt     conexión Bluetooth clásica con la térmica
  pantallas/
    sistema_visual/         sección 0 (hoja de referencia)
    acceso_y_mesas/         sección 1
    pedido_y_comanda/       sección 2
    cobro/                  sección 3
    administracion/         sección 4
assets/
  fonts/                    Bebas Neue, Poppins, Space Mono (OFL)
  icons/                    íconos SVG exportados del Figma
  logo/                     logo a color y logo 1 bit para tickets
config/
  google.ejemplo.json       plantilla del ID de cliente de Google (ver docs/05)
test/
  ayudas/                   fuentes, teléfono 390 × 844, base demo y Google falso
  datos/                    pruebas de la base y los repositorios
  capturas/                 PNG de cada pantalla (comparar contra el Figma)
```

## Reglas del diseño (sección 0 del Figma)

- **Colores:** solo los de `Colores` (`lib/core/tema/colores.dart`). Nunca un `Color(0x…)` suelto en una pantalla.
- **Texto:** `Tipo.bebas` para títulos y totales, `Tipo.poppins` para la interfaz, `Tipo.mono` para tickets. Tamaños, pesos y espaciado tal cual el Figma.
- **Íconos:** `IconoSvg(Icono.x)`. Son los SVG del Figma; para uno nuevo se exporta del Figma a `assets/icons/` y se agrega al enum `Icono`. Nunca emojis.
- **Toques de 48 px o más.** Se usa con prisa y con una mano.
- **Estados con color y texto**, nunca solo color (Libre / Ocupada / Por cobrar).
- **Precios siempre visibles** y en COP con `cop()`.
- Medidas del Figma: pantalla de 390 px, márgenes laterales de 20 px, radios de 14 a 20 px.
- **Textos siempre con `Tipo`**: fija el espaciado de letras (si no, se hereda el 0.25 del tema Material y el texto sale más ancho que en el Figma) y la altura de línea «normal» de Figma redondeada al píxel (Poppins 11 → 17, Bebas 36 → 43).
- **Cada control es un nodo propio para TalkBack:** `Pulsable` e `Interruptor` usan `Semantics(container: true)`. Sin eso, dentro de una fila o lista el lector de pantalla mezcla el control con el texto de al lado y no se puede llegar a él.
- **Datos del negocio fuera del repositorio:** el Figma trae un número de Nequi y un correo que parecen reales; en el código van los de ejemplo (`300 000 0000`, `keimy@ejemplo.com`).

## Agregar una pantalla

1. Abrir el frame en el Figma y anotar medidas, textos e íconos.
2. Exportar los íconos que falten a `assets/icons/` y sumarlos a `Icono`.
3. Crear la pantalla en `lib/pantallas/<seccion>/` usando los componentes de `core/widgets`.
4. Registrar la ruta en `lib/app/rutas.dart` y conectar los botones según [04-navegacion.md](04-navegacion.md).
5. Agregar su captura en `test/` y revisar el PNG contra el Figma.
6. `flutter analyze` y `flutter test` en verde antes del commit.

## Capturas de pantalla (pruebas golden)

Las pruebas dibujan cada pantalla en un teléfono de 390 × 844 con las fuentes reales y guardan el PNG en `test/capturas/`. Sirven para comparar contra el Figma y para notar cambios visuales sin querer.

```bash
flutter test                    # compara contra las capturas guardadas
flutter test --update-goldens   # vuelve a generar las capturas tras un cambio a propósito
```

Las pruebas no tienen las fuentes del sistema: un carácter que no está en Poppins (como «→» en 07) sale como un cuadro en la captura, pero en el celular Android lo dibuja con su fuente del sistema.

## Firma del APK

El APK del negocio se firma con una llave propia que **no** está en el repositorio (regla reciclada de FoodTrack): sin esa llave no se pueden instalar actualizaciones encima de la app que ya está en el celular.

- La llave vive en `%USERPROFILE%\AlBarril-firma\` (`al-barril.jks` y `key.properties` con la contraseña). Otra ruta se indica con la variable `AL_BARRIL_FIRMA`.
- **Guarda una copia de esa carpeta** (por ejemplo, en una memoria USB). Si se pierde, hay que desinstalar la app del celular (y con ella sus datos) para instalar la nueva.
- Sin la llave, `flutter build apk --release` se detiene con el aviso «Falta la llave de firma».
- La huella SHA-1 de esta llave va en el cliente Android de Google Cloud (ver [05-google-y-drive.md](05-google-y-drive.md)).

APK para el celular del negocio:

```bash
flutter build apk --release --dart-define-from-file=config/google.json
# queda en build/app/outputs/flutter-apk/app-release.apk
```

## Probar en el celular

```bash
flutter devices                 # el celular conectado por USB debe aparecer
flutter run                     # modo depuración
flutter run --route=/sistema-visual   # abre la hoja del sistema visual
```
