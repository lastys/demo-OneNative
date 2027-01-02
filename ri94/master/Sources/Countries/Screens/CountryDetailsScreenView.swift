import SwiftUI

struct CountryDetailsScreenView: View {
    @State private var navigationPath = NavigationPath()
    // ONENATIVE-REVIEW (confidence: low): Local value `val locale = androidx.compose.ui.platform.LocalConfiguration.current.locales[0]` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `locale` are at least declared; replace its type and add the real logic manually.
    var locale: Any?
    @State private var details: Loadable<DBModel_CountryDetails>
    @State private var routingState = CountryDetails_Routing()
    // ONENATIVE-REVIEW (confidence: low): Local value `val inspection = remember { Inspection<Unit>() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `inspection` are at least declared; replace its type and add the real logic manually.
    var inspection: Any?
    // ONENATIVE-REVIEW (confidence: low): Local value `val injected = LocalInjected.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `injected` are at least declared; replace its type and add the real logic manually.
    var injected: Any?
    @State private var selectedCountry: DBModel_Country? = nil
    var country: DBModel_Country

    init(country: DBModel_Country, details: Loadable<DBModel_CountryDetails> = Loadable.notRequested) {
        self.country = country
        _details = State(initialValue: details)
    }

    var body: some View {
        let _ = selectedCountry   // the screen it opens reads it: SwiftUI passes on only what the body reads
        NavigationStack(path: $navigationPath) {
            Group {
                ZStack(alignment: .top) {
                    ZStack(alignment: .center) {
                        Group {
                            let switched = details
                            if switched == Loadable.notRequested {
                                Text(OneNativeStrings.string("str"))
                                Color.clear.frame(width: 0, height: 0)
                                    .task {
                                        loadCountryDetails(false)
                                    }
                            }
                            else {
                                if switched is Loadable.isLoading {
                                    VStack(alignment: .center, spacing: 0) {
                                        ProgressView()
                                        Button(action: {
                    details.cancelLoading()
                }) {
                                            Text(OneNativeStrings.string("cancel_loading"))
                                        }
                                    }
                                }
                                else {
                                    if let switched = switched as? Loadable.loaded {
                                        let countryDetails = switched.loadedValue
                                        List {
                                            Section {
                                                Group {
                                                    if let flag = country.flag {
                                                        let url = flag
                                                        ZStack(alignment: .topLeading) {
                                                            HStack(alignment: .center, spacing: 0) {
                                                                Spacer()
                                                                    .frame(maxWidth: .infinity)
                                                                ZStack(alignment: .topLeading) {
                                                                    ImageViewScreenView(imageURL: url)
                                                                }
                                                                    .frame(width: (120), height: (80), alignment: .topLeading)
                                                                    .contentShape(Rectangle())
                                                                    .onTapGesture { showCountryDetailsSheet()
                      }
                                                                Spacer()
                                                                    .frame(maxWidth: .infinity)
                                                            }
                                                                .frame(maxWidth: .infinity, alignment: .leading)
                                                        }
                                                            .padding(.horizontal, 18)
                                                            .padding(.vertical, 14)
                                                            .frame(maxWidth: .infinity, alignment: .leading)
                                                    }
                                                }
                                                .listRowInsets(EdgeInsets())
                                            }
                                            Section {
                                                Group {
                                                    ZStack(alignment: .topLeading) {
                                                        DetailRowScreenView(leftLabel: country.alpha3Code, rightLabel: "Code")
                                                    }
                                                        .padding(.horizontal, 18)
                                                        .padding(.vertical, 14)
                                                        .frame(maxWidth: .infinity, alignment: .leading)
                                                    ZStack(alignment: .topLeading) {
                                                        DetailRowScreenView(leftLabel: "\(country.population)", rightLabel: "Population")
                                                    }
                                                        .padding(.horizontal, 18)
                                                        .padding(.vertical, 14)
                                                        .frame(maxWidth: .infinity, alignment: .leading)
                                                    ZStack(alignment: .topLeading) {
                                                        DetailRowScreenView(leftLabel: "\(countryDetails.capital)", rightLabel: "Capital")
                                                    }
                                                        .padding(.horizontal, 18)
                                                        .padding(.vertical, 14)
                                                        .frame(maxWidth: .infinity, alignment: .leading)
                                                }
                                                .listRowInsets(EdgeInsets())
                                            } header: {
                                                Text(OneNativeStrings.string("basic_info")
                                            }
                                            if countryDetails.currencies.count > 0 {
                                                Section {
                                                    Group {
                                                        ForEach(countryDetails.currencies, id: \.self) { currency in
                                                            ZStack(alignment: .topLeading) {
                                                                DetailRowScreenView(leftLabel: currency.title, rightLabel: currency.code)
                                                            }
                                                                .padding(.horizontal, 18)
                                                                .padding(.vertical, 14)
                                                                .frame(maxWidth: .infinity, alignment: .leading)
                                                        }
                                                    }
                                                    .listRowInsets(EdgeInsets())
                                                } header: {
                                                    Text(OneNativeStrings.string("currencies")
                                                }
                                            }
                                            if let neighbors = countryDetails.neighbors {
                                                if neighbors.count  > 0 {
                                                    Section {
                                                        Group {
                                                            ForEach(neighbors, id: \.self) { country in
                                                                Button(action: { selectedCountry = country; navigationPath.append(CountryDetailsScreenRoute.countryDetails) }) {
                                                                    HStack(alignment: .center, spacing: 0) {
                                                                        ZStack(alignment: .leading) {
                                                                            DetailRowScreenView(leftLabel: country.name(locale), rightLabel: "")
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
                                                    } header: {
                                                        Text(OneNativeStrings.string("neighboring_countries")
                                                    }
                                                }
                                            }
                                        }
                                        .listStyle(.insetGrouped)
                                        // ONENATIVE-REVIEW (confidence: low): this presentation has no host view to attach to here, copy/fix manually:
                                        // sheet presentation (isPresented: )
                                        EmptyView()
                                    }
                                    else {
                                        if let switched = switched as? Loadable.failed {
                                            let error = switched.failedValue
                                            ErrorViewScreenView(error: error, retryAction: { loadCountryDetails(true) })
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                    .navigationBarTitleDisplayMode(.inline)
                    .navigationTitle(country.name(locale))
                    .onChange(of: inspection.notice) {
                        inspection.notice.collect { inspection.visit((), $0) }
                    }
                    .onChange(of: routingUpdate) {
                        routingUpdate.collect { routingState = $0 }
                    }
            }
            .navigationDestination(for: CountryDetailsScreenRoute.self) { route in
                switch route {
                case .root:
                    ZStack(alignment: .top) {
                        ZStack(alignment: .center) {
                            Group {
                                let switched = details
                                if switched == Loadable.notRequested {
                                    Text(OneNativeStrings.string("str"))
                                    Color.clear.frame(width: 0, height: 0)
                                        .task {
                                            loadCountryDetails(false)
                                        }
                                }
                                else {
                                    if switched is Loadable.isLoading {
                                        VStack(alignment: .center, spacing: 0) {
                                            ProgressView()
                                            Button(action: {
                details.cancelLoading()
            }) {
                                                Text(OneNativeStrings.string("cancel_loading"))
                                            }
                                        }
                                    }
                                    else {
                                        if let switched = switched as? Loadable.loaded {
                                            let countryDetails = switched.loadedValue
                                            List {
                                                Section {
                                                    Group {
                                                        if let flag = country.flag {
                                                            let url = flag
                                                            ZStack(alignment: .topLeading) {
                                                                HStack(alignment: .center, spacing: 0) {
                                                                    Spacer()
                                                                        .frame(maxWidth: .infinity)
                                                                    ZStack(alignment: .topLeading) {
                                                                        ImageViewScreenView(imageURL: url)
                                                                    }
                                                                        .frame(width: (120), height: (80), alignment: .topLeading)
                                                                        .contentShape(Rectangle())
                                                                        .onTapGesture { showCountryDetailsSheet()
                  }
                                                                    Spacer()
                                                                        .frame(maxWidth: .infinity)
                                                                }
                                                                    .frame(maxWidth: .infinity, alignment: .leading)
                                                            }
                                                                .padding(.horizontal, 18)
                                                                .padding(.vertical, 14)
                                                                .frame(maxWidth: .infinity, alignment: .leading)
                                                        }
                                                    }
                                                    .listRowInsets(EdgeInsets())
                                                }
                                                Section {
                                                    Group {
                                                        ZStack(alignment: .topLeading) {
                                                            DetailRowScreenView(leftLabel: country.alpha3Code, rightLabel: "Code")
                                                        }
                                                            .padding(.horizontal, 18)
                                                            .padding(.vertical, 14)
                                                            .frame(maxWidth: .infinity, alignment: .leading)
                                                        ZStack(alignment: .topLeading) {
                                                            DetailRowScreenView(leftLabel: "\(country.population)", rightLabel: "Population")
                                                        }
                                                            .padding(.horizontal, 18)
                                                            .padding(.vertical, 14)
                                                            .frame(maxWidth: .infinity, alignment: .leading)
                                                        ZStack(alignment: .topLeading) {
                                                            DetailRowScreenView(leftLabel: "\(countryDetails.capital)", rightLabel: "Capital")
                                                        }
                                                            .padding(.horizontal, 18)
                                                            .padding(.vertical, 14)
                                                            .frame(maxWidth: .infinity, alignment: .leading)
                                                    }
                                                    .listRowInsets(EdgeInsets())
                                                } header: {
                                                    Text(OneNativeStrings.string("basic_info")
                                                }
                                                if countryDetails.currencies.count > 0 {
                                                    Section {
                                                        Group {
                                                            ForEach(countryDetails.currencies, id: \.self) { currency in
                                                                ZStack(alignment: .topLeading) {
                                                                    DetailRowScreenView(leftLabel: currency.title, rightLabel: currency.code)
                                                                }
                                                                    .padding(.horizontal, 18)
                                                                    .padding(.vertical, 14)
                                                                    .frame(maxWidth: .infinity, alignment: .leading)
                                                            }
                                                        }
                                                        .listRowInsets(EdgeInsets())
                                                    } header: {
                                                        Text(OneNativeStrings.string("currencies")
                                                    }
                                                }
                                                if let neighbors = countryDetails.neighbors {
                                                    if neighbors.count  > 0 {
                                                        Section {
                                                            Group {
                                                                ForEach(neighbors, id: \.self) { country in
                                                                    Button(action: { selectedCountry = country; navigationPath.append(CountryDetailsScreenRoute.countryDetails) }) {
                                                                        HStack(alignment: .center, spacing: 0) {
                                                                            ZStack(alignment: .leading) {
                                                                                DetailRowScreenView(leftLabel: country.name(locale), rightLabel: "")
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
                                                        } header: {
                                                            Text(OneNativeStrings.string("neighboring_countries")
                                                        }
                                                    }
                                                }
                                            }
                                            .listStyle(.insetGrouped)
                                            // ONENATIVE-REVIEW (confidence: low): this presentation has no host view to attach to here, copy/fix manually:
                                            // sheet presentation (isPresented: )
                                            EmptyView()
                                        }
                                        else {
                                            if let switched = switched as? Loadable.failed {
                                                let error = switched.failedValue
                                                ErrorViewScreenView(error: error, retryAction: { loadCountryDetails(true) })
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                        .navigationBarTitleDisplayMode(.inline)
                        .navigationTitle(country.name(locale))
                        .onChange(of: inspection.notice) {
                            inspection.notice.collect { inspection.visit((), $0) }
                        }
                        .onChange(of: routingUpdate) {
                            routingUpdate.collect { routingState = $0 }
                        }
                case .countryDetails:
                    CountryDetailsScreenView(country: selectedCountry!)
                        .navigationBarHidden(true)
                }
            }
        }
    }

    private var routingBinding: Binding<CountryDetails_Routing> {
        return Binding(get: { routingState }, set: { routingState = $0 }).dispatched(to: injected.appState, WritableKeyPath({ $0.routing.countryDetails }, { root, value in { var copy = $0; copy.routing = $1; return copy }(root, { var copy = $0; copy.countryDetails = $1; return copy }(root.routing, value)) }))
    }

    private func loadCountryDetails(_ forceReload: Bool) {
        Binding(get: { details }, set: { details = $0 }).load {
                    injected.interactors.countries
                        .loadCountryDetails(country, forceReload)
                }
    }

    private func showCountryDetailsSheet() {
        injected.appState[WritableKeyPath({ $0.routing.countryDetails.detailsSheet }, { root, value in { var copy = $0; copy.routing = $1; return copy }(root, { var copy = $0; copy.countryDetails = $1; return copy }(root.routing, { var copy = $0; copy.detailsSheet = $1; return copy }(root.routing.countryDetails, value))) })] = true
    }

    private var routingUpdate: kotlinx.coroutines.flow.Flow<CountryDetails_Routing> {
        return injected.appState.updates({ $0.routing.countryDetails })
    }
}

enum CountryDetailsScreenRoute: Hashable {
    case root
    case countryDetails
}
