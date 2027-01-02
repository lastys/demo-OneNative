import SwiftUI

struct PushQRCodeViewControllerScreenView: View {
    @State private var qrImageViewImagePath: String? = nil
    @State private var qrImageViewPicture: UIImage? = nil
    @State private var segmentedControlSelectedIndex = 0
    @State private var textLabelText = ""
    @State private var content = PushQRCodeViewController.Content.url
    var onBack: () -> ()

    var body: some View {
        VStack {
            ZStack {
                AutoLayoutContainer(rules: [
                    LayoutRule("qrContainer", .width, .equal, 240),
                    LayoutRule("qrContainer", .height, .equal, 240),
                    LayoutRule("textLabel", .width, .lessThanOrEqual, 480),
                    LayoutRule("segmentedControl", .top, .equal, "parent", .top, constant: 24),
                    LayoutRule("segmentedControl", .centerX, .equal, "parent", .centerX),
                    LayoutRule("qrContainer", .top, .equal, "segmentedControl", .bottom, constant: 24),
                    LayoutRule("qrContainer", .centerX, .equal, "parent", .centerX),
                    LayoutRule("textLabel", .top, .equal, "qrContainer", .bottom, constant: 16),
                    LayoutRule("textLabel", .leading, .greaterThanOrEqual, "parent", .leading, constant: 24),
                    LayoutRule("textLabel", .trailing, .lessThanOrEqual, "parent", .trailing, constant: -24),
                    LayoutRule("textLabel", .centerX, .equal, "parent", .centerX),
                    LayoutRule("qrImageView", .top, .equal, "qrContainer", .top, constant: 12),
                    LayoutRule("qrImageView", .left, .equal, "qrContainer", .left, constant: 12),
                    LayoutRule("qrImageView", .bottom, .equal, "qrContainer", .bottom, constant: -12),
                    LayoutRule("qrImageView", .right, .equal, "qrContainer", .right, constant: -12),
                ], contentViews: ["segmentedControl", "qrImageView", "textLabel"]) {
                    Picker("", selection: Binding(get: { segmentedControlSelectedIndex }, set: { segmentedControlSelectedIndex = $0; segmentChanged() })) {
                        Text("URL").tag(0)
                        Text("Key").tag(1)
                    }
                    .pickerStyle(.segmented)
                        .layoutName("segmentedControl")
                    ZStack(alignment: .topLeading) {}
                        .layoutName("qrContainer")
                        .background(Color(red: 255.0 / 255, green: 255.0 / 255, blue: 255.0 / 255))
                        /* declined (no iOS form): .pointerInput(Unit, { }) */
                    let qrImageViewBitmap = UIImage(contentsOfFile: qrImageViewImagePath ?? "")
                    let qrImageViewPictureBitmap = qrImageViewPicture
                    if let qrImageViewBitmap = qrImageViewBitmap {
                        Image(uiImage: qrImageViewBitmap)
                            .resizable()
                            .scaledToFit()
                            .layoutName("qrImageView")
                    }
                    else {
                        if let qrImageViewPictureBitmap = qrImageViewPictureBitmap {
                            Image(uiImage: qrImageViewPictureBitmap)
                                .resizable()
                                .scaledToFit()
                                .layoutName("qrImageView")
                        }
                        else {
                            ZStack(alignment: .topLeading) {}
                                .layoutName("qrImageView")
                        }
                    }
                    Text(textLabelText)
                        .layoutName("textLabel")
                        .multilineTextAlignment(.center)
                }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .safeAreaInset(edge: .top, spacing: 0) {
                HStack(alignment: .center, spacing: 0) {
                    HStack(alignment: .top, spacing: 0) {
                        Text("showQRCode".localized)
                    }
                        .padding(.horizontal, 12)
                    Spacer()
                    Button(action: { onCloseButtonAction() }) {
                        Image("baseline_keyboard_arrow_down_black_24pt")
                            .renderingMode(.template)
                            .accessibilityLabel("close".localized)
                    }
                        .frame(width: 48, height: 48)
                        .contentShape(Rectangle())
                }
                    .frame(height: 64)
                    .padding(.horizontal, 4)
                    .background(Color(.systemBackground).ignoresSafeArea(edges: .top))
            }
        }
            .task {
                func viewDidLoad() {
            let text = content.text
            qrImageViewPicture = QRCodeGenerator.image(for: text, size: 512)
            qrImageViewImagePath = nil
            textLabelText = text
        }
        viewDidLoad()
            }
    }

    private func segmentChanged() {
        content = PushQRCodeViewController.Content(rawValue: segmentedControlSelectedIndex) ?? PushQRCodeViewController.Content.url
                let text = content.text
                qrImageViewPicture = QRCodeGenerator.image(for: text, size: 512)
                qrImageViewImagePath = nil
                textLabelText = text
    }

    private func onCloseButtonAction() {
        onBack()
    }
}
