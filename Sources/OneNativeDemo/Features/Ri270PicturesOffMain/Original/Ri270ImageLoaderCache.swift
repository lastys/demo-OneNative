import Foundation

/// ri-270: MovieSwiftUI's `ImageLoaderCache`, cut down: it makes the loader of each picture and keeps it.
class Ri270ImageLoaderCache {
    static let shared = Ri270ImageLoaderCache()

    private var loaders: [String: Ri270ImageLoader] = [:]

    func loaderFor(url: URL) -> Ri270ImageLoader {
        if let loader = loaders[url.absoluteString] {
            return loader
        }
        let loader = Ri270ImageLoader(url: url)
        loaders[url.absoluteString] = loader
        return loader
    }
}
