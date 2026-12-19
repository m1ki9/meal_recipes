plugins {
    id("com.android.application")

    id("dev.flutter.flutter-gradle-plugin")
}

if (file("google-services.json").exists()) { apply(plugin = "com.google.gms.google-services") }
dependencies { coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.5") }

android {
    namespace = "com.example.meal_recipes"
    compileSdk = 37
    ndkVersion = flutter.ndkVersion

    compileOptions {
        isCoreLibraryDesugaringEnabled = true
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {

        applicationId = "com.example.meal_recipes"


        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion




        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {


            signingConfig = signingConfigs.getByName("debug")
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
