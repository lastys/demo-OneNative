import SwiftUI
import Ri26Countries

/// ri-26: the iPhone run of OneNative's remaining-issues ticket 26 (a real SwiftUI app converts clean).
/// The app is nalexn/clean-architecture-swiftui (MIT), the SwiftUI app OneNative converts to Android in that ticket: a list of countries from restcountries.com saved in SwiftData,
/// a search field, a details screen with its flag in a sheet and a neighbours section that pushes the neighbour's details, and a button that asks for push permission. Its original
/// code is the framework `Sources/Ri26Countries/Original/`, unchanged except that the `@main` attribute of `Core/App.swift` is left out (the demo app is the app) and one line of `AppEnvironment.swift` that lists the fixture protocol: restcountries.com, the original's backend, is gone (v2 and v3 answer "deprecated"), so its list and details come from bundled data (`Fixtures/`, `tools/ri26-fixtures.js`). The run records how
/// iOS really behaves; OneNative's converted Kotlin (the Android demo app's feature ri-26, from this same source) is compared with it. Written for the run: `Ri26CountriesRoot.swift`
/// (it builds the original's environment and root view) and this file. The original's app delegate is not wired (see the framework's doc comment), so Allow Push asks for the permission only.
extension Feature {
    static let ri26Countries = Feature(
        id: "ri-26",
        title: "A real SwiftUI app: Countries",
        ticket: "remaining-issues 26",
        summary: "iOS to Android: nalexn/clean-architecture-swiftui as the original SwiftUI app OneNative converts: 250 countries (bundled data: its backend is gone) saved in SwiftData, search, details with a flag sheet, neighbours, push permission. The flags need the network.",
        steps: [
            Step(id: "L1 · The list",
                 whatToDo: "Open \"Countries\" (network on, for the flags).",
                 whatYouShouldSee: "A \"Countries\" title with a search field, an \"Allow Push\" button in the bar, a spinner, then a long list of country names in alphabetical order (Afghanistan, Åland Islands, Albania, …)."),
            Step(id: "L2 · Search",
                 whatToDo: "Type \"uni\" in the search field, then replace it with \"zzz\".",
                 whatYouShouldSee: "\"uni\" narrows the list to the names that contain it (for example United Kingdom, United States of America, Tanzania, …). \"zzz\" shows \"No matches found\". Clearing the field brings the whole list back."),
            Step(id: "D1 · Details",
                 whatToDo: "Clear the search, then tap Afghanistan.",
                 whatYouShouldSee: "The details screen: the flag at the top, then \"Basic Info\" with the code AFG, the population and the capital Kabul, \"Currencies\" with the Afghan afghani, and \"Neighboring countries\" with a list of its neighbours."),
            Step(id: "D2 · The flag sheet",
                 whatToDo: "Tap the flag.",
                 whatYouShouldSee: "A sheet slides up with the flag larger, titled with the country's name, and a \"Close\" button."),
            Step(id: "D3 · Close",
                 whatToDo: "Tap \"Close\" (or swipe the sheet down).",
                 whatYouShouldSee: "The sheet is gone and the details screen is as it was."),
            Step(id: "D4 · A neighbour",
                 whatToDo: "Tap the first neighbour (for example China), then its first neighbour, then go back twice with the bar's back button.",
                 whatYouShouldSee: "Each tap pushes that country's details, with its own flag, basic info and neighbours; the back button pops one at a time, back to Afghanistan."),
            Step(id: "P1 · Allow Push",
                 whatToDo: "Go back to the list and tap \"Allow Push\".",
                 whatYouShouldSee: "iOS asks whether OneNative Demo may send notifications. Whichever you choose, the \"Allow Push\" button is gone afterwards."),
            Step(id: "K1 · Kept offline",
                 whatToDo: "Close the app completely, turn on airplane mode, open the app and \"Countries\" again, then open Afghanistan.",
                 whatYouShouldSee: "The list is there at once (SwiftData kept it) and Afghanistan's details open (the data is bundled); only the flag cannot load without the network and shows no picture or an error in its place. Turn airplane mode off afterwards."),
        ],
        entries: [
            Entry(id: "countries", title: "Countries") { AnyView(Ri26CountriesRoot()) },
        ]
    )
}
