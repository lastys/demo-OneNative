import SwiftUI

struct PinchView: View {
    @State private var scale: CGFloat = 1
    @State private var angle: Angle = .zero
    @State private var anchor: UnitPoint = .center
    @State private var speed: CGFloat = 0

    var body: some View {
        VStack {
            Text("\(Int(speed))")
                .scaleEffect(scale, anchor: anchor)
                .gesture(
                    MagnifyGesture().onChanged { value in
                        scale = value.magnification
                        anchor = value.startAnchor
                        speed = value.velocity
                    }
                )
            photo
        }
    }

    private var photo: some View {
        Image(systemName: "photo")
            .scaleEffect(scale)
            .rotationEffect(angle)
            .gesture(
                MagnificationGesture()
                    .onChanged { scale = $0 }
                    .simultaneously(with: RotationGesture().onChanged { angle = $0 })
            )
    }
}
