import SwiftUI

struct RedController: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> UIViewController {
        let controller = UIViewController()
        controller.view.backgroundColor = .red
        return controller
    }

    func updateUIViewController(_ controller: UIViewController, context: Context) {}
}

struct RedView: View {
    var body: some View {
        RedController()
    }
}
