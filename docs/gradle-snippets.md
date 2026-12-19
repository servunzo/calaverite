# Potongan Gradle (Kotlin DSL)

## settings.gradle.kts — link vault privat kalau ada
```kotlin
val props = java.util.Properties().apply {
    val f = file("local.properties"); if (f.exists()) f.inputStream().use { load(it) }
}
props.getProperty("vault.dir")?.let { dir ->
    if (file(dir).exists()) includeBuild(dir) // repo privat berisi modul tambahan
}
```

## app/build.gradle.kts — flavor + signing dari env (tanpa rahasia di repo)
```kotlin
val hasVault = gradle.includedBuilds.isNotEmpty()
android {
    namespace = "id.calaverite"
    flavorDimensions += "dist"
    productFlavors {
        create("oss") {
            dimension = "dist"
            applicationId = "io.github.<github-user>.calaverite"
            resValue("string", "app_name", "Calaverite")
            buildConfigField("boolean", "EXTRAS_ENABLED", "false")
        }
        if (hasVault) create("play") {
            dimension = "dist"
            // applicationId & app_name diisi plugin/vault, bukan di repo publik
            buildConfigField("boolean", "EXTRAS_ENABLED", "true")
        }
    }
    signingConfigs {
        create("release") {
            System.getenv("SIGNING_STORE_FILE")?.let { storeFile = file(it) }
            storePassword = System.getenv("SIGNING_STORE_PASSWORD")
            keyAlias = System.getenv("SIGNING_KEY_ALIAS")
            keyPassword = System.getenv("SIGNING_KEY_PASSWORD")
        }
    }
    buildTypes { release { isMinifyEnabled = true; isShrinkResources = true
        signingConfig = signingConfigs.getByName("release") } }
}
dependencies { if (hasVault) "playImplementation"("vault:extras") }
```

