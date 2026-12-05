import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "app.escalada.escalada"
    // O cliente do Health Connect usado pelo plugin health 14 pede API 37.
    compileSdk = 37
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // Tem de bater com pacoteDoApp em lib/saude/health_connect.dart.
        applicationId = "app.escalada.escalada"
        // Health Connect exige Android 9 (API 28) ou superior (doc 02).
        minSdk = 28
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    // Chave de assinatura: android/key.properties (fora do git). Sem ela, o
    // release sai assinado com a chave de debug, que não serve para atualizar
    // o app instalado. Ver docs/15-build-e-assinatura.md.
    val chave = rootProject.file("key.properties")
    val temChave = chave.exists()
    signingConfigs {
        if (temChave) {
            val p = Properties().apply { chave.inputStream().use { load(it) } }
            create("release") {
                storeFile = rootProject.file(p.getProperty("storeFile"))
                storePassword = p.getProperty("storePassword")
                keyAlias = p.getProperty("keyAlias")
                keyPassword = p.getProperty("keyPassword")
            }
        }
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName(if (temChave) "release" else "debug")
            proguardFiles("proguard-rules.pro")
        }
    }

    // Bibliotecas nativas comprimidas dentro do APK: o download da atualização cai
    // de ~46 MB para ~25 MB (só arm64). Custo: o Android extrai as .so na
    // instalação e elas ocupam espaço fora do APK (docs/15).
    packaging {
        jniLibs {
            useLegacyPackaging = true
        }
    }

    // O lint de release trava dentro do image_picker_android (NoSuchMethodError
    // do próprio lint) e derruba o build. O código Dart passa pelo flutter analyze.
    // shortcut: lint Android desligado no release; religar quando o image_picker
    // ou o AGP corrigirem o travamento.
    lint {
        checkReleaseBuilds = false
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

dependencies {
    // FileProvider, para entregar o APK da atualização ao instalador do Android.
    implementation("androidx.core:core:1.13.1")
}
