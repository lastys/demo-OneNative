import SwiftUI

/// ri-32: the table `OneNative convert Ri32Recipes --verify` printed (OneNative 7f1b078, 2026-12-19, on a Linux PC with no Android SDK and no
/// Swift toolchain), copied from its VERIFY.md and CHECKLIST.md. Written for the run.
struct Ri32VerifyTableView: View {
    private let columns: [(String, String)] = [
        ("Direction", "iOS to Android"),
        ("Compile errors", "not measured (Android SDK not found)"),
        ("Stubs", "0"),
        ("Overrides", "0"),
        ("Declined items", "0"),
        ("Round-trip errors", "not measured (A' not compiled: no Swift toolchain); 7 differences, all ticket 66 (the start screen written twice on the way back)"),
        ("Checklist differences", "0"),
        ("Logic differences", "not measured (the model is declared in the screen's file, which needs Compose to run)"),
        ("Exit code", "2: compile errors were not measured"),
    ]
    private let notProven = [
        "Checklist differences: each screen's behaviour checklist is read statically from both projects; the checklist was not run on a device.",
        "Declined items are not translated: each one is listed with its place in your project, and porting it is left to you.",
        "Compile errors: not measured, so it proves nothing (Android SDK not found).",
        "Round-trip errors: not measured, so it proves nothing (A' not compiled; 7 differences).",
        "Logic differences: not measured, so it proves nothing (the model needs Compose to run).",
    ]
    private let checks: [(String, String)] = [
        ("Recipes", "a list"), ("Recipes", "a button <value> (the link rows)"), ("Recipes", "a switch \"Vegetarian only\""),
        ("Recipes", "shows \"Recipes\""), ("Recipes", "shows \"Vegetarian only\""), ("Recipes", "shows a value"),
        ("Recipes", "\"Vegetarian only\" changes vegetarianOnly"),
        ("Recipe detail", "shows \"{} minutes\""), ("Recipe detail", "shows a value"),
    ]

    var body: some View {
        NavigationStack {
            List {
                Section("The table (one row: Ri32Recipes)") {
                    ForEach(Array(columns.enumerated()), id: \.offset) { item in
                        VStack(alignment: .leading, spacing: 2) {
                            Text(item.element.0).font(.caption).foregroundStyle(.secondary)
                            Text(item.element.1)
                        }
                    }
                }
                Section("What this does not prove") {
                    ForEach(notProven, id: \.self) { Text($0).font(.callout) }
                }
                Section("The checklist's 9 checks (iOS yes, Android yes)") {
                    ForEach(Array(checks.enumerated()), id: \.offset) { item in
                        Text("\(item.element.0): \(item.element.1)").font(.callout)
                    }
                }
            }
            .navigationTitle("Verify table")
        }
    }
}
