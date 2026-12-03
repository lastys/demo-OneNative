import SwiftUI

struct HomeExampleSegmentedControlView: View {
    // ONENATIVE-REVIEW (confidence: low): Local value `val titles = listOf("GET", "POST", "JSON")` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `titles` are at least declared; replace its type and add the real logic manually.
    var titles: [String] = ["GET", "POST", "JSON"]
    var selectedIndex: Int
    var onSelectedIndexChange: (Int) -> ()

    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            titles()
            // ONENATIVE-REVIEW (confidence: low): unparsed source, copy/fix manually:
            // .forEachIndexed { index, title ->
            //             val titleColor by androidx.compose.animation.animateColorAsState(targetValue = if (index == selectedIndex) MaterialTheme.colorScheme.onSurface else MaterialTheme.colorScheme.onSurface.copy(alpha = 0.3f), animationSpec = androidx.compose.animation.core.tween(180), label = "title")
            // Text(title, fontFamily = FontFamily.Monospace, fontSize = 11.sp, fontWeight = FontWeight.SemiBold,
            //                 color = titleColor,
            //                 modifier = Modifier.clickable { if (index != selectedIndex) onSelectedIndexChange(index) }.padding(start = 2.dp, top = 6.dp, end = 2.dp, bottom = 6.dp))
            //         }
            EmptyView()
        }
    }
}
