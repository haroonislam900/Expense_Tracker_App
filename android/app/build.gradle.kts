plugins {
    id("com.android.application")
    id("kotlin-android")

    // ✅ Add Google Services plugin for Firebase
    id("com.google.gms.google-services")

    // ✅ Flutter plugin (should always be last)
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.expense_tracker_fullyfunctional_app"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        applicationId = "com.example.expense_tracker_fullyfunctional_app"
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

flutter {
    source = "../.."
}

dependencies {
    // ✅ Firebase BoM: Handles all Firebase library versions
    implementation(platform("com.google.firebase:firebase-bom:34.0.0"))

    // ✅ Add Firebase libraries (you can add more here)
    implementation("com.google.firebase:firebase-analytics")
    implementation("com.google.firebase:firebase-auth")
    implementation("com.google.firebase:firebase-database")

    // Other dependencies can go here (if needed)
}
