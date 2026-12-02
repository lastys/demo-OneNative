import Foundation

enum DocumentPicker {
    static var activity: WeakReference<ComponentActivity>? = nil
    static var requests: Int = 0
    static var busy: Bool = false
    static var mimeType: String!

    // from DocumentPicker.attach
    static func attach(_ activity: ComponentActivity) {
        self.activity = WeakReference(activity)
    }

    // from DocumentPicker.displayName
    // ONENATIVE-REVIEW (confidence: low): not translated — the expression uses an `if` expression. Original Kotlin:
    // host.contentResolver.query(uri, [OpenableColumns.DISPLAY_NAME], null, null, null)?.use { cursor ->
    //             if (cursor.moveToFirst()) cursor.getString(0) else null
    //         } ?: (uri.lastPathSegment ?: "")
    static func displayName(_ host: ComponentActivity, _ uri: Uri) -> String {
        fatalError("TODO: port from Kotlin")
    }

    // from DocumentPicker.open
    // ONENATIVE-REVIEW (confidence: low): not translated — the body uses `try`/`catch`. Original Kotlin:
    // withContext(Dispatchers.Main) {
    //         val host = activity?.get() ?: throw IllegalStateException("DocumentPicker has no Activity: call DocumentPicker.attach(this) from MainActivity.onCreate")
    //         if (busy) return@withContext null   // a second tap while the picker is open is ignored, as iOS ignores a second present
    //         busy = true
    //         try {
    //             val uri = suspendCancellableCoroutine<Uri?> { continuation ->
    //                 var launcher: ActivityResultLauncher<Array<String>>? = null
    //                 val registered = host.activityResultRegistry.register("onenative.document.open.${requests++}", ActivityResultContracts.OpenDocument()) { picked ->
    //                     launcher?.unregister()
    //                     continuation.resume(picked)
    //                 }
    //                 launcher = registered
    //                 continuation.invokeOnCancellation { registered.unregister() }
    //                 try {
    //                     registered.launch(mimeTypes)
    //                 } catch (e: ActivityNotFoundException) {
    //                     registered.unregister()
    //                     continuation.resume(null)
    //                 }
    //             } ?: return@withContext null
    //             PickedDocument(uri.toString(), displayName(host, uri), host.contentResolver.getType(uri))
    //         } finally {
    //             busy = false
    //         }
    //     }
    static func open(_ mimeTypes: Array<String>) -> PickedDocument? {
        fatalError("TODO: port from Kotlin")
    }

    // from DocumentPicker.create
    // ONENATIVE-REVIEW (confidence: low): not translated — the body uses `try`/`catch`. Original Kotlin:
    // withContext(Dispatchers.Main) {
    //         val host = activity?.get() ?: throw IllegalStateException("DocumentPicker has no Activity: call DocumentPicker.attach(this) from MainActivity.onCreate")
    //         if (busy) return@withContext false
    //         busy = true
    //         try {
    //             val uri = suspendCancellableCoroutine<Uri?> { continuation ->
    //                 var launcher: ActivityResultLauncher<String>? = null
    //                 val registered = host.activityResultRegistry.register("onenative.document.create.${requests++}", CreateTextDocument(mimeType)) { created ->
    //                     launcher?.unregister()
    //                     continuation.resume(created)
    //                 }
    //                 launcher = registered
    //                 continuation.invokeOnCancellation { registered.unregister() }
    //                 try {
    //                     registered.launch(name)
    //                 } catch (e: ActivityNotFoundException) {
    //                     registered.unregister()
    //                     continuation.resume(null)
    //                 }
    //             } ?: return@withContext false
    //             withContext(Dispatchers.IO) {
    //                 host.contentResolver.openOutputStream(uri)?.use { it.write(text.toByteArray(Charsets.UTF_8)) } != null
    //             }
    //         } finally {
    //             busy = false
    //         }
    //     }
    static func create(_ name: String, _ mimeType: String, _ text: String) -> Bool {
        fatalError("TODO: port from Kotlin")
    }

    // from DocumentPicker.share
    static func share(_ items: [String]) {
        guard let host = activity?.get() else { throw IllegalStateException("DocumentPicker has no Activity: call DocumentPicker.attach(this) from MainActivity.onCreate") }
        ShareSheet.present([items.joined(separator: "\n")])
    }
}

