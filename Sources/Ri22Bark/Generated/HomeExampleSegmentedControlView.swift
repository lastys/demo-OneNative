import SwiftUI

struct HomeExampleSegmentedControlView: View {
    // ONENATIVE-REVIEW (confidence: low): Local value `val titles = listOf("GET", "POST", "JSON")` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `titles` are at least declared; replace its type and add the real logic manually.
    var titles: [String] = ["GET", "POST", "JSON"]
    // ONENATIVE-REVIEW (confidence: low): Local delegate `val titleColor by androidx.compose.animation.animateColorAsState(targetValue = if (index == selectedIndex) MaterialTheme.colorScheme.onSurface else MaterialTheme.colorScheme.onSurface.copy(alpha = 0.3f), animationSpec = androidx.compose.animation.core.tween(180), label = "title")` was not translated as a real binding — only `by remember { mutableStateOf(...) }}` (or its mutableIntStateOf/mutableLongStateOf/mutableFloatStateOf/mutableDoubleStateOf primitive variants) state round-trips to @State — a placeholder property was declared below so this screen's existing references to `titleColor` are at least declared; replace its type and add the real delegate logic manually.
    var titleColor: Any?
    var selectedIndex: Int
    var onSelectedIndexChange: (Int) -> ()

    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            ForEach(Array(titles.enumerated()), id: \.offset) { (index, title) in
                Text(title)
                    .fontWeight(Font.Weight.semibold)
                    // dropped (the value was not translated): .foregroundColor(titleColor)
                    .padding(.leading, 2)
                    .padding(.top, 6)
                    .padding(.trailing, 2)
                    .padding(.bottom, 6)
                    .contentShape(Rectangle())
                    .onTapGesture { if index != selectedIndex { onSelectedIndexChange(index) } }
                    .font(.system(size: 11))
            }
        }
    }
}
