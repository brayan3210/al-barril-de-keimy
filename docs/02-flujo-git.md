# Flujo de git

## Ramas

- `main` siempre compila y pasa `flutter analyze` y `flutter test`. Nunca se trabaja directo en `main`, salvo arreglos pequeños de algo ya entregado.
- Una rama por sección o fase: `seccion-N/nombre` o `fase-N/nombre` (ver [01-plan-por-secciones.md](01-plan-por-secciones.md)).
- Arreglos de algo ya unido a `main`: rama `fix/descripcion-corta`.
- Documentación suelta: rama `docs/descripcion-corta`.

## Commits

En español, con prefijo y en presente:

| Prefijo | Para qué |
| --- | --- |
| `feat(area):` | Pantalla o función nueva |
| `fix(area):` | Corrección |
| `docs:` | Documentación |
| `chore:` | Configuración, dependencias, archivos del proyecto |
| `test:` | Pruebas |
| `refactor(area):` | Reordenar código sin cambiar lo que hace |

Ejemplo: `feat(mesas): grilla de mesas con estado libre, ocupada y por cobrar`.

Commits pequeños (una pantalla o un grupo de componentes) y que cada uno compile por sí solo.

## Cerrar una sección o fase

```bash
flutter analyze
flutter test
git checkout main
git merge --no-ff seccion-1/acceso-y-mesas -m "Merge seccion-1/acceso-y-mesas"
git tag -a v0.2.0 -m "Sección 1 · Acceso y mesas"
git push origin main --tags
```

La versión de `pubspec.yaml` (`version: X.Y.Z+N`) se sube en el mismo merge: `X.Y.Z` igual a la etiqueta y `N` (código de versión de Android) siempre creciente.

## Publicar un APK

Desde v1.0.0, cada etiqueta lleva su APK adjunto en *Releases* de GitHub:

```bash
flutter build apk --release
```

El archivo de firma (`*.jks`) y `android/key.properties` **nunca** se suben: ya están en `.gitignore`. Guárdalos aparte; sin ellos no se puede actualizar la app instalada.

## Qué no va al repositorio

El repositorio es público. No se suben: llaves de firma, números Nequi reales, códigos QR del negocio, contraseñas ni respaldos de la base. Los datos de muestra son los de ejemplo del prototipo de Figma.
