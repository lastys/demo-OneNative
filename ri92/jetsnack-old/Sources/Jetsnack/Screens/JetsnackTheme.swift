import SwiftUI

struct JetsnackColors {
    let gradient6_1: [Color]
    let gradient6_2: [Color]
    let gradient3_1: [Color]
    let gradient3_2: [Color]
    let gradient2_1: [Color]
    let gradient2_2: [Color]
    let gradient2_3: [Color]
    let brand: Color
    let brandSecondary: Color
    let uiBackground: Color
    let uiBorder: Color
    let uiFloated: Color
    var interactivePrimary: [Color]
    var interactiveSecondary: [Color]
    var interactiveMask: [Color]
    var textPrimary: Color
    let textSecondary: Color
    let textHelp: Color
    let textInteractive: Color
    let textLink: Color
    let tornado1: [Color]
    var iconPrimary: Color
    let iconSecondary: Color
    let iconInteractive: Color
    let iconInteractiveInactive: Color
    let error: Color
    var notificationBadge: Color
    let isDark: Bool

    init(gradient6_1: [Color], gradient6_2: [Color], gradient3_1: [Color], gradient3_2: [Color], gradient2_1: [Color], gradient2_2: [Color], gradient2_3: [Color], brand: Color, brandSecondary: Color, uiBackground: Color, uiBorder: Color, uiFloated: Color, interactivePrimary: [Color]? = nil, interactiveSecondary: [Color]? = nil, interactiveMask: [Color]? = nil, textPrimary: Color? = nil, textSecondary: Color, textHelp: Color, textInteractive: Color, textLink: Color, tornado1: [Color], iconPrimary: Color? = nil, iconSecondary: Color, iconInteractive: Color, iconInteractiveInactive: Color, error: Color, notificationBadge: Color? = nil, isDark: Bool) {
        self.gradient6_1 = gradient6_1
        self.gradient6_2 = gradient6_2
        self.gradient3_1 = gradient3_1
        self.gradient3_2 = gradient3_2
        self.gradient2_1 = gradient2_1
        self.gradient2_2 = gradient2_2
        self.gradient2_3 = gradient2_3
        self.brand = brand
        self.brandSecondary = brandSecondary
        self.uiBackground = uiBackground
        self.uiBorder = uiBorder
        self.uiFloated = uiFloated
        self.interactivePrimary = interactivePrimary ?? (gradient2_1)
        self.interactiveSecondary = interactiveSecondary ?? (gradient2_2)
        self.interactiveMask = interactiveMask ?? (gradient6_1)
        self.textPrimary = textPrimary ?? (brand)
        self.textSecondary = textSecondary
        self.textHelp = textHelp
        self.textInteractive = textInteractive
        self.textLink = textLink
        self.tornado1 = tornado1
        self.iconPrimary = iconPrimary ?? (brand)
        self.iconSecondary = iconSecondary
        self.iconInteractive = iconInteractive
        self.iconInteractiveInactive = iconInteractiveInactive
        self.error = error
        self.notificationBadge = notificationBadge ?? (error)
        self.isDark = isDark
    }
}

