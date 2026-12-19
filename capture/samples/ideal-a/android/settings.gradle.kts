// ri-41: Google's RecyclerViewSimple (android/views-widgets-samples), the Android side of the parity capture.
// The app's sources are the sample's, unchanged except the manifest's package attribute (now `namespace` below, as Android Gradle plugin 8 requires).
// Only the build files are new: the sample's own (Android Gradle plugin 4.0, jcenter) no longer build.
pluginManagement {
    repositories {
        google()
        mavenCentral()
        gradlePluginPortal()
    }
}
dependencyResolutionManagement {
    repositories {
        google()
        mavenCentral()
    }
}
rootProject.name = "RecyclerViewSimple"
include(":app")
