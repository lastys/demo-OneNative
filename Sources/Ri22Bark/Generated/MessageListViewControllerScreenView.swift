import SwiftUI
import RxRelay
import RxSwift

struct MessageListViewControllerScreenView: View {
    @State var disposeBag = DisposeBag()
    // ONENATIVE-REVIEW (confidence: low): Local value `val viewModel: MessageListViewModel = viewModel(key = if (filtered) "group:${group.orEmpty()}" else null)` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `viewModel` are at least declared; replace its type and add the real logic manually.
    var viewModel: MessageListViewModel!
    @State var viewAll: String? = nil
    @State var viewAllOpen = false
    @State var snackbar = SnackbarHostState()
    // ONENATIVE-REVIEW (confidence: low): Local value `val scope = rememberCoroutineScope()` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `scope` are at least declared; replace its type and add the real logic manually.
    var scope: Any?
    // ONENATIVE-REVIEW (confidence: low): Local value `val uriHandler = LocalUriHandler.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `uriHandler` are at least declared; replace its type and add the real logic manually.
    var uriHandler: Any?
    // ONENATIVE-REVIEW (confidence: low): Local value `val focusManager = LocalFocusManager.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `focusManager` are at least declared; replace its type and add the real logic manually.
    var focusManager: Any?
    @State var tableViewDeleted = PublishRelay<Any?>()
    @State var tableViewLoadMore = PublishRelay<Void>()
    @State var searchBarText = ""
    @State var screenTitle = ""
    @State var itemDeleteInGroupRelay = PublishRelay<MessageItemModel>()
    @State var refreshRelay = PublishRelay<Void>()
    @State var initialLoadRelay = PublishRelay<Void>()
    @State var reloadRelay = PublishRelay<Void>()
    @State var clearRelay = PublishRelay<MessageDeleteTimeRange>()
    // ONENATIVE-REVIEW (confidence: low): Local value `val listState = androidx.compose.foundation.lazy.rememberLazyListState()` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `listState` are at least declared; replace its type and add the real logic manually.
    var listState: Any?
    // ONENATIVE-REVIEW (confidence: low): Local value `val screenScrollToTop: () -> Unit = { scope.launch { listState.animateScrollToItem(0) } }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `screenScrollToTop` are at least declared; replace its type and add the real logic manually.
    func screenScrollToTop() {
        // not translated (it launches a coroutine, labels a return or calls a Compose state): the Kotlin is in the comment above
    }
    @State var hasFinishedInitialLoadingTransition = false
    // ONENATIVE-REVIEW (confidence: low): Local value `val finishInitialLoadingTransition: () -> Unit = { if (!hasFinishedInitialLoadingTransition) hasFinishedInitialLoadingTransition = true }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `finishInitialLoadingTransition` are at least declared; replace its type and add the real logic manually.
    func finishInitialLoadingTransition() {
        if !hasFinishedInitialLoadingTransition { hasFinishedInitialLoadingTransition = true }
    }
    // ONENATIVE-REVIEW (confidence: low): Local value `val foregroundOwner = androidx.lifecycle.compose.LocalLifecycleOwner.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `foregroundOwner` are at least declared; replace its type and add the real logic manually.
    var foregroundOwner: Any?
    // ONENATIVE-REVIEW (confidence: low): Local value `val messageActions: (MessageItemModel, () -> Unit) -> Unit = { message, remove ->
    //         val sheet = UIAlertController(null, null, UIAlertControllerStyle.ActionSheet)
    //         sheet.addAction(UIAlertAction("Copy2".localized) { Clipboard.text = message.attributedText?.string ?: ""; scope.launch { _ = await snackbar.showSnackbar("Copy".localized) } })
    //         sheet.addAction(UIAlertAction("removeMessage".localized, UIAlertActionStyle.Destructive) { remove() })
    //         sheet.addAction(UIAlertAction("Cancel".localized, UIAlertActionStyle.Cancel))
    //         UiAlerts.present(sheet)
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `messageActions` are at least declared; replace its type and add the real logic manually.
    var messageActions: ((MessageItemModel, () -> ()) -> ())!
    @State var groupButtonTap = PublishRelay<Void>()
    @State var groupButtonSelected = false
    @State var groupButtonHidden = true
    // ONENATIVE-REVIEW (confidence: low): Local value `val clearAlert: (MessageDeleteTimeRange) -> Unit = { range ->
    //         val alert = UIAlertController(null, "${"clearFrom".localized}\n${range.string}", UIAlertControllerStyle.Alert)
    //         alert.addAction(UIAlertAction("clear".localized, UIAlertActionStyle.Destructive) { clearRelay.accept(range) })
    //         alert.addAction(UIAlertAction("Cancel".localized, UIAlertActionStyle.Cancel))
    //         UiAlerts.present(alert)
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `clearAlert` are at least declared; replace its type and add the real logic manually.
    var clearAlert: ((MessageDeleteTimeRange) -> ())!
    @State var tableViewSections: [Any?] = []
    @State var tableViewRefreshing = false
    var onBack: () -> ()
    var navigate: (String) -> ()
    var group: String? = nil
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
                            .frame(maxWidth: .infinity)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                        VStack(alignment: .leading, spacing: 0) {
                            List {
                                Group {
                                    // the loop over tableViewSections was not translated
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
                            .frame(maxHeight: .infinity)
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
                    MessageListViewControllerScreenView(onBack: { viewAllOpen = false }, navigate: navigate, group: viewAll, filtered: true)
                }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color(.systemBackground))
            }
        }
            .task {
                if filtered { viewModel.sourceType = MessageSourceType.group(value: group) }
        (Client.shared.currentTabBarController?.tabBarItemDidClick.asObservable() ?? Observable.empty()).filter { $0 == TabPage.messageHistory }.asObservable().subscribe(onNext: { _ in screenScrollToTop() }).disposed(by: disposeBag)
        let output = viewModel.transform(input: MessageListViewModel.Input(initialLoad: initialLoadRelay.asDriver(onErrorDriveWith: .empty()), refresh: refreshRelay.asDriver(onErrorDriveWith: .empty()), loadMore: tableViewLoadMore.asDriver(onErrorDriveWith: .empty()), itemDelete: tableViewDeleted.asObservable().compactMap { $0 as? MessageListCellItem }.asDriver(onErrorDriveWith: .empty()), itemDeleteInGroup: itemDeleteInGroupRelay.asDriver(onErrorDriveWith: .empty()), delete: clearRelay.asDriver(onErrorDriveWith: .empty()), groupToggleTap: groupButtonTap.asDriver(onErrorDriveWith: .empty()).asDriver(onErrorDriveWith: .empty()), searchText: Observable.just(searchBarText as! String?), reload: reloadRelay.asDriver(onErrorDriveWith: .empty())))
        output.refreshAction.drive(onNext: { action in if action == MJRefreshAction.endRefresh { tableViewRefreshing = false } else if action == MJRefreshAction.begainRefresh { tableViewRefreshing = true } }).disposed(by: disposeBag)
        output.messages.drive(onNext: { tableViewSections = $0 }).disposed(by: disposeBag)
        output.messages.asObservable().skip(1).take(1).asObservable().subscribe(onNext: { _ in finishInitialLoadingTransition() }).disposed(by: disposeBag)
        output.type.drive(onNext: { type in groupButtonSelected = type == MessageListType.group }).disposed(by: disposeBag)
        output.title.drive(onNext: { screenTitle = $0 }).disposed(by: disposeBag)
        output.errorAlert.drive(onNext: { error in
            finishInitialLoadingTransition()
            let alertController = UIAlertController(title: "Error", message: error, preferredStyle: .alert)
            alertController.addAction(UIAlertAction(title: "Copy2".localized, style: .default, handler: { _ in Clipboard.text = error }))
            alertController.addAction(UIAlertAction(title: "Cancel".localized, style: .cancel))
            OneNativeAlerts.present(alertController)
        }).disposed(by: disposeBag)
        output.groupToggleButtonHidden.drive(onNext: { isHidden in groupButtonHidden = isHidden }).disposed(by: disposeBag)
        DispatchQueue.main.async { initialLoadRelay.accept(()) }
            }
    }
}
