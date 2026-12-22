# 05 · Google y Drive

El dueño entra con su cuenta de Google y la app guarda los respaldos en la **carpeta oculta de la app** dentro de su Google Drive (`appDataFolder`). La app no ve ni toca los demás archivos del Drive: el único permiso que pide es `drive.appdata`.

Para que eso funcione, Google tiene que conocer la app. Se configura **una sola vez** en Google Cloud, con la cuenta de quien desarrolla, y no cuesta nada.

> El ID de cliente no es secreto, pero se guarda en un archivo local que no se sube al repositorio (`config/google.json`) para no mezclar la configuración de cada instalación con el código.

## 1. Proyecto en Google Cloud

1. Entra a <https://console.cloud.google.com> y crea un proyecto, por ejemplo `al-barril-de-keimy`.
2. En **APIs y servicios → Biblioteca**, busca **Google Drive API** y actívala.

## 2. Pantalla de consentimiento

En **Google Auth Platform** (antes «Pantalla de consentimiento de OAuth»):

1. **Branding:** nombre «Al Barril de Keimy», correo de asistencia y correo de contacto del desarrollador.
2. **Público:** tipo **Externo**.
3. **Acceso a datos:** agrega el permiso `https://www.googleapis.com/auth/drive.appdata` («ver, crear y borrar sus propios datos de configuración en tu Google Drive»).
4. **Publicar.** En modo «Prueba» solo entran las cuentas que agregues como usuarios de prueba y Google vuelve a pedir el permiso de Drive cada 7 días. Para el negocio conviene pasarla a **En producción**. Google puede pedir una página principal y una política de privacidad públicas, como se hizo con FoodTrack.

## 3. Credenciales

En **Google Auth Platform → Clientes** crea **dos** clientes:

### Cliente Android (uno por cada llave de firma)

- Tipo: **Android**.
- Nombre del paquete: `com.albarrilkeimy.al_barril_keimy`.
- Huella **SHA-1** de la llave con que se firma la app:
  - Para pruebas desde este PC (llave de depuración):

    ```powershell
    keytool -list -v -keystore "$env:USERPROFILE\.android\debug.keystore" -alias androiddebugkey -storepass android -keypass android
    ```

  - Para el APK del negocio (llave propia, ver [03-guia-desarrollo.md](03-guia-desarrollo.md#firma-del-apk)):

    ```powershell
    keytool -list -v -keystore "$env:USERPROFILE\AlBarril-firma\al-barril.jks" -alias al-barril
    ```

  Si usas las dos llaves, crea un cliente Android por cada huella.

### Cliente web

- Tipo: **Aplicación web** (no hace falta URL de redirección).
- Copia su **ID de cliente** (termina en `.apps.googleusercontent.com`).

Android necesita el ID del cliente **web** (`serverClientId`) para el selector de cuentas; el cliente Android solo se reconoce por el paquete y la huella.

## 4. Configurar la app

1. Copia `config/google.ejemplo.json` a `config/google.json`.
2. Pega el ID del cliente web en `GOOGLE_SERVER_CLIENT_ID`.
3. Compila o corre siempre con ese archivo:

```bash
flutter run --dart-define-from-file=config/google.json
flutter build apk --release --dart-define-from-file=config/google.json
```

Sin ese archivo la app compila, pero «Continuar con Google» dice que falta configurar Google. Solo en las compilaciones de desarrollo (`flutter run` en modo debug) ese botón entra como un dueño de prueba, para poder revisar las pantallas sin Google.

## 5. Cómo entra el dueño

- **Primera vez en un celular nuevo:** la cuenta de Google con que se entra queda registrada como la del dueño. Si en Drive hay respaldos de esa cuenta, la app ofrece restaurar el más reciente.
- **Después:** solo esa cuenta entra como dueño. Otra cuenta ve el aviso «Esa cuenta no es la del dueño de este celular».
- **Sin internet:** Google no puede verificar a nadie sin conexión. Por eso el dueño puede ponerse un PIN en **Ajustes → Usuarios y PIN** y entrar con él desde «Entrar con PIN de mesero».
- **Cerrar sesión:** desde el avatar de Mesas o la cuenta en Ajustes. Los datos se quedan en el celular.

## 6. Respaldos en Drive

- Se sube una copia de la base local:
  - al cerrar caja (si el respaldo está activo en Ajustes);
  - con «Respaldar ahora».
- Se conservan los respaldos de los **últimos 30 días** y **uno por mes**; los demás se borran solos.
- **Restaurar** reemplaza la base del celular por el respaldo elegido. Antes de hacerlo, la app guarda una copia de la base actual en el mismo celular.
- Las fotos (comprobantes de pago y facturas de mercancía) se quedan en el celular: el respaldo lleva solo la base.

## Errores comunes

| Mensaje | Causa |
| --- | --- |
| «Google no reconoce esta app» | Falta el cliente Android con la huella SHA-1 de la llave con que se firmó el APK, o el paquete está mal escrito. |
| Se elige la cuenta y vuelve a Ingreso sin entrar | Lo mismo: Android a veces lo reporta como «cancelado» cuando la huella o el ID de cliente web no coinciden. |
| «Falta configurar Google en esta compilación» | Se compiló sin `--dart-define-from-file=config/google.json`. |
| «No se pudo entrar con Google. ¿Hay internet?» | Sin conexión. Entra con el PIN del dueño. |
