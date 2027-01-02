import Foundation

protocol UserPermissionsInteractor {
    func resolveStatus(_ permission: Permission)
    func request(_ permission: Permission)
}

