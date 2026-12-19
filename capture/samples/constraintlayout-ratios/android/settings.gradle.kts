// ri-49 (OneNative remaining-issues 49): the Android side of the dimension-ratio and 0dp capture. Google's ConstraintLayoutExamples constraint_example_2, _3, _5, _x1
// and constraintset_example_main (Apache-2.0; buttons and texts given fixed sizes and their own labels so frames compare exactly; the last without its Java onClick),
// and ratio_cases (one view per W,/H, prefix case, 0dp with one side or a baseline, and a chain of 0dp views without weights).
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
rootProject.name = "Ratios"
include(":app")
