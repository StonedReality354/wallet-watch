import java.util.Properties

plugins {
    id("com.android.application")
    id("dev.detekt")
}

// The version lives in ../version.properties, which the web build reads too, so the page and the APK agree.
val versionProps = Properties().apply {
    rootProject.file("../version.properties").reader(Charsets.UTF_8).use { load(it) }
}
val appVersionName: String = versionProps.getProperty("versionName")
    ?.takeIf { Regex("""\d+\.\d+\.\d+""").matches(it) }
    ?: error("version.properties needs versionName=X.Y.Z")
val appVersionCode: Int = versionProps.getProperty("versionCode")?.toIntOrNull()?.takeIf { it > 0 }
    ?: error("version.properties needs a positive versionCode")

android {
    namespace = "app.walletwatch"
    compileSdk = 37
    buildToolsVersion = "37.0.0"

    defaultConfig {
        applicationId = "app.walletwatch"
        // Android 11+ is needed for prompts that accept biometrics or the screen lock.
        minSdk = 30
        targetSdk = 37
        versionCode = appVersionCode
        versionName = appVersionName
    }

    // Release builds are signed with the key in ~/.wallet-watch-signing, kept outside the project so it is never
    // committed. Without it the release APK comes out unsigned. Every update must be signed with the same key.
    val signingDir = File(System.getProperty("user.home"), ".wallet-watch-signing")
    val signingFile = File(signingDir, "signing.properties")
    if (signingFile.isFile) {
        val sp = Properties().apply { signingFile.reader(Charsets.UTF_8).use { load(it) } }
        signingConfigs {
            create("release") {
                storeFile = File(signingDir, sp.getProperty("storeFile"))
                storePassword = sp.getProperty("storePassword")
                keyAlias = sp.getProperty("keyAlias")
                keyPassword = sp.getProperty("keyPassword")
                storeType = "PKCS12"
            }
        }
    }

    buildTypes {
        release {
            signingConfigs.findByName("release")?.let { signingConfig = it }
            isMinifyEnabled = true
            isShrinkResources = true
            proguardFiles(getDefaultProguardFile("proguard-android-optimize.txt"), "proguard-rules.pro")
        }
    }
    // Every language stays in app bundles: the language can be changed in Settings, not only on the phone.
    bundle { language { enableSplit = false } }
    buildFeatures { buildConfig = true }
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }
}

// APKs come out as Wallet-Watch-v<version>-<build type>.apk
base { archivesName.set("Wallet-Watch-v$appVersionName") }

dependencies {
    implementation("androidx.core:core-ktx:1.20.0")
    implementation("androidx.appcompat:appcompat:1.8.0")
    implementation("androidx.activity:activity-ktx:1.13.1")
    implementation("androidx.biometric:biometric:1.4.0")
    implementation("androidx.webkit:webkit:1.18.0")
}

// ./gradlew :app:detektRelease runs Kotlin static analysis with type resolution; findings already present are kept in detekt-baseline-release.xml.
detekt {
    buildUponDefaultConfig = true
    baseline = file("detekt-baseline.xml")
}
