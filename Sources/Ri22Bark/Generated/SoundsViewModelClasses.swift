import Foundation

final class SoundFileStorage: Hashable, SoundFileStorageProtocol {
    static func == (lhs: SoundFileStorage, rhs: SoundFileStorage) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    var fileManager: FileManager = FileManager()

    init() {
    }

    // from SoundFileStorage.saveSound
    func saveSound(_ url: URL) {
        let soundsDirectoryUrl = getSoundsDirectory()
        guard let soundsDirectoryUrl else {
            return
        }
        let soundUrl = soundsDirectoryUrl.appendingPathComponent(url.lastPathComponent)
        (try? fileManager.removeItem(at: soundUrl))
        (try? fileManager.copyItem(at: url, to: soundUrl))
    }

    // from SoundFileStorage.deleteSound
    func deleteSound(_ name: String) {
        let soundsDirectoryUrl = getSoundsDirectory()
        guard let soundsDirectoryUrl else {
            return
        }
        let soundUrl = soundsDirectoryUrl.appendingPathComponent(name)
        let callSoundUrl = soundsDirectoryUrl.appendingPathComponent("\(kBarkSoundPrefix).\(name)")
        (try? fileManager.removeItem(at: soundUrl))
        (try? fileManager.removeItem(at: callSoundUrl))
    }

    // from SoundFileStorage.getSoundsDirectory
    func getSoundsDirectory() -> URL? {
        let soundsDirectoryUrl = FileManager.default.containerURL(forSecurityApplicationGroupIdentifier: "group.bark")?.appendingPathComponent("Library/Sounds")
        guard let soundsDirectoryUrl else {
            return nil
        }
        if (!fileManager.fileExists(atPath: soundsDirectoryUrl.path)) {
            (try? fileManager.createDirectory(atPath: soundsDirectoryUrl.path, withIntermediateDirectories: true, attributes: nil))
        }
        return URL(fileURLWithPath: soundsDirectoryUrl.path)
    }
}

protocol SoundFileStorageProtocol {
    func saveSound(_ url: URL)
    func deleteSound(_ name: String)
}

