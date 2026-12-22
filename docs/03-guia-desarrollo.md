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
- Las pantallas nunca leen la base directo. Hoy toman los datos de muestra del Figma de `lib/datos/muestra.dart`; en la fase 1 se cambian por **repositorios** sobre drift y ese archivo se borra. Si algún día hacen falta dos celulares, se cambia el repositorio por Firestore sin tocar las pantallas.
- Cada ítem de una orden guarda el **precio del momento**, así un cambio de precio no altera reportes pasados.

## Carpetas

```
lib/
  main.dart                 arranque, orientación vertical, barra de estado
  app/
    app.dart                MaterialApp, tema, sesión
    rutas.dart              todas las rutas (go_router), numeradas como el Figma
    sesion.dart             rol activo: dueño (Google) o mesero (PIN)
  core/
    tema/                   colores, tipografía y tema (tokens del Figma)
    formato/                pesos colombianos ($54.000) y horas (6:02 p. m.)
    widgets/                componentes compartidos: ícono, logo, botones,
                            contador, campos, hojas, encabezados, ticket,
                            vista de impresión, nav
  datos/                    modelos y datos de muestra (→ repositorios drift en fase 1)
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
test/
  ayudas/                   fuentes reales y teléfono 390 × 844 para capturas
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

## Probar en el celular

```bash
flutter devices                 # el celular conectado por USB debe aparecer
flutter run                     # modo depuración
flutter run --route=/sistema-visual   # abre la hoja del sistema visual
```
