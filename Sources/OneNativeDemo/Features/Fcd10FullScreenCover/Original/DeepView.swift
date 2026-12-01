import SwiftUI

enum DeepBackRoute: Hashable {
    case step1
    case step2
    case deep
}

struct DeepBackHomeView: View {
    @State private var path = NavigationPath()

    var body: some View {
        NavigationStack(path: $path) {
            VStack(spacing: 20) {
                HStack(alignment: .top) {
                    VStack(alignment: .leading, spacing: 4) {
                        HStack {
                            Text("Order #A-1042")
                                .font(.display(22, weight: .bold))
                            Spacer()
                        }
                        HStack {
                            Text("Placed on May 3 · 2 items")
                                .font(.subheadline)
                                .foregroundStyle(Color.inkSoft)
                            Spacer()
                        }
                    }
                    Spacer()
                }

                HStack(spacing: 10) {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundStyle(Color.successGreen)
                    Text("Order confirmed")
                    Spacer()
                }
                .font(.callout)
                .padding()

                Button("Track shipment") {
                    path.append(DeepBackRoute.step1)
                }
                .buttonStyle(FilledButtonStyle())

                Spacer()
            }
            .padding()
            .background(Color.paper)
            .navigationTitle("Order Summary")
            .navigationBarTitleDisplayMode(.inline)
            .withCloseButton()
        }
        .navigationDestination(for: DeepBackRoute.self) { route in
            switch route {
            case .step1:
                DeepStep1View(path: $path)
            case .step2:
                DeepStep2View(path: $path)
            case .deep:
                DeepView(path: $path)
            }
        }
    }
}

struct DeepStep1View: View {
    @Binding var path: NavigationPath

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            HStack {
                Text("Step 1 of 2")
                    .font(.caption)
                    .foregroundStyle(Color.inkSoft)
                Spacer()
            }

            HStack(spacing: 8) {
                Image(systemName: "shippingbox")
                Text("Preparing your order")
                    .font(.display(19))
                Spacer()
            }

            HStack {
                Text("We're packing your items carefully and will let you know the moment it's on its way.")
                    .font(.subheadline)
                    .foregroundStyle(Color.inkSoft)
                Spacer()
            }

            Button("Mark as shipped") {
                path.append(DeepBackRoute.step2)
            }
            .buttonStyle(FilledButtonStyle())

            Spacer()
        }
        .padding()
        .background(Color.paper)
        .navigationTitle("Preparing")
        .navigationBarTitleDisplayMode(.inline)
        .withStepBackButton { path.removeLast() }
    }
}

struct DeepStep2View: View {
    @Binding var path: NavigationPath

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            HStack {
                Text("Step 2 of 2")
                    .font(.caption)
                    .foregroundStyle(Color.inkSoft)
                Spacer()
            }

            HStack(spacing: 8) {
                Image(systemName: "location.fill")
                Text("Out for delivery")
                    .font(.display(19))
                Spacer()
            }

            HStack {
                Text("Your order left our warehouse and is on its way to you now.")
                    .font(.subheadline)
                    .foregroundStyle(Color.inkSoft)
                Spacer()
            }

            Button("Mark as delivered") {
                path.append(DeepBackRoute.deep)
            }
            .buttonStyle(FilledButtonStyle())

            Spacer()
        }
        .padding()
        .background(Color.paper)
        .navigationTitle("Out for Delivery")
        .navigationBarTitleDisplayMode(.inline)
        .withStepBackButton { path.removeLast() }
    }
}

struct DeepView: View {
    @Binding var path: NavigationPath

    var body: some View {
        VStack(spacing: 24) {
            Spacer()

            Image(systemName: "checkmark.seal.fill")
                .font(.system(size: 56))
                .foregroundStyle(Color.successGreen)

            VStack(spacing: 4) {
                Text("Delivered!")
                    .font(.display(25, weight: .bold))
                Text("Your order arrived. Enjoy your books.")
                    .font(.subheadline)
                    .foregroundStyle(Color.inkSoft)
            }

            Spacer()

            VStack(spacing: 12) {
                Button("Done") {
                    path.removeLast(path.count)
                }
                .buttonStyle(FilledButtonStyle())
                .frame(maxWidth: 260)

                HStack(spacing: 12) {
                    Button("Revisit \"Out for delivery\"") {
                        path.removeLast()
                    }
                    .font(.footnote)

                    Button("Revisit \"Preparing\"") {
                        path.removeLast(2)
                    }
                    .font(.footnote)
                }
            }
        }
        .padding()
        .background(Color.paper)
        .navigationTitle("Delivered")
        .navigationBarTitleDisplayMode(.inline)
        .withStepBackButton { path.removeLast() }
    }
}
