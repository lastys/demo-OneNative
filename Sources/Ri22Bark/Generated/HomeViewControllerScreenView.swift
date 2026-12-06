import SwiftUI
import UserNotifications
import RxRelay
import RxSwift

struct HomeViewControllerScreenView: View {
    @State var disposeBag = DisposeBag()
    @StateObject var viewModel = HomeViewModel.make()
    @State var snackbar = SnackbarHostState()
    // ONENATIVE-REVIEW (confidence: low): Local value `val scope = rememberCoroutineScope()` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `scope` are at least declared; replace its type and add the real logic manually.
    var scope: Any?
    // ONENATIVE-REVIEW (confidence: low): Local value `val uriHandler = LocalUriHandler.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `uriHandler` are at least declared; replace its type and add the real logic manually.
    var uriHandler: Any?
    // ONENATIVE-REVIEW (confidence: low): Local value `val focusManager = LocalFocusManager.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `focusManager` are at least declared; replace its type and add the real logic manually.
    var focusManager: Any?
    @State var screenTitle = ""
    @State var exampleTypeRelay = PublishRelay<HomeViewModel.ExampleType>()
    @State var testExampleRelay = PublishRelay<HomeViewModel.ExampleType>()
    @State var permissionCardTypeState: PermissionCardType? = nil
    @State var exampleCardCodeText = ""
    @State var exampleCardSelectedIndex = 0
    @State var exampleCardCopyMenu: [(String, () -> ())] = []
    // ONENATIVE-REVIEW (confidence: low): Local value `val screenScroll = rememberScrollState()` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `screenScroll` are at least declared; replace its type and add the real logic manually.
    var screenScroll: Any?
    // ONENATIVE-REVIEW (confidence: low): Local value `val screenScrollToTop: () -> Unit = { scope.launch { screenScroll.animateScrollTo(0) } }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `screenScrollToTop` are at least declared; replace its type and add the real logic manually.
    func screenScrollToTop() {
        // not translated (it launches a coroutine, labels a return or calls a Compose state): the Kotlin is in the comment above
    }
    // ONENATIVE-REVIEW (confidence: low): Local value `val hasNotificationPermission: (UNAuthorizationStatus) -> Boolean = hasNotificationPermission@{ status ->
    //         status == UNAuthorizationStatus.authorized || status == UNAuthorizationStatus.provisional || status == UNAuthorizationStatus.ephemeral
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `hasNotificationPermission` are at least declared; replace its type and add the real logic manually.
    var hasNotificationPermission: ((UNAuthorizationStatus) -> Bool)!
    // ONENATIVE-REVIEW (confidence: low): Local value `val permissionCardType: (UNNotificationSettings) -> PermissionCardType = permissionCardType@{ settings ->
    //         if (!hasNotificationPermission(settings.authorizationStatus)) {
    //             return@permissionCardType PermissionCardType.notification
    //         }
    //         if (settings.criticalAlertSetting == UNNotificationSetting.disabled) {
    //             return@permissionCardType PermissionCardType.criticalAlert
    //         }
    //         return@permissionCardType PermissionCardType.granted
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `permissionCardType` are at least declared; replace its type and add the real logic manually.
    var permissionCardType: ((UNNotificationSettings) -> PermissionCardType)!
    // ONENATIVE-REVIEW (confidence: low): Local value `val refreshNotificationPermission: () -> Unit = refreshNotificationPermission@{
    //         scope.launch {
    //             val settings = UNUserNotificationCenter.current().notificationSettings()
    //             permissionCardTypeState = permissionCardType(settings)
    //             // a view with state is shown once its state is set
    //         }
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `refreshNotificationPermission` are at least declared; replace its type and add the real logic manually.
    func refreshNotificationPermission() {
        // not translated (it launches a coroutine, labels a return or calls a Compose state): the Kotlin is in the comment above
    }
    // ONENATIVE-REVIEW (confidence: low): Local value `val enableNotifications: () -> Unit = enableNotifications@{
    //         scope.launch {
    //             val settings = UNUserNotificationCenter.current().notificationSettings()
    //             if (settings.authorizationStatus == UNAuthorizationStatus.denied || settings.criticalAlertSetting == UNNotificationSetting.disabled) {
    //                 run {
    //                     val url = urlOrNull(UIApplication.openSettingsURLString)
    //                     if (url != null) {
    //                         UIApplication.shared.open(url)
    //                     }
    //                 }
    //                 return@launch
    //             }
    //             val granted = ((try? UNUserNotificationCenter.current().requestAuthorization(options = listOf(UNAuthorizationOptions.alert, UNAuthorizationOptions.sound, UNAuthorizationOptions.badge, UNAuthorizationOptions.criticalAlert)))) ?: false
    //             if (granted) {
    //                 UIApplication.shared.registerForRemoteNotifications()
    //             }
    //             refreshNotificationPermission()
    //         }
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `enableNotifications` are at least declared; replace its type and add the real logic manually.
    func enableNotifications() {
        // not translated (it launches a coroutine, labels a return or calls a Compose state): the Kotlin is in the comment above
    }
    // ONENATIVE-REVIEW (confidence: low): Local value `val updateExample: () -> Unit = updateExample@{
    //         val type = HomeViewModel.ExampleType.values().firstOrNull { rawCase -> rawCase.rawValue == exampleCardSelectedIndex }
    //         if (type == null) {
    //             return@updateExample
    //         }
    //         exampleTypeRelay.accept(type)
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `updateExample` are at least declared; replace its type and add the real logic manually.
    func updateExample() {
        // not translated (it launches a coroutine, labels a return or calls a Compose state): the Kotlin is in the comment above
    }
    // ONENATIVE-REVIEW (confidence: low): Local value `val copyToClipboard: (String) -> Unit = copyToClipboard@{ text ->
    //         Clipboard.text = text
    //         scope.launch { _ = await snackbar.showSnackbar("Copy".localized) }
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `copyToClipboard` are at least declared; replace its type and add the real logic manually.
    func copyToClipboard(_ text: String) {
        // not translated (it launches a coroutine, labels a return or calls a Compose state): the Kotlin is in the comment above
    }
    // ONENATIVE-REVIEW (confidence: low): Local value `val copyExample: () -> Unit = copyExample@{
    //         copyToClipboard(exampleCardCodeText)
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `copyExample` are at least declared; replace its type and add the real logic manually.
    func copyExample() {
        copyToClipboard(exampleCardCodeText)
    }
    // ONENATIVE-REVIEW (confidence: low): Local value `val presentPermissionAlert: () -> Unit = presentPermissionAlert@{
    //         val alert = UIAlertController(title = "notificationPermissionOff".localized, message = "notificationPermissionAlertMessage".localized, preferredStyle = UIAlertControllerStyle.Alert)
    //         alert.addAction(UIAlertAction(title = "goToSettings".localized, style = UIAlertActionStyle.Default, handler = { enableNotifications() }))
    //         alert.addAction(UIAlertAction(title = "Cancel".localized, style = UIAlertActionStyle.Cancel))
    //         UiAlerts.present(alert)
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `presentPermissionAlert` are at least declared; replace its type and add the real logic manually.
    func presentPermissionAlert() {
        // not translated (it launches a coroutine, labels a return or calls a Compose state): the Kotlin is in the comment above
    }
    // ONENATIVE-REVIEW (confidence: low): Local value `val testExample: () -> Unit = testExample@{
    //         scope.launch {
    //             val settings = UNUserNotificationCenter.current().notificationSettings()
    //             if (!(hasNotificationPermission(settings.authorizationStatus))) {
    //                 presentPermissionAlert()
    //                 return@launch
    //             }
    //             val type = HomeViewModel.ExampleType.values().firstOrNull { rawCase -> rawCase.rawValue == exampleCardSelectedIndex }
    //             if (type == null) {
    //                 return@launch
    //             }
    //             testExampleRelay.accept(type)
    //         }
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `testExample` are at least declared; replace its type and add the real logic manually.
    func testExample() {
        // not translated (it launches a coroutine, labels a return or calls a Compose state): the Kotlin is in the comment above
    }
    // ONENATIVE-REVIEW (confidence: low): Local value `val openServerList: () -> Unit = openServerList@{
    //         navigate("ServerListViewController")
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `openServerList` are at least declared; replace its type and add the real logic manually.
    func openServerList() {
        navigate("ServerListViewController")
    }
    // ONENATIVE-REVIEW (confidence: low): Local value `val openEncryptionSettings: () -> Unit = openEncryptionSettings@{
    //         navigate("CryptoSettingController")
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `openEncryptionSettings` are at least declared; replace its type and add the real logic manually.
    func openEncryptionSettings() {
        navigate("CryptoSettingController")
    }
    // ONENATIVE-REVIEW (confidence: low): Local value `val openSounds: () -> Unit = openSounds@{
    //         navigate("SoundsViewController")
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `openSounds` are at least declared; replace its type and add the real logic manually.
    func openSounds() {
        navigate("SoundsViewController")
    }
    // ONENATIVE-REVIEW (confidence: low): Local value `val openDocumentation: () -> Unit = openDocumentation@{
    //         uriHandler.openSafe("paramsUrl".localized)
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `openDocumentation` are at least declared; replace its type and add the real logic manually.
    func openDocumentation() {
        // not translated (it launches a coroutine, labels a return or calls a Compose state): the Kotlin is in the comment above
    }
    // ONENATIVE-REVIEW (confidence: low): Local value `val openFAQ: () -> Unit = openFAQ@{
    //         uriHandler.openSafe("faqUrl".localized)
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `openFAQ` are at least declared; replace its type and add the real logic manually.
    func openFAQ() {
        // not translated (it launches a coroutine, labels a return or calls a Compose state): the Kotlin is in the comment above
    }
    // ONENATIVE-REVIEW (confidence: low): Local value `val copyAddressAndKey: () -> Unit = copyAddressAndKey@{
    //         copyToClipboard(ServerManager.shared.currentServer.addressAndKey)
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `copyAddressAndKey` are at least declared; replace its type and add the real logic manually.
    func copyAddressAndKey() {
        copyToClipboard(ServerManager.shared.currentServer.addressAndKey)
    }
    // ONENATIVE-REVIEW (confidence: low): Local value `val copyKey: () -> Unit = copyKey@{
    //         copyToClipboard(ServerManager.shared.currentServer.key)
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `copyKey` are at least declared; replace its type and add the real logic manually.
    func copyKey() {
        copyToClipboard(ServerManager.shared.currentServer.key)
    }
    // ONENATIVE-REVIEW (confidence: low): Local value `val showQRCode: () -> Unit = showQRCode@{
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `showQRCode` are at least declared; replace its type and add the real logic manually.
    func showQRCode() {
        // not translated (it launches a coroutine, labels a return or calls a Compose state): the Kotlin is in the comment above
    }
    // ONENATIVE-REVIEW (confidence: low): Local value `val refreshCopyMenu: () -> Unit = refreshCopyMenu@{
    //         val server = ServerManager.shared.currentServer
    //         val hasKey = !server.key.isEmpty()
    //         data class MenuItemsItem(val title: String, val icon: String, val action: () -> Unit)
    //         val menuItems: List<MenuItemsItem> = listOf(MenuItemsItem("copyAddressAndKey".localized, "link", { copyAddressAndKey() }), MenuItemsItem("copyKey".localized, "key", { copyKey() }), MenuItemsItem("showQRCode".localized, "qrcode", { showQRCode() }))
    //         exampleCardCopyMenu = if (hasKey) menuItems.map { item -> item.title to { item.action() } } else emptyList()
    //         // the dropdown's items are announced by the dropdown
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `refreshCopyMenu` are at least declared; replace its type and add the real logic manually.
    func refreshCopyMenu() {
        // not translated (it launches a coroutine, labels a return or calls a Compose state): the Kotlin is in the comment above
    }
    // ONENATIVE-REVIEW (confidence: low): Local value `val resumeOwner = androidx.lifecycle.compose.LocalLifecycleOwner.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `resumeOwner` are at least declared; replace its type and add the real logic manually.
    var resumeOwner: Any?
    var onBack: () -> ()
    var navigate: (String) -> ()

