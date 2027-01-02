package com.onenative.jetnews.screens

enum class ShareSheet {
    ;

    companion object {
        // ONENATIVE-REVIEW (confidence: low): not translated — the body uses an Apple framework type (UIKit / Foundation `UI…` / `NS…`). Original Swift:
        // func present(_ items: [Any], subject: String? = nil) {
        //     guard let scene = UIApplication.shared.connectedScenes.compactMap({ $0 as? UIWindowScene }).first(where: { $0.activationState == .foregroundActive }),
        //           var top = scene.windows.first(where: { $0.isKeyWindow })?.rootViewController else { return }
        //     while let presented = top.presentedViewController { top = presented }
        //     let controller = UIActivityViewController(activityItems: items, applicationActivities: nil)
        //     if let subject { controller.setValue(subject, forKey: "subject") }
        //     // iPad presents the sheet as a popover, which needs an anchor.
        //     controller.popoverPresentationController?.sourceView = top.view
        //     controller.popoverPresentationController?.sourceRect = CGRect(x: top.view.bounds.midX, y: top.view.bounds.midY, width: 0, height: 0)
        //     top.present(controller, animated: true)
        // }
        fun present(items: List<Any>, subject: String? = null) {
            TODO("Port from Swift: present")
        }
    }
}

