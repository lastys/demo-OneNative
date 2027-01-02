package com.onenative.recyclerviewkotlin.screens

enum class WindowLauncher {
    ;

    companion object {
        val scenes: Map<String, () -> AnyView> = emptyMap()
        // ONENATIVE-REVIEW (confidence: low): not translated — the body uses an Apple framework type (UIKit / Foundation `UI…` / `NS…`). Original Swift:
        // func launch(_ id: String, openWindow: OpenWindowAction) {
        //     if UIDevice.current.userInterfaceIdiom != .phone, UIApplication.shared.supportsMultipleScenes {
        //         openWindow(id: id)
        //     } else if let make = scenes[id] {
        //         presentFullScreen(make())
        //     }
        // }
        fun launch(id: String, openWindow: OpenWindowAction) {
            TODO("Port from Swift: launch")
        }
        // ONENATIVE-REVIEW (confidence: low): not translated — the body uses an Apple framework type (UIKit / Foundation `UI…` / `NS…`). Original Swift:
        // func presentFullScreen(_ view: AnyView) {
        //     guard let scene = UIApplication.shared.connectedScenes.compactMap({ $0 as? UIWindowScene }).first(where: { $0.activationState == .foregroundActive }),
        //           var top = scene.windows.first(where: { $0.isKeyWindow })?.rootViewController else { return }
        //     while let presented = top.presentedViewController { top = presented }
        //     let controller = UIHostingController(rootView: AnyView(EmptyView()))
        //     controller.rootView = AnyView(NavigationStack {
        //         view.toolbar {
        //             ToolbarItem(placement: .cancellationAction) {
        //                 Button("Close") { [weak controller] in controller?.dismiss(animated: true) }
        //             }
        //         }
        //     })
        //     controller.modalPresentationStyle = .fullScreen
        //     top.present(controller, animated: true)
        // }
        fun presentFullScreen(view: AnyView) {
            TODO("Port from Swift: presentFullScreen")
        }
    }
}

