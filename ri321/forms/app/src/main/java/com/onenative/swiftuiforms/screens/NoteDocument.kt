package com.onenative.swiftuiforms.screens

data class NoteDocument(val text: String) : FileDocument {
    constructor(configuration: FileDocumentReadConfiguration) : this(text = (configuration.file.regularFileContents ?: ByteArray(0)).decodeToString())
    override fun fileWrapper(configuration: FileDocumentWriteConfiguration): FileWrapper {
        return FileWrapper(regularFileWithContents = text.encodeToByteArray())
    }
}

