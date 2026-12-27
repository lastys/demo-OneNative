// onenative:generated-runtime
package com.onenative.swiftuiforms.screens

import java.io.IOException
import kotlinx.coroutines.CancellationException

/** Foundation's `CocoaError` of a document that cannot be read or written; [message] is its code. */
class FileDocumentException(message: String) : IOException(message)

/** The contents of one file, Swift's `FileWrapper(regularFileWithContents:)`. */
class FileWrapper(regularFileWithContents: ByteArray) {
    val regularFileContents: ByteArray? = regularFileWithContents
}

class FileDocumentReadConfiguration(val file: FileWrapper)

class FileDocumentWriteConfiguration(val existingFile: FileWrapper? = null)

/** SwiftUI's `FileDocument`: a value that can be written to a file. */
interface FileDocument {
    fun fileWrapper(configuration: FileDocumentWriteConfiguration): FileWrapper
}

/** Swift's `String(data:encoding: .utf8)`: null for bytes that are no UTF-8 text. */
fun utf8TextOf(data: ByteArray): String? = try {
    data.decodeToString(throwOnInvalidSequence = true)
} catch (e: CharacterCodingException) {
    null
}

/**
 * SwiftUI's `.fileExporter`: the user picks the place, and [document] is written to it. The result is the file or the error that kept it from being written;
 * null when the user leaves the picker without a place, or there is no document.
 */
suspend fun exportDocument(document: FileDocument?, mimeType: String, filename: String?): Result<PickedDocument>? {
    if (document == null) return null
    return try {
        val contents = document.fileWrapper(FileDocumentWriteConfiguration()).regularFileContents ?: throw IOException("The document has no contents")
        DocumentPicker.save(filename, mimeType, contents)?.let { Result.success(it) }
    } catch (e: CancellationException) {
        throw e
    } catch (e: Exception) {
        Result.failure(e)
    }
}
