import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

val signingPropertiesFile = rootProject.file("key.properties")
val signingProperties = Properties().apply {
    if (signingPropertiesFile.isFile) {
        signingPropertiesFile.inputStream().use { load(it) }
    }
}

val validateReleaseSigningCredentials = tasks.register("validateReleaseSigningCredentials") {
    doLast {
        listOf("storeFile", "storePassword", "keyAlias", "keyPassword").forEach { name ->
            require(!signingProperties.getProperty(name).isNullOrBlank()) {
                "Missing $name in android/key.properties"
            }
        }
    }
}

tasks.configureEach {
    if (name in setOf(
            "assembleRelease", "bundleRelease", "packageRelease", "packageReleaseBundle",
            "signReleaseBundle", "validateSigningRelease",
        )
    ) {
        dependsOn(validateReleaseSigningCredentials)
    }
}

android {
    namespace = "com.inskycore.stork"
    compileSdk = 37
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    androidResources {
        // Flutter explicitly bundles .env, but AAPT's default ".*" filter
        // removes it from the APK. Keep the other default asset exclusions.
        ignoreAssetsPattern = "!.svn:!.git:!.ds_store:!*.scc:<dir>_*:!CVS:!thumbs.db:!picasa.ini:!*~"
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.inskycore.stork"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        // Sentry 10 requires API 26 or higher.
        minSdk = 26
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        create("release") {
            // Keep configuration and debug builds usable with incomplete credentials.
            // Release packaging and signing tasks validate all required values.
            storeFile = signingProperties.getProperty("storeFile")?.takeIf { it.isNotBlank() }
                ?.let { rootProject.file(it) }
            storePassword = signingProperties.getProperty("storePassword")?.takeIf { it.isNotBlank() }
            keyAlias = signingProperties.getProperty("keyAlias")?.takeIf { it.isNotBlank() }
            keyPassword = signingProperties.getProperty("keyPassword")?.takeIf { it.isNotBlank() }
        }
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("release")
            isMinifyEnabled = true
            proguardFiles(getDefaultProguardFile("proguard-android-optimize.txt"), "proguard-rules.pro")
        }
    }

    externalNativeBuild {
        cmake {
            path = file("../../src/native/CMakeLists.txt")
        }
    }
}

flutter {
    source = "../.."
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}
