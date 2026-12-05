import Foundation

protocol SoundFileStorageProtocol {
    func saveSound(_ url: URL)
    func deleteSound(_ name: String)
}

