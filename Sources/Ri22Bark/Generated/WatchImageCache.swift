import Foundation

enum WatchImageCache {
    static let maxFileSize = 5 * 1024 * 1024
    static let downloadTimeout: TimeInterval = 5
    static let maxCacheAge: TimeInterval = 30 * 24 * 60 * 60
    static let maxCacheSize = 20 * 1024 * 1024
    static let fileNamePrefix = "bark.image."
    static let attachmentsDirectoryName = "BarkWatchAttachments"
}

