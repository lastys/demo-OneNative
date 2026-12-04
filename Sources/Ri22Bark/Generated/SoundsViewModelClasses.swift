import Foundation

protocol SoundFileStorageProtocol {
    func saveSound(_ url: URL)
    func deleteSound(_ name: String)
}

indirect enum SoundItem {
    case sound(SoundCellViewModel)
    case addSound
}

