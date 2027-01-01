import SwiftUI

// from global.getBackgroundColorForElevation
func getBackgroundColorForElevation(_ color: Color, _ elevation: CGFloat) -> Color {
    if (elevation > 0 // && https://issuetracker.google.com/issues/161429530
            // JetsnackTheme.colors.isDark //&&
            // color == JetsnackTheme.colors.uiBackground
        ) {
        return color.withElevation(elevation)
    } else {
        return color
    }
}

