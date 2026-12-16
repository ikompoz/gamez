import java.util.Properties

plugins {
    id("com.android.application")
    id("com.google.gms.google-services")
    id("com.google.firebase.crashlytics")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.ikompoz.gamez"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.ikompoz.gamez"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    // Release signing from android/key.properties (git-ignored), with
    // storeFile, storePassword, keyAlias and keyPassword. Without it, a
    // store bundle fails here rather than as an unsigned upload rejected by
    // Play; any other release build signs with the debug key, so
    // `flutter run --release` still works on a machine without the keystore.
    val keystorePropertiesFile = rootProject.file("key.properties")
    val hasReleaseKey = keystorePropertiesFile.exists()
    signingConfigs {
        if (hasReleaseKey) {
            create("release") {
                val keystoreProperties = Properties()
                keystorePropertiesFile.inputStream().use { keystoreProperties.load(it) }
                storeFile = file(keystoreProperties["storeFile"]!!)
                storePassword = keystoreProperties["storePassword"]!!.toString()
                keyAlias = keystoreProperties["keyAlias"]!!.toString()
                keyPassword = keystoreProperties["keyPassword"]!!.toString()
            }
        }
    }
    if (!hasReleaseKey) {
        val isStoreBuild = gradle.startParameter.taskNames.any {
            it.contains("bundle", ignoreCase = true) &&
                it.contains("release", ignoreCase = true)
        }
        if (isStoreBuild) {
            throw GradleException(
                "android/key.properties is missing: this release bundle would " +
                    "not be signed with the upload key, and Play would reject it."
            )
        }
    }

    buildTypes {
        release {
            signingConfig = if (hasReleaseKey) {
                signingConfigs.getByName("release")
            } else {
                signingConfigs.getByName("debug")
            }

            // The Flutter Gradle Plugin turns on R8 for release builds, so
            // the Java/Kotlin frames of a crash are obfuscated: upload the
            // mapping file so Crashlytics can read them.
            configure<com.google.firebase.crashlytics.buildtools.gradle.CrashlyticsExtension> {
                mappingFileUploadEnabled = true
            }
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
