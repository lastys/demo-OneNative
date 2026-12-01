import SwiftUI

/// Added for the iPhone run, not part of the original Navigation demo: the cover cases the demo does not exercise
/// (scenario sheet rows P5, P6 and P8), so their iOS behaviour is observed instead of taken from the documentation.
struct Fcd10CoverLab: View {
    @State private var isCoverPresented = false
    @State private var onDismissCount = 0

    var body: some View {
        NavigationStack {
            List {
                Section {
                    Button("Open a cover") { isCoverPresented = true }
                    LabeledContent("onDismiss has run", value: "\(onDismissCount) times")
                } footer: {
                    Text("The cover is presented with `fullScreenCover(isPresented:onDismiss:)`; onDismiss adds 1.")
                }
            }
            .navigationTitle("Cover lab")
        }
        .fullScreenCover(isPresented: $isCoverPresented, onDismiss: { onDismissCount += 1 }) {
            Fcd10LabCover(depth: 1)
        }
    }
}

/// A cover that can present a sheet and a second cover from inside itself.
private struct Fcd10LabCover: View {
    let depth: Int
    @Environment(\.dismiss) private var dismiss
    @State private var isSheetPresented = false
    @State private var isInnerCoverPresented = false

    var body: some View {
        NavigationStack {
            List {
                Section {
                    Text("Cover \(depth)")
                        .font(.title2.weight(.semibold))
                    Button("Open a sheet") { isSheetPresented = true }
                    if depth == 1 {
                        Button("Open a second cover") { isInnerCoverPresented = true }
                    }
                    Button("Close this cover") { dismiss() }
                }
            }
            .navigationTitle("Cover \(depth)")
        }
        .sheet(isPresented: $isSheetPresented) {
            NavigationStack {
                Text("A sheet inside cover \(depth)")
                    .navigationTitle("Sheet")
                    .toolbar {
                        ToolbarItem(placement: .topBarTrailing) {
                            Button("Close sheet") { isSheetPresented = false }
                        }
                    }
            }
        }
        .fullScreenCover(isPresented: $isInnerCoverPresented) {
            Fcd10LabCover(depth: depth + 1)
        }
    }
}
