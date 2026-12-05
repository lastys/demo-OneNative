import Foundation

enum WatchImageCache {
    static let maxFileSize = 5 * 1024 * 1024
    static let downloadTimeout: TimeInterval = 5
    static let maxCacheAge: TimeInterval = 30 * 24 * 60 * 60
    static let maxCacheSize = 20 * 1024 * 1024
    static let fileNamePrefix = "bark.image."
    static let attachmentsDirectoryName = "BarkWatchAttachments"

    // from WatchImageCache.cachedFile
    static func cachedFile(`for`: URL) -> URL? {
        fatalError("Port from Swift: cachedFile")
    }

    // from WatchImageCache.data
    static func data(`for`: URL) -> Data? {
        let url = `for`
        if let cached = cachedFile(`for`: `for` = url) {
            return runCatching { Data(contentsOf: cached) }.getOrNull()
        }
        let file = downloadIfNeeded(url: url)
        guard let file else {
            return nil
        }
        return runCatching { Data(contentsOf: file) }.getOrNull()
    }

    // from WatchImageCache.downloadIfNeeded
    static func downloadIfNeeded(url: URL) -> URL? {
        fatalError("Port from Swift: downloadIfNeeded")
    }

    // from WatchImageCache.cleanupCache
    static func cleanupCache(keeping: URL? = nil) {
        fatalError("Port from Swift: cleanupCache")
    }

    // from WatchImageCache.copyForAttachment
    static func copyForAttachment(cached: URL) -> URL? {
        fatalError("Port from Swift: copyForAttachment")
    }
}

