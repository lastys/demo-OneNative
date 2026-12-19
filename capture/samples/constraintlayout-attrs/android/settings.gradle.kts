// ri-48 (OneNative remaining-issues 48): the Android side of the view-attribute capture. Google's ConstraintLayoutExamples constraint_example_1 and _6 (Apache-2.0;
// buttons and texts given fixed sizes and their own labels so frames compare exactly), which convert once textColor is translated, and view_attributes
// (one view per translated attribute). Theme.AppCompat.Light, as Google's sample, so the TextViews carry the theme's default text colour.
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
rootProject.name = "ViewAttributes"
include(":app")
