// ✅ Top-level build.gradle.kts (Project-level)

plugins {
    // Firebase Google Services plugin — add it but don't apply yet
    id("com.google.gms.google-services") version "4.4.3" apply false
}

dependencyResolutionManagement {
    repositories {
        google()
        mavenCentral()
    }
}

// ✅ Custom build directory config
val newBuildDir = rootProject.layout.buildDirectory.dir("../../build").get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
    evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
