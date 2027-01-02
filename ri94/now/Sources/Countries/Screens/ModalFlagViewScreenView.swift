import SwiftUI

struct ModalFlagViewScreenView: View {
    // ONENATIVE-REVIEW (confidence: low): Local value `val inspection = remember { Inspection<Unit>() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `inspection` are at least declared; replace its type and add the real logic manually.
    var inspection: Any?
    var country: DBModel_Country
    var isDisplayed: Bool
    var onIsDisplayedChange: (Bool) -> ()

    var body: some View {
        AttachEnvironmentOverrides {
            NavigationStack {
                Group {
                    if let flag = country.flag {
                        let url = flag
                        HStack(alignment: .center, spacing: 0) {
                            Spacer()
                                .frame(maxWidth: .infinity)
                            ZStack(alignment: .topLeading) {
                                ImageViewScreenView(imageURL: url)
                            }
                                .frame(width: (300), height: (200), alignment: .topLeading)
                            Spacer()
                                .frame(maxWidth: .infinity)
                        }
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                }
                    .navigationBarTitleDisplayMode(.large)
                    .navigationTitle(country.name)
                    .toolbar(content: { ToolbarItem(placement: .topBarTrailing) { Button(action: {
            onIsDisplayedChange(false)
        }) {
    Text(OneNativeStrings.string("close"))
}
 } })
            }
        }
            .onChange(of: inspection.notice) {
                inspection.notice.collect { inspection.visit((), $0) }
            }
    }
}
