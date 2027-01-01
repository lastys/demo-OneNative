import SwiftUI

struct RootView: View {
    var body: some View {
        NavigationStack {
            List {
                Section("Lists") {
                    NavigationLink("Rows") { RowsView() }
                    NavigationLink("Drag and drop") { DragDropView() }
                    NavigationLink("Outline") { OutlineView() }
                    NavigationLink("Table") { PeopleTableView() }
                    NavigationLink("Split") { SplitView() }
                }
                Section("Models") {
                    NavigationLink("Feed") { FeedView() }
                    NavigationLink("Alert") { AlertView() }
                    NavigationLink("Search") { SearchView() }
                    NavigationLink("Trips") { TripsView() }
                    NavigationLink("Open trips") { OpenTripsView() }
                    NavigationLink("Saved items") { SavedItemsView() }
                }
                Section("Input") {
                    NavigationLink("Focus") { FocusFormView() }
                    NavigationLink("Dates") { DatesView() }
                    NavigationLink("Amount") { AmountView() }
                    NavigationLink("Files") { FilesView() }
                }
                Section("Layout") {
                    NavigationLink("Grid") { GridView() }
                    NavigationLink("Tags") { TagsView() }
                    NavigationLink("Measured") { MeasuredView() }
                    NavigationLink("Inspector") { InspectorView() }
                    NavigationLink("Chart") { SalesChartView() }
                }
                Section("Drawing and motion") {
                    NavigationLink("Shape") { WaveView() }
                    NavigationLink("Ring") { RingView() }
                    NavigationLink("Card") { CardView() }
                    NavigationLink("Zoom") { ZoomView() }
                    NavigationLink("Bell") { BellView() }
                    NavigationLink("Effects") { EffectsView() }
                    NavigationLink("Scroll") { ScrollPositionView() }
                    NavigationLink("Pinch and rotate") { PinchView() }
                }
                Section("Other views") {
                    NavigationLink("Picture") { PictureView() }
                    NavigationLink("Web page") { WebPageView() }
                    NavigationLink("Browser") { BrowserView() }
                    NavigationLink("Red controller") { RedView() }
                }
            }
            .navigationTitle("Forms")
        }
    }
}
