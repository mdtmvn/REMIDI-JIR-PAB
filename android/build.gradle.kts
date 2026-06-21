buildscript {
    repositories {
        google()
        mavenCentral()
    }
    dependencies {
        // Ini kuncinya! Tambahin baris ini di dalem dependencies
        classpath("com.google.gms:google-services:4.4.2")
    }
}

// Sisanya biarin kayak yang ada di foto Abang (allprojects { ... })
allprojects {
    repositories {
        google()
        mavenCentral()
    }
}