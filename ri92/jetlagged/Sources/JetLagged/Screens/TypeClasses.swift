import SwiftUI

let SmallHeadingStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight(600),
    letterSpacing: 0.5,
    fontFamily: fontFamily,
)

let TitleBarStyle = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight(700),
    letterSpacing: 0.5,
    fontFamily: fontFamily,
)

let TitleStyle = TextStyle(
    fontSize: 36,
    fontWeight: FontWeight(500),
    letterSpacing: 0.5,
    fontFamily: fontFamily,
)

let HeadingStyle = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight(600),
    letterSpacing: 0.5,
    fontFamily: fontFamily,
)

let fontFamily = FontFamily(
    Font(googleFont: fontName, fontProvider: provider),
)

let LegendHeadingStyle = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight(600),
    letterSpacing: 0.5,
    fontFamily: fontFamily,
)

let fontName = GoogleFont("Lato")

let provider = GoogleFont.Provider(
    providerAuthority: "com.google.android.gms.fonts",
    providerPackage: "com.google.android.gms",
    certificates: R.array.com_google_android_gms_fonts_certs,
)

