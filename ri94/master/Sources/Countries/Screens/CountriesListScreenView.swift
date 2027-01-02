import SwiftUI

struct CountriesListScreenView: View {
    @State private var navigationPath = NavigationPath()
    // ONENATIVE-REVIEW (confidence: low): Local value `val navigationPath = OneNativeNavigationPath(navController, navController.currentBackStack.collectAsState().value.size)` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `navigationPath` are at least declared; replace its type and add the real logic manually.
    var navigationPath: Any?
    @State private var countries: [DBModel_Country] = []
    @State private var countriesState: Loadable<Void>
    @State private var canRequestPushPermission = false
    @State private var searchText = ""
    @State private var routingState = CountriesList_Routing()
    // ONENATIVE-REVIEW (confidence: low): Local value `val inspection = remember { Inspection<Unit>() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `inspection` are at least declared; replace its type and add the real logic manually.
    var inspection: Any?
    // ONENATIVE-REVIEW (confidence: low): Local value `val injected = LocalInjected.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `injected` are at least declared; replace its type and add the real logic manually.
    var injected: Any?
    var state: Loadable<Void> = Loadable.notRequested
    @State private var isRefreshing = false

    init(state: Loadable<Void> = Loadable.notRequested) {
        self.state = state
        _countriesState = State(initialValue: state)
    }

