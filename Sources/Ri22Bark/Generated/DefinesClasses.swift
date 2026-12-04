import Foundation

// from global.dispatch_sync_safely_main_queue
func dispatch_sync_safely_main_queue(_ block: () -> Void) {
    if (Thread.isMainThread) {
        block()
    } else {
        DispatchQueue.main.sync() { block() }
    }
}

