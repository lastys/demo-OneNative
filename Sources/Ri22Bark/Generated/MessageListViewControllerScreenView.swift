import SwiftUI
import RxRelay
import RxSwift

struct MessageListViewControllerScreenView: View {
    @State var disposeBag = DisposeBag()
    // declined (no iOS form): `String`
    // @State private var viewAll: String? = nil
    @State var viewAllOpen = false
    @State var snackbar = SnackbarHostState()
    @State var tableViewDeleted = PublishRelay<Any?>()
    @State var tableViewLoadMore = PublishRelay<Void>()
    @State var searchBarText = ""
    @State var screenTitle = ""
    @State var itemDeleteInGroupRelay = PublishRelay<MessageItemModel>()
    @State var refreshRelay = PublishRelay<Void>()
    @State var initialLoadRelay = PublishRelay<Void>()
    @State var reloadRelay = PublishRelay<Void>()
    @State var clearRelay = PublishRelay<MessageDeleteTimeRange>()
    // ONENATIVE-REVIEW (confidence: low): Local value `val screenScrollToTop: () -> Unit = { scope.launch { listState.animateScrollToItem(0) } }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `screenScrollToTop` are at least declared; replace its type and add the real logic manually.
    func screenScrollToTop() {
        // not translated (it launches a coroutine, labels a return or calls a Compose state): the Kotlin is in the comment above
    }
    @State var hasFinishedInitialLoadingTransition = false
    // ONENATIVE-REVIEW (confidence: low): Local value `val finishInitialLoadingTransition: () -> Unit = { if (!hasFinishedInitialLoadingTransition) hasFinishedInitialLoadingTransition = true }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `finishInitialLoadingTransition` are at least declared; replace its type and add the real logic manually.
    func finishInitialLoadingTransition() {
        if !hasFinishedInitialLoadingTransition { hasFinishedInitialLoadingTransition = true }
    }
    @State var groupButtonTap = PublishRelay<Void>()
    @State var groupButtonSelected = false
    @State var groupButtonHidden = true
    @State var tableViewSections: [Any?] = []
    @State var tableViewRefreshing = false
    var onBack: () -> ()
    // declined (no iOS form): `String`
    // @Binding var navigate: (String) -> ()
    // declined (no iOS form): `String`
    // @Binding var group: String?
    var filtered: Bool = false

    @State var deleteButtonMenuOpen = false