    var body: some View {
        VStack {
            // declined (no iOS form): `NotificationAuthorizationHost`
            // NotificationAuthorizationHost()
            // ONENATIVE-REVIEW (confidence: low): unparsed source, copy/fix manually:
            // DisposableEffect(resumeOwner) {
            //         val observer = androidx.lifecycle.LifecycleEventObserver { _, event -> if (event == androidx.lifecycle.Lifecycle.Event.ON_RESUME) { refreshNotificationPermission() } }
            //         resumeOwner.lifecycle.addObserver(observer)
            //         onDispose { resumeOwner.lifecycle.removeObserver(observer) }
            //     }
            EmptyView()
            ZStack(alignment: .bottom) {
                ZStack {
                    ScrollView(.vertical, showsIndicators: false) {
                        VStack(alignment: .leading, spacing: 0) {
                            VStack(alignment: .leading, spacing: 0) {
                                VStack(alignment: .leading, spacing: 0) {
                                    VStack(alignment: .leading, spacing: 16) {
                                        if let it = permissionCardTypeState {
                                            HomePermissionCardView(type: it, onButton: { enableNotifications() })
                                        }
                                        HomeExampleCardView(codeText: exampleCardCodeText, selectedIndex: exampleCardSelectedIndex, onSelectedIndexChange: { exampleCardSelectedIndex = $0; updateExample() }, copyMenu: exampleCardCopyMenu, onCopy: { copyExample() }, onTest: { testExample() })
                                        HomeSettingsCardView(onServerRow: { openServerList() }, onCryptoRow: { openEncryptionSettings() }, onSoundsRow: { openSounds() })
                                        HomeDocumentsCardView(onParameterButton: { openDocumentation() }, onFaqButton: { openFAQ() })
                                    }
                                        .frame(maxWidth: .infinity)
                                }
                                    .frame(maxWidth: .infinity)
                            }
                                .frame(maxWidth: .infinity)
                        }
                    }
                        .padding(.horizontal, 0)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .safeAreaInset(edge: .top, spacing: 0) {
                    HStack(alignment: .center, spacing: 0) {
                        HStack(alignment: .top, spacing: 0) {
                            Text(screenTitle)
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
                ServerManager.shared.currentServerUpdateRelay.asDriver(onErrorDriveWith: .empty()).asObservable().subscribe(onNext: { _ in refreshCopyMenu() }).disposed(by: disposeBag)
        (Client.shared.currentTabBarController?.tabBarItemDidClick.asObservable() ?? Observable.empty()).filter { $0 == TabPage.service }.asObservable().subscribe(onNext: { _ in screenScrollToTop() }).disposed(by: disposeBag)
        refreshCopyMenu()
        let output = viewModel.transform(input: HomeViewModel.Input(exampleType: exampleTypeRelay.asDriver(onErrorDriveWith: .empty()), testExample: testExampleRelay.asDriver(onErrorDriveWith: .empty())))
        output.title.drive(onNext: { screenTitle = $0 }).disposed(by: disposeBag)
        output.exampleText.drive(onNext: { text in exampleCardCodeText = text }).disposed(by: disposeBag)
        output.showSnackbar.drive(onNext: { text in Task { _ = await snackbar.showSnackbar(text) } }).disposed(by: disposeBag)
            }
    }
}