    var body: some View {
        let localeContainer = CountriesList_LocaleReader.Container()
        VStack {
            NavigationStack(path: $navigationPath) {
                ZStack(alignment: .topLeading) {
                    ZStack(alignment: .center) {
                        QueryViewContainerScreen(searchText: searchText, builder: { search in
Query<DBModel_Country>(filter: { country in
                        if (search.isEmpty) {
                            return true
                        } else {
                            return country.name.localizedStandardContains(search)
                        }
                    }, sort: { $0.name })
}, results: { _, values in countries = values })
                    }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                    ZStack(alignment: .center) {
                        Group {
                            let switched = countriesState
                            if switched == Loadable.notRequested {
                                Text(OneNativeStrings.string("str"))
                                Color.clear.frame(width: 0, height: 0)
                                    .task {
                                        if (!countries.isEmpty) {
                                            countriesState = Loadable.loaded(())
                                        }
                                        loadCountriesList(false)
                                    }
                            }
                            else {
                                if switched is Loadable.isLoading {
                                    ProgressView()
                                }
                                else {
                                    if switched is Loadable.loaded {
                                        VStack(alignment: .center, spacing: 0) {
                                            if countries.isEmpty && !searchText.isEmpty {
                                                Text(OneNativeStrings.string("no_matches_found"))
                                                    .font(.footnote)
                                            }
                                            VStack(alignment: .leading, spacing: 0) {
                                                TextField("Search", text: $searchText)
                                                    .padding(.horizontal, 16)
                                                    .padding(.vertical, 8)
                                                    .frame(maxWidth: .infinity)
                                                List {
                                                    Group {
                                                        ForEach(countries, id: \.self) { country in
                                                            Button(action: { navigationPath.append(CountriesListScreenRoute.dBModelCountry(country: country)) }) {
                                                                HStack(alignment: .center, spacing: 0) {
                                                                    ZStack(alignment: .leading) {
                                                                        CountryCellScreenView(country: country)
                                                                    }
                                                                        .frame(maxWidth: .infinity, alignment: .leading)
                                                                    Image(systemName: "chevron.right")
                                                                        .font(.footnote.weight(.semibold))
                                                                        .foregroundStyle(Color.secondary.opacity(0.5))
                                                                }
                                                                    .frame(maxWidth: .infinity, alignment: .leading)
                                                            }
                                                                .frame(maxWidth: .infinity)
                                                                .padding(.horizontal, 18)
                                                                .padding(.vertical, 14)
                                                                .buttonStyle(.plain)
                                                        }
                                                    }
                                                    .listRowInsets(EdgeInsets())
                                                }
                                                .listStyle(.insetGrouped)
                                            }
                                                .refreshable({ loadCountriesList(true) })
                                                .onChange(of: navigationPath) {
                                                    let path = navigationPath
                                                    if (!path.isEmpty) {
                                                                    routingBinding.wrappedValue = { var copy = $0; copy.countryCode = nil; return copy }(routingBinding.wrappedValue)
                                                                }
                                                }
                                                .onChange(of: routingState.countryCode) {
                                                    let code = routingState.countryCode
                                                    if (code == nil) { return }
                                                    guard let country = countries.first(where: { $0.alpha3Code == code}) else { return }
                                                                navigationPath += country
                                                }
                                        }
                                    }
                                    else {
                                        if let switched = switched as? Loadable.failed {
                                            let error = switched.failedValue
                                            ErrorViewScreenView(error: error, retryAction: { loadCountriesList(true) })
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                    .navigationBarTitleDisplayMode(.large)
                    .navigationTitle(OneNativeStrings.string("countries"))
                    .toolbar(content: { ToolbarItem(placement: .topBarTrailing) { if canRequestPushPermission {
    Button(action: requestPushPermission) {
        Text(OneNativeStrings.string("allow_push"))
    }
}
 } })
                .navigationDestination(for: CountriesListScreenRoute.self) { route in
                    switch route {
                    case .root:
                        ZStack(alignment: .topLeading) {
                            ZStack(alignment: .center) {
                                QueryViewContainerScreen(searchText: searchText, builder: { search in
Query<DBModel_Country>(filter: { country in
                        if (search.isEmpty) {
                            return true
                        } else {
                            return country.name.localizedStandardContains(search)
                        }
                    }, sort: { $0.name })
}, results: { _, values in countries = values })
                            }
                                .frame(maxWidth: .infinity, maxHeight: .infinity)
                            ZStack(alignment: .center) {
                                Group {
                                    let switched = countriesState
                                    if switched == Loadable.notRequested {
                                        Text(OneNativeStrings.string("str"))
                                        Color.clear.frame(width: 0, height: 0)
                                            .task {
                                                if (!countries.isEmpty) {
                                                    countriesState = Loadable.loaded(())
                                                }
                                                loadCountriesList(false)
                                            }
                                    }
                                    else {
                                        if switched is Loadable.isLoading {
                                            ProgressView()
                                        }
                                        else {
                                            if switched is Loadable.loaded {
                                                VStack(alignment: .center, spacing: 0) {
                                                    if countries.isEmpty && !searchText.isEmpty {
                                                        Text(OneNativeStrings.string("no_matches_found"))
                                                            .font(.footnote)
                                                    }
                                                    VStack(alignment: .leading, spacing: 0) {
                                                        TextField("Search", text: $searchText)
                                                            .padding(.horizontal, 16)
                                                            .padding(.vertical, 8)
                                                            .frame(maxWidth: .infinity)
                                                        List {
                                                            Group {
                                                                ForEach(countries, id: \.self) { country in
                                                                    Button(action: { navigationPath.append(CountriesListScreenRoute.dBModelCountry(country: country)) }) {
                                                                        HStack(alignment: .center, spacing: 0) {
                                                                            ZStack(alignment: .leading) {
                                                                                CountryCellScreenView(country: country)
                                                                            }
                                                                                .frame(maxWidth: .infinity, alignment: .leading)
                                                                            Image(systemName: "chevron.right")
                                                                                .font(.footnote.weight(.semibold))
                                                                                .foregroundStyle(Color.secondary.opacity(0.5))
                                                                        }
                                                                            .frame(maxWidth: .infinity, alignment: .leading)
                                                                    }
                                                                        .frame(maxWidth: .infinity)
                                                                        .padding(.horizontal, 18)
                                                                        .padding(.vertical, 14)
                                                                        .buttonStyle(.plain)
                                                                }
                                                            }
                                                            .listRowInsets(EdgeInsets())
                                                        }
                                                        .listStyle(.insetGrouped)
                                                    }
                                                        .refreshable({ loadCountriesList(true) })
                                                        .onChange(of: navigationPath) {
                                                            let path = navigationPath
                                                    if (!path.isEmpty) {
                                                                    routingBinding.wrappedValue = { var copy = $0; copy.countryCode = nil; return copy }(routingBinding.wrappedValue)
                                                                }
                                                        }
                                                        .onChange(of: routingState.countryCode) {
                                                            let code = routingState.countryCode
                                                    if (code == nil) { return }
                                                    guard let country = countries.first(where: { $0.alpha3Code == code}) else { return }
                                                                navigationPath += country
                                                        }
                                                }
                                            }
                                            else {
                                                if let switched = switched as? Loadable.failed {
                                                    let error = switched.failedValue
                                                    ErrorViewScreenView(error: error, retryAction: { loadCountriesList(true) })
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                            .navigationBarTitleDisplayMode(.large)
                            .navigationTitle(OneNativeStrings.string("countries"))
                            .toolbar(content: { ToolbarItem(placement: .topBarTrailing) { if canRequestPushPermission {
    Button(action: requestPushPermission) {
        Text(OneNativeStrings.string("allow_push"))
    }
}
 } })
                    case .dBModelCountry(let country):
                        CountryDetailsScreenView(country: country)
                            .navigationBarHidden(true)
                    }
                }
            }
        }
            .onChange(of: inspection.notice) {
                inspection.notice.collect { inspection.visit((), $0) }
            }
            .onChange(of: canRequestPushPermissionUpdate) {
                canRequestPushPermissionUpdate.collect { canRequestPushPermission = $0 }
            }
            .onChange(of: routingUpdate) {
                routingUpdate.collect { routingState = $0 }
            }
            .task {
                CountriesList_LocaleReader(container: localeContainer).resolve(EnvironmentValues())
            }
    }

    private var routingBinding: Binding<CountriesList_Routing> {
        return Binding(get: { routingState }, set: { routingState = $0 }).dispatched(to: injected.appState, WritableKeyPath({ $0.routing.countriesList }, { root, value in { var copy = $0; copy.routing = $1; return copy }(root, { var copy = $0; copy.countriesList = $1; return copy }(root.routing, value)) }))
    }

    private func loadCountriesList(_ forceReload: Bool) {
        if (!(forceReload || countries.isEmpty)) { return }
                Binding(get: { countriesState }, set: { countriesState = $0 }).load {
                    injected.interactors.countries
                        .refreshCountriesList()
                }
    }

    private func requestPushPermission() {
        injected.interactors.userPermissions
                .request(Permission.pushNotifications)
    }

    private var routingUpdate: kotlinx.coroutines.flow.Flow<CountriesList_Routing> {
        return injected.appState.updates({ $0.routing.countriesList })
    }

    private var canRequestPushPermissionUpdate: kotlinx.coroutines.flow.Flow<Bool> {
        return injected.appState.updates(AppState.permissionKeyPath(Permission.pushNotifications))
                .map { $0 == Permission_Status.notRequested || $0 == Permission_Status.denied }
    }
}

enum CountriesListScreenRoute: Hashable {
    case root
    case dBModelCountry(country: DBModel_Country)
}
