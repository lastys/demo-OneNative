plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
}

android {
    namespace = "com.example.recyclersample"
    compileSdk = 34

    defaultConfig {
        applicationId = "com.example.recyclersample"
        minSdk = 21
        targetSdk = 30   // the sample's own target: 31 and up need android:exported on the launcher activity
        versionCode = 1
        versionName = "1.0"
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = "17"
    }
}

dependencies {
    // The sample's own dependencies, at versions that build with Android Gradle plugin 8.
    implementation("androidx.appcompat:appcompat:1.6.1")
    implementation("androidx.core:core-ktx:1.12.0")
    implementation("androidx.recyclerview:recyclerview:1.3.2")
}
