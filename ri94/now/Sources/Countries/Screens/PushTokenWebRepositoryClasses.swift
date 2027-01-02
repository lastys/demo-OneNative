import Foundation

protocol PushTokenWebRepository {
    func register(_ devicePushToken: Data)
}

