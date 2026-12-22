# Al Barril de Keimy · POS móvil

App Android para el tráiler **Al Barril de Keimy**: toma pedidos por mesa, imprime la comanda en una térmica Bluetooth de 58 mm, cobra en efectivo, Nequi o QR y le muestra al dueño ventas e inventario.

Todo corre **en el celular**: sin PC, sin servidor y sin mensualidad. Los datos viven en una base SQLite local y se respaldan en el Google Drive del dueño.

| Capa | Elección |
| --- | --- |
| App | Flutter (Dart), solo Android |
| Base de datos | SQLite con drift (fase 1) |
| Ingreso | Google del dueño + PIN de 4 dígitos para meseros (fase 1) |
| Respaldo | Google Drive del dueño, carpeta oculta `appDataFolder` (fase 5) |
| Impresión | ESC/POS por Bluetooth, 58 mm, 32 caracteres por línea (fase 2) |
| Distribución | APK instalado directo en el celular |

- **Diseño:** prototipo de Figma «App POS — Al Barril de Keimy» (20 pantallas, 3 tickets, logo vectorial).
- **Plan del producto:** documento «Al Barril de Keimy — Plan de la app POS móvil».

## Estado

El trabajo va por **secciones**, cada una en su propia rama y con su etiqueta de versión. El detalle está en [docs/01-plan-por-secciones.md](docs/01-plan-por-secciones.md).

| Versión | Sección | Contenido | Estado |
| --- | --- | --- | --- |
| v0.1.0 | 0 · Sistema visual | Colores, tipografía, íconos, logo, nav inferior | Lista |
| v0.2.0 | 1 · Acceso y mesas | 01 Ingreso, 01b PIN, 02 Mesas, 02b Nueva orden | Lista |
| v0.3.0 | 2 · Pedido y comanda | 03, 04, 05, 13, 14 y ticket de comanda | Lista |
| v0.4.0 | 3 · Cobro de mesa | 06, 07, 08, 15 y ticket de recibo | Lista |
| v0.5.0 | 4 · Administración | 09, 10, 11, 12, 16, 16b, 17 y ticket de cierre | Lista |

Las secciones de diseño usaron **datos de muestra** (los mismos del Figma). La lógica real llega por fases:

| Versión | Fase | Contenido | Estado |
| --- | --- | --- | --- |
| v0.6.0 | 1 · Base local | drift, catálogo inicial, Google y PIN, usuarios, negocio y mesas | Lista |
| v0.7.0 | 2 · Pedido y comanda | Pedido real, envíos a cocina, anulaciones e impresora Bluetooth | Lista |
| v1.0.0 | 3 · Cobro | Efectivo, Nequi/QR, pago mixto, recibo impreso y por WhatsApp | Lista |
| v1.1.0 | 4 · Panel del dueño | Turnos, ventas, cierre de caja y ticket de cierre | Lista |
| v1.2.0 | 5 · Inventario y respaldo | Recetas, descuento automático, entradas y respaldo en Drive | Lista |
| v1.3.0 | 6 · Ajuste en campo | Exportar ventas a CSV y guía para las noches de prueba | Lista |

Para entrar con Google hay que configurar el ID de cliente una vez: [docs/05-google-y-drive.md](docs/05-google-y-drive.md).

## Cómo correrla

Requisitos: Flutter estable (3.50 o superior) y un celular Android con depuración USB, o un emulador.

```bash
flutter pub get
flutter run --dart-define-from-file=config/google.json
```

Sin `config/google.json` la app corre igual; en modo depuración «Continuar con Google» entra como un dueño de prueba.

APK para instalar en el celular del negocio (necesita la llave de firma, ver [docs/03](docs/03-guia-desarrollo.md#firma-del-apk)):

```bash
flutter build apk --release --dart-define-from-file=config/google.json
# queda en build/app/outputs/flutter-apk/app-release.apk
```

Pruebas y análisis antes de cada commit:

```bash
flutter analyze
flutter test
```

## Documentación

- [docs/01-plan-por-secciones.md](docs/01-plan-por-secciones.md): secciones de diseño, fases de lógica y versiones.
- [docs/02-flujo-git.md](docs/02-flujo-git.md): ramas, commits, etiquetas y publicación.
- [docs/03-guia-desarrollo.md](docs/03-guia-desarrollo.md): arquitectura local, carpetas y reglas de diseño.
- [docs/04-navegacion.md](docs/04-navegacion.md): a dónde lleva cada botón (igual al prototipo).
- [docs/05-google-y-drive.md](docs/05-google-y-drive.md): configurar Google (ingreso del dueño) y Drive (respaldos).
- [docs/06-prueba-en-campo.md](docs/06-prueba-en-campo.md): qué preparar y revisar en las primeras noches de servicio.

## Licencias de terceros

Las fuentes Bebas Neue, Poppins y Space Mono van incluidas en `assets/fonts` bajo la SIL Open Font License (ver los `OFL-*.txt`).
