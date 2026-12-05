import Foundation

// from global.randomIv
// ONENATIVE-REVIEW (confidence: low): not translated — a Kotlin collection-builder call (e.g. `listOf(...)`, `mapOf(...)`) with no Swift equivalent this pass translates. Original Kotlin:
// val length = mapOf("CBC" to 16, "GCM" to 12)[mode] ?: 0
//     if (!(length > 0)) {
//         return ""
//     }
//     val chars = "0123456789abcdef".toList()
//     return swiftString((0 until length).map { _ in chars.randomOrNull()!! })
func randomIv(_ mode: String) -> String {
    fatalError("TODO: port from Kotlin")
}

