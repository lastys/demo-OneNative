import SwiftUI
import RxDataSources
import RxRelay
import RxSwift

struct SectionViewControlleriPadScreenView: View {
    @State private var disposeBag = DisposeBag()
    @StateObject private var viewModel = SectionViewModel.make()
    @State private var snackbar = SnackbarHostState()
    // ONENATIVE-REVIEW (confidence: low): Local value `val scope = rememberCoroutineScope()` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `scope` are at least declared; replace its type and add the real logic manually.
    var scope: Any?
    // ONENATIVE-REVIEW (confidence: low): Local value `val uriHandler = LocalUriHandler.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `uriHandler` are at least declared; replace its type and add the real logic manually.
    var uriHandler: Any?
    // ONENATIVE-REVIEW (confidence: low): Local value `val focusManager = LocalFocusManager.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `focusManager` are at least declared; replace its type and add the real logic manually.
    var focusManager: Any?
    @State private var tableViewSelected = PublishRelay<Any?>()
    @State private var tableViewSections: [SectionModel<Any?, Any?>] = []
    @Binding var onBack: () -> ()
    @Binding var navigate: (String) -> ()

    var body: some View {
        VStack {
            ZStack(alignment: .bottom) {
                ZStack {
                    VStack(alignment: .leading, spacing: 0) {
                        List {
                            Group {
                                ForEach(Array(tableViewSections.enumerated()), id: \.offset) { (_, section) in
                                    let header = section.model as? String
                                    if let header, !header.isEmpty {
                                        Text(header)
                                            .padding(16)
                                            .font(.subheadline)
                                    }
                                    ForEach(Array(section.items.enumerated()), id: \.offset) { (_, item) in
                                        ZStack(alignment: .topLeading) {
                                            tableViewRow_SectionViewControlleriPadScreen(item: item)
                                        }
                                            .onTapGesture { tableViewSelected.accept(item)  }
                                    }
                                }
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
                            Text("")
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
                let output = viewModel.transform(input: SectionViewModel.Input())
        output.items.asObservable().subscribe(onNext: { tableViewSections = $0.map { section in SectionModel<Any?, Any?>(model: section.model, items: section.items.map { $0 as Any? }) } }).disposed(by: disposeBag)
            }
    }
}
