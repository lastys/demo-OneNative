import SwiftUI

struct ImageViewScreenView: View {
    @State private var image: Loadable<UIImage>
    // ONENATIVE-REVIEW (confidence: low): Local value `val inspection = remember { Inspection<Unit>() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `inspection` are at least declared; replace its type and add the real logic manually.
    var inspection: Any?
    // declined (no iOS form): `android.n`
    // @Binding var imageURL: android.net.URL

    init(image: Loadable<UIImage> = Loadable.notRequested) {
        _image = State(initialValue: image)
    }

    var body: some View {
        VStack {
            ZStack(alignment: .center) {
                Group {
                    let switched = image
                    if switched == Loadable.notRequested {
                        Text(OneNativeStrings.string("str"))
                        Color.clear.frame(width: 0, height: 0)
                            .task {
                                loadImage()
                            }
                    }
                    else {
                        if switched is Loadable.isLoading {
                            ProgressView()
                        }
                        else {
                            if let switched = switched as? Loadable.loaded {
                                let image = switched.loadedValue
                                Image(uiImage: image)
                                    .resizable()
                                    .scaledToFit()
                            }
                            else {
                                if let switched = switched as? Loadable.failed {
                                    let error = switched.failedValue
                                    Text(OneNativeStrings.string("unable_to_load_image"))
                                        .font(.footnote)
                                        .padding(16)
                                        .multilineTextAlignment(.center)
                                }
                            }
                        }
                    }
                }
            }
        }
            .onChange(of: inspection.notice) {
                inspection.notice.collect { inspection.visit((), $0) }
            }
    }

    private func loadImage() {
        // declined (no iOS form): `imageURL` has no iOS counterpart. The Swift that was here:
        // injected.interactors.images
        // .load(image: Binding(get: { image }, set: { image = $0 }), url: imageURL)
        // 
        fatalError("declined (no iOS form): imageURL")
    }
}
