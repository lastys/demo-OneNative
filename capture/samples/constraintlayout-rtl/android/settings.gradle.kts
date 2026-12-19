// ri-47 (OneNative remaining-issues 47): the Android side of the right-to-left capture. Two ConstraintLayout screens: Google's ConstraintLayoutExamples
// constraint_example_3 (guidelines, Left/Right with marginStart/End; buttons given fixed sizes and their own labels so frames compare exactly) and a screen
// of one case per row (rtl_margins). The app supports right to left (android:supportsRtl="true").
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
rootProject.name = "RtlMargins"
include(":app")
