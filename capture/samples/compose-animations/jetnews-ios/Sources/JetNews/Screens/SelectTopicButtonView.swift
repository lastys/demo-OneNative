import SwiftUI

struct SelectTopicButtonView: View {
    var selected: Bool = false

    var body: some View {
        let icon = selected ? "ic_check" : "ic_add"
        let iconColor = selected ? Color.white : Color.accentColor
        let borderColor = selected ? Color.accentColor : Color.primary.opacity(0.1)
        let backgroundColor = selected ? Color.accentColor : Color.white
        Image(icon)
            .renderingMode(.template)
            .resizable()
            .scaledToFit()
            .foregroundColor(iconColor)
            .padding(8)
            .background(backgroundColor)
            .frame(width: 36, height: 36)
    }
}
