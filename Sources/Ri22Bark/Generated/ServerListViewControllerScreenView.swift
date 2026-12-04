import SwiftUI
import RxDataSources
import RxRelay
import RxSwift

struct ServerListViewControllerScreenView: View {
    @State private var disposeBag = DisposeBag()
    @StateObject private var viewModel = ServerListViewModel.make()
    // ONENATIVE-REVIEW (confidence: low): Local value `val snackbar = remember { SnackbarHostState() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `snackbar` are at least declared; replace its type and add the real logic manually.
    var snackbar: Any?
    // ONENATIVE-REVIEW (confidence: low): Local value `val scope = rememberCoroutineScope()` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `scope` are at least declared; replace its type and add the real logic manually.
    var scope: Any?
    // ONENATIVE-REVIEW (confidence: low): Local value `val uriHandler = LocalUriHandler.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `uriHandler` are at least declared; replace its type and add the real logic manually.
    var uriHandler: Any?
    // ONENATIVE-REVIEW (confidence: low): Local value `val focusManager = LocalFocusManager.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `focusManager` are at least declared; replace its type and add the real logic manually.
    var focusManager: Any?
    @State private var closeButtonTap = PublishRelay<Void>()
    // ONENATIVE-REVIEW (confidence: low): Local value `val tableViewSelected = remember { PublishRelay<Any?>() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `tableViewSelected` are at least declared; replace its type and add the real logic manually.
    var tableViewSelected: Any?
    @State private var tableViewSections: [SectionModel<Any?, Any?>] = []
    var onBack: () -> ()
    var navigate: (String) -> ()

    var body: some View {
        VStack {
            ZStack(alignment: .bottom) {
                ZStack {
                    VStack(alignment: .leading, spacing: 0) {
                        List {
                            Group {
                                ForEach(tableViewSections, id: \.self) { section in
                                    let header = section.model as? String
                                    if let header, !header.isEmpty {
                                        Text(header)
                                            .padding(16)
                                            .font(.subheadline)
                                    }
                                    ForEach(section.items, id: \.self) { item in
                                        ZStack(alignment: .topLeading) {
                                            tableViewRow_ServerListViewControllerScreen(item: item)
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
                            Text("serverList".localized)
                        }
                            .padding(.horizontal, 12)
                        Spacer()
                        Button(action: { closeButtonTap.accept(()) }) {
                            Image(systemName: "checkmark")
                        }
                            .frame(width: 48, height: 48)
                            .contentShape(Rectangle())
                    }
                        .frame(height: 64)
                        .padding(.horizontal, 4)
                        .background(Color(.systemBackground).ignoresSafeArea(edges: .top))
                }
                SnackbarHost(hostState: snackbar)
            }
        }
            .task {
                closeButtonTap.asObservable().subscribe(onNext: { _ in onBack() }).disposed(by: disposeBag)
        let action = tableViewSelected.asObservable().flatMapLatest { indexPath in
            let relay = PublishRelay<Pair<Server, ServerActionType>>()
            let viewModel = (indexPath as? ServerListTableViewCellViewModel)
            if (viewModel == nil) {
                return relay.asObservable()
            }
            let alertController = UIAlertController(title: nil, message: viewModel.server.host, preferredStyle: .actionSheet)
            alertController.addAction(UIAlertAction(title: "copyAddressAndKey".localized, style: .default, handler: { relay.accept(Pair(viewModel.server, ServerActionType.copy)) }))
            alertController.addAction(UIAlertAction(title: "resetKey".localized, style: .default, handler: {
                let alertController = UIAlertController(title: "resetKey".localized, message: "resetKeyDesc".localized, preferredStyle: .alert)
                alertController.addTextField() { textField in textField.placeholder = "resetKeyPlaceholder".localized }
                alertController.addAction(UIAlertAction(title: "confirm".localized, style: .default, handler: { relay.accept(Pair(viewModel.server, ServerActionType.reset(alertController.textFields?.first?.text))) }))
                alertController.addAction(UIAlertAction(title: "Cancel".localized, style: .cancel))
                OneNativeAlerts.present(alertController)
            }))
            alertController.addAction(UIAlertAction(title: "setAsDefaultServer".localized, style: .default, handler: { relay.accept(Pair(viewModel.server, ServerActionType.select)) }))
            alertController.addAction(UIAlertAction(title: "setServerName".localized, style: .default, handler: {
                let alertController = UIAlertController(title: "setServerName".localized, message: nil, preferredStyle: .alert)
                alertController.addTextField() { textField in textField.text = viewModel.server.name }
                alertController.addAction(UIAlertAction(title: "confirm".localized, style: .default, handler: { relay.accept(Pair(viewModel.server, ServerActionType.setName(alertController.textFields?.first?.text))) }))
                alertController.addAction(UIAlertAction(title: "Cancel".localized, style: .cancel))
                OneNativeAlerts.present(alertController)
            }))
            alertController.addAction(UIAlertAction(title: "deleteServer".localized, style: .destructive, handler: {
                let alertController = UIAlertController(title: nil, message: "confirmDeleteServer".localized, preferredStyle: .alert)
                alertController.addAction(UIAlertAction(title: "confirm".localized, style: .destructive, handler: { relay.accept(Pair(viewModel.server, ServerActionType.delete)) }))
                alertController.addAction(UIAlertAction(title: "Cancel".localized, style: .cancel))
                OneNativeAlerts.present(alertController)
            }))
            alertController.addAction(UIAlertAction(title: "Cancel".localized, style: .cancel))
            // left out: the iPad idiom block (an Android build has the phone idiom only)
            OneNativeAlerts.present(alertController)
            relay.asObservable()
        }.asDriver()
        let selectServer = action.filter { $0.second == ServerActionType.select }.map { $0.first }.asDriver()
        let copyServer = action.filter { $0.second == ServerActionType.copy }.map { $0.first }.asDriver()
        let deleteServer = action.filter { $0.second == ServerActionType.delete }.map { $0.first }.asDriver()
        let resetServer = action.compactMap { r in
            run {
                let subject0 = r.second
                if case let .reset(subject0_key)? = (subject0 as? ServerActionType) {
                    let key = subject0_key
                    return Pair(r.first, key)
                }
            }
            nil
        }.asDriver()
        let setServerName = action.compactMap { r in
            run {
                let subject1 = r.second
                if case let .setName(subject1_name)? = (subject1 as? ServerActionType) {
                    let name = subject1_name
                    return Pair(r.first, name)
                }
            }
            nil
        }.asDriver()
        let output = viewModel.transform(input: ServerListViewModel.Input(selectServer: selectServer, copyServer: copyServer, deleteServer: deleteServer, resetServer: resetServer, setServerName: setServerName))
        output.servers.drive(onNext: { tableViewSections.accept($0) }).disposed(by: disposeBag)
        output.copy.drive(onNext: { text in
            Clipboard.text = text
            // declined: snackbar.showSnackbar("Copy".localized) has no SwiftUI counterpart (a view has no snackbar host)
        }).disposed(by: disposeBag)
        output.showSnackbar.drive(onNext: { text in Task { snackbar.showSnackbar(text) } }).disposed(by: disposeBag)
            }
    }
}
