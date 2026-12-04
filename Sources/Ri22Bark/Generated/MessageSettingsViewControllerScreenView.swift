import SwiftUI
import RxDataSources
import RxRelay

struct MessageSettingsViewControllerScreenView: View {
    @StateObject private var viewModel = MessageSettingsViewModel.make()
    @State private var snackbar = SnackbarHostState()
    // ONENATIVE-REVIEW (confidence: low): Local value `val scope = rememberCoroutineScope()` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `scope` are at least declared; replace its type and add the real logic manually.
    var scope: Any?
    // ONENATIVE-REVIEW (confidence: low): Local value `val uriHandler = LocalUriHandler.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `uriHandler` are at least declared; replace its type and add the real logic manually.
    var uriHandler: Any?
    // ONENATIVE-REVIEW (confidence: low): Local value `val focusManager = LocalFocusManager.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `focusManager` are at least declared; replace its type and add the real logic manually.
    var focusManager: Any?
    @State private var tableViewSelected = PublishRelay<Any?>()
    @State private var backupOrRestoreActionRelay = PublishRelay<BackupOrRestoreActionEnum>()
    @State private var headers: [String?] = []
    @State private var footers: [String?] = []
    @State private var tableViewSections: [SectionModel<Any?, Any?>] = []
    @State private var viewDidAppearEvent = PublishRelay<Void>()
    var onBack: () -> ()
    var navigate: (String) -> ()

    var body: some View {
        VStack {
            ZStack(alignment: .bottom) {
                ZStack {
                    VStack(alignment: .leading, spacing: 0) {
                        List {
                            Group {
                                ForEach(Array(tableViewSections.enumerated()), id: \.offset) { (_, section) in
                                    let sectionInfo = section.model as? MessageSettingSection
                                    let header = sectionInfo?.header
                                    if let header, !header.isEmpty {
                                        tableViewSectionHeader(text: header)
                                    }
                                    ForEach(Array(section.items.enumerated()), id: \.offset) { (_, item) in
                                        tableViewRow_MessageSettingsViewControllerScreen(item: item, onSelect: { tableViewSelected.accept($0) })
                                    }
                                    let footer = sectionInfo?.footer
                                    if let footer, !footer.isEmpty {
                                        tableViewSectionFooter_MessageSettingsViewControllerScreen(text: footer)
                                    }
                                }
                                tableViewFooter()
                            }
                            .listRowInsets(EdgeInsets())
                            .listRowSeparator(.hidden)
                            .listRowBackground(Color.clear)
                        }
                        .listStyle(.plain)
                            .frame(maxHeight: .infinity)
                            .frame(maxWidth: .infinity)
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .safeAreaInset(edge: .top, spacing: 0) {
                    HStack(alignment: .center, spacing: 0) {
                        HStack(alignment: .top, spacing: 0) {
                            Text("settings".localized)
                        }
                            .padding(.horizontal, 12)
                        Spacer()
                    }
                        .frame(height: 64)
                        .padding(.horizontal, 4)
                        .background(Color(.systemBackground).ignoresSafeArea(edges: .top))
                }
                SnackbarHost(hostState: snackbar)
            }
        }
            .task {
                // ContentResolver.openInputStream not translated, see the report
            }
    }
}
