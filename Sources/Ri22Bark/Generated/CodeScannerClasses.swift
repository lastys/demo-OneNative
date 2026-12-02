import Foundation

enum CodeScanner {
    static var activity: WeakReference<ComponentActivity>? = nil

    // from CodeScanner.attach
    static func attach(_ activity: ComponentActivity) {
        self.activity = WeakReference(activity)
    }

    // from CodeScanner.constantOf
    // ONENATIVE-REVIEW (confidence: low): not translated — the expression uses a `when` expression. Original Kotlin:
    // when (format) {
    //         CodeFormat.Qr -> Barcode.FORMAT_QR_CODE
    //         CodeFormat.Aztec -> Barcode.FORMAT_AZTEC
    //         CodeFormat.Code128 -> Barcode.FORMAT_CODE_128
    //         CodeFormat.Code39 -> Barcode.FORMAT_CODE_39
    //         CodeFormat.Code93 -> Barcode.FORMAT_CODE_93
    //         CodeFormat.Codabar -> Barcode.FORMAT_CODABAR
    //         CodeFormat.DataMatrix -> Barcode.FORMAT_DATA_MATRIX
    //         CodeFormat.Ean13 -> Barcode.FORMAT_EAN_13
    //         CodeFormat.Ean8 -> Barcode.FORMAT_EAN_8
    //         CodeFormat.UpcE -> Barcode.FORMAT_UPC_E
    //         CodeFormat.Pdf417 -> Barcode.FORMAT_PDF417
    //     }
    static func constantOf(_ format: CodeFormat) -> Int {
        fatalError("TODO: port from Kotlin")
    }

    // from CodeScanner.scan
    // ONENATIVE-REVIEW (confidence: low): not translated — the expression uses an `if` expression. Original Kotlin:
    // withContext(Dispatchers.Main) {
    //         val host = activity?.get() ?: throw IllegalStateException("CodeScanner has no Activity: call CodeScanner.attach(this) from MainActivity.onCreate")
    //         val constants = formats.map { constantOf(it) }
    //         val options = GmsBarcodeScannerOptions.Builder().setBarcodeFormats(constants.first(), *constants.drop(1).toIntArray()).build()
    //         suspendCancellableCoroutine<ScanResult> { continuation ->
    //             GmsBarcodeScanning.getClient(host, options).startScan()
    //                 .addOnSuccessListener { barcode ->
    //                     val text = barcode.rawValue
    //                     if (continuation.isActive) continuation.resume(if (text != null) ScanResult(code = text) else ScanResult(isCancelled = true))
    //                 }
    //                 .addOnCanceledListener { if (continuation.isActive) continuation.resume(ScanResult(isCancelled = true)) }
    //                 .addOnFailureListener { if (continuation.isActive) continuation.resume(ScanResult(isUnavailable = true)) }
    //         }
    //     }
    static func scan(_ formats: [CodeFormat] = [CodeFormat.qr]) -> ScanResult {
        fatalError("TODO: port from Kotlin")
    }
}

