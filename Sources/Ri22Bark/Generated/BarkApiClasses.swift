import Foundation

indirect enum BarkApi: Hashable {
    case ping(String?)
    case register(String, String?, String)
}

