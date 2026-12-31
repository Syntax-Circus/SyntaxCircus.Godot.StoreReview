plugins {
    id("com.android.library")
    id("org.jetbrains.kotlin.android")
}

// The Godot library and the Play review library are compileOnly: the game's Godot build supplies the engine, and the export
// plugin adds the review dependency to the game's Gradle build (so versions are not baked into the AAR).
android {
    namespace = "com.syntaxcircus.godot.storereview"
    compileSdk = 36

    defaultConfig {
        minSdk = 24
        consumerProguardFiles("consumer-rules.pro")
    }

    buildTypes {
        release {
            isMinifyEnabled = false
        }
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
    compileOnly("org.godotengine:godot:4.8.0.stable")
    compileOnly("com.google.android.play:review:2.0.2")
}