    var body: some View {
        VStack {
            // ONENATIVE-REVIEW (confidence: low): unparsed source, copy/fix manually:
            // DisposableEffect(foregroundOwner) {
            //         val observer = androidx.lifecycle.LifecycleEventObserver { _, event ->
            //             if (event == androidx.lifecycle.Lifecycle.Event.ON_RESUME) scope.launch { kotlinx.coroutines.delay(500); if (hasFinishedInitialLoadingTransition) reloadRelay.accept(Unit) }
            //         }
            //         foregroundOwner.lifecycle.addObserver(observer)
            //         onDispose { foregroundOwner.lifecycle.removeObserver(observer) }
            //     }
            EmptyView()
            ZStack(alignment: .bottom) {
                ZStack {
                    VStack(alignment: .leading, spacing: 0) {
                        TextField("", text: $searchBarText)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .frame(maxWidth: .infinity)
                        VStack(alignment: .leading, spacing: 0) {
                            List {
                                Group {
                                    // ONENATIVE-REVIEW (confidence: low): unparsed source, copy/fix manually:
                                    // .value.forEach { section ->
                                    //                     items((section as MessageSection).messages) { item -> tableViewRow(item, onDelete = { tableViewDeleted.accept(it) }, onSelect = {  }, onMessageTap = { cellItem, message, inGroup -> messageActions(message) { if (inGroup) itemDeleteInGroupRelay.accept(message) else tableViewDeleted.accept(cellItem) } }, onViewAll = { g -> viewAll = g; viewAllOpen = true }) }
                                    //                 }
                                    EmptyView()
                                }
                                .listRowInsets(EdgeInsets())
                                .listRowSeparator(.hidden)
                                .listRowBackground(Color.clear)
                            }
                            .listStyle(.plain)
                                .frame(maxWidth: .infinity, maxHeight: .infinity)
                        }
                            .frame(maxHeight: .infinity, alignment: .top)
                            .refreshable(action: { tableViewRefreshing = true; refreshRelay.accept(()) })
                    }
                        // declined: `snapshotFlow` has no SwiftUI counterpart yet (`LaunchedEffect` was not converted)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .safeAreaInset(edge: .top, spacing: 0) {
                    HStack(alignment: .center, spacing: 0) {
                        if filtered {
                            Button(action: onBack) {
                                Image(systemName: "chevron.left")
                            }
                                .frame(width: 48, height: 48)
                                .contentShape(Rectangle())
                        }
                        HStack(alignment: .top, spacing: 0) {
                            Text(screenTitle)
                        }
                            .padding(.horizontal, 12)
                        Spacer()
                        ZStack(alignment: .topLeading) {
                            Button(action: { deleteButtonMenuOpen = true }) {
                                // declined (no iOS form): `androidx.c`
                                // Image(androidx.compose.ui.res."baseline_delete_outline_black_24pt")
                                // .renderingMode(.template)
                                // .accessibilityLabel("clear".localized)
                            }
                                .frame(width: 48, height: 48)
                                .contentShape(Rectangle())
                            EmptyView()
                        }
                        if !groupButtonHidden {
                            Button(action: { groupButtonTap.accept(()) }) {
                                Image(systemName: "questionmark.circle")
                                    .accessibilityLabel("toggle".localized)
                            }
                                .frame(width: 48, height: 48)
                                .contentShape(Rectangle())
                        }
                    }
                        .frame(height: 64)
                        .padding(.horizontal, 4)
                        .background(Color(.systemBackground).ignoresSafeArea(edges: .top))
                }
                SnackbarHost(hostState: snackbar)
            }
            if viewAllOpen {
                ZStack(alignment: .topLeading) {
                    // declined (no iOS form): `navigate`
                    // MessageListViewControllerScreenView(onBack: { viewAllOpen = false }, navigate: navigate, group: viewAll, filtered: true)
                }
                    .background(Color(.systemBackground))
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            }
        }
            .task {
                // declined (no iOS form): `group`
                // if filtered { viewModel.sourceType = MessageSourceType.group(value: group) }
        (Client.shared.currentTabBarController?.tabBarItemDidClick.asObservable() ?? Observable.empty()).filter { $0 == TabPage.messageHistory }.asObservable().subscribe(onNext: { _ in screenScrollToTop() }).disposed(by: disposeBag)
        // declined (no iOS form): `String`
        // let output = viewModel.transform(input: MessageListViewModel.Input(initialLoad: initialLoadRelay.asDriver(onErrorDriveWith: .empty()), refresh: refreshRelay.asDriver(onErrorDriveWith: .empty()), loadMore: tableViewLoadMore.asDriver(onErrorDriveWith: .empty()), itemDelete: tableViewDeleted.asObservable().compactMap { $0 as? MessageListCellItem }.asDriver(onErrorDriveWith: .empty()), itemDeleteInGroup: itemDeleteInGroupRelay.asDriver(onErrorDriveWith: .empty()), delete: clearRelay.asDriver(onErrorDriveWith: .empty()), groupToggleTap: groupButtonTap.asDriver(onErrorDriveWith: .empty()).asDriver(onErrorDriveWith: .empty()), searchText: Observable.just(searchBarText as! String?), reload: reloadRelay.asDriver(onErrorDriveWith: .empty())))
        // declined (no iOS form): `output`
        // output.refreshAction.drive(onNext: { action in if action == MJRefreshAction.endRefresh { tableViewRefreshing = false } else if action == MJRefreshAction.begainRefresh { tableViewRefreshing = true } }).disposed(by: disposeBag)
        // declined (no iOS form): `output`
        // output.messages.drive(onNext: { tableViewSections = $0 }).disposed(by: disposeBag)
        // declined (no iOS form): `output`
        // output.messages.asObservable().skip(1).take(1).asObservable().subscribe(onNext: { finishInitialLoadingTransition() }).disposed(by: disposeBag)
        // declined (no iOS form): `output`
        // output.type.drive(onNext: { type in groupButtonSelected = type == MessageListType.group }).disposed(by: disposeBag)
        // declined (no iOS form): `output`
        // output.title.drive(onNext: { screenTitle = $0 }).disposed(by: disposeBag)
        // declined (no iOS form): `output`
        // output.errorAlert.drive(onNext: { error in
        // finishInitialLoadingTransition()
        // let alertController = UIAlertController(title: "Error", message: error, preferredStyle: .alert)
        // alertController.addAction(UIAlertAction(title: "Copy2".localized, style: .default, handler: { _ in Clipboard.text = error }))
        // alertController.addAction(UIAlertAction(title: "Cancel".localized, style: .cancel))
        // OneNativeAlerts.present(alertController)
        // }).disposed(by: disposeBag)
        // declined (no iOS form): `output`
        // output.groupToggleButtonHidden.drive(onNext: { isHidden in groupButtonHidden = isHidden }).disposed(by: disposeBag)
        DispatchQueue.main.async { initialLoadRelay.accept(()) }
            }
    }
}
