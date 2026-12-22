import java.io.FileInputStream
import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// Llave de firma del APK del negocio: vive fuera del repositorio
// (%USERPROFILE%\AlBarril-firma\key.properties o la ruta de AL_BARRIL_FIRMA).
// Ver docs/03-guia-desarrollo.md, «Firma del APK».
val archivoFirma = file(
    System.getenv("AL_BARRIL_FIRMA")
        ?: "${System.getProperty("user.home")}/AlBarril-firma/key.properties"
)
val firma = Properties().apply {
    if (archivoFirma.exists()) load(FileInputStream(archivoFirma))
}

android {
    namespace = "com.albarrilkeimy.al_barril_keimy"
    // permission_handler (permiso de Bluetooth) exige compilar contra la 37.
    compileSdk = 37
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.albarrilkeimy.al_barril_keimy"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        // Uses the version code from pubspec.yaml. When using split APKs, 1000 * ABI_VERSION
        // is added automatically by Flutter. (https://developer.android.com/studio/build/configure-apk-splits#configure-APK-versions)
        // You can force using the value of versionCode by specifying the `-P force-version-code-ignoring-abi=true`
        // flag during build.
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        create("release") {
            if (archivoFirma.exists()) {
                keyAlias = firma["keyAlias"] as String
                keyPassword = firma["keyPassword"] as String
                storeFile = file(firma["storeFile"] as String)
                storePassword = firma["storePassword"] as String
            }
        }
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("release")
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}

// Un APK de release firmado con otra llave no se puede instalar encima del
// que ya está en el celular: sin la llave propia, el release no se arma.
gradle.taskGraph.whenReady {
    val pideRelease = allTasks.any { it.name.contains("Release") }
    if (pideRelease && !archivoFirma.exists()) {
        throw GradleException(
            "Falta la llave de firma (${archivoFirma.path}). " +
                "Ver docs/03-guia-desarrollo.md, «Firma del APK»."
        )
    }
}
