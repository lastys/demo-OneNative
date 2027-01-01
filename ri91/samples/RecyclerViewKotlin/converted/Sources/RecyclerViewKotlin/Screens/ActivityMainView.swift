import SwiftUI

struct ActivityMainView: View {
    @State private var flowersItems: [Flower] = []
    @State private var newfloweractivityrequestcodeLauncherPending: Bool = false
    @State private var newfloweractivityrequestcodeLauncherResult: OneNativeActivityResult? = nil
    @State private var showAddFlowerActivity: Bool = false
    @StateObject private var flowersListViewModel = FlowersListViewModel(dataSource: DataSource.getDataSource(Resources.main))

    var body: some View {
        Group {
            ZStack(alignment: .topLeading) {
                FlowersListView(items: flowersItems, columns: 1)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                Button(action: { onFabClick() }) {
                    Image(systemName: "plus")
                        .foregroundColor(Color(red: 0, green: 0, blue: 0))
                }
                    .frame(width: 56, height: 56)
                    .background(Color(red: 0.012, green: 0.855, blue: 0.773))
                    .clipShape(Circle())
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomTrailing)
                    .padding(16)
                    .accessibilityLabel("fab")
            }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                .onChange(of: showAddFlowerActivity, perform: { shown in if !shown { returnFromAddFlowerActivity() } })
                .navigationDestination(isPresented: $showAddFlowerActivity, destination: { AddFlowerLayoutView().environment(\.setActivityResult, { newfloweractivityrequestcodeLauncherResult = $0 }) })
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
#if compiler(>=6.2)
            if #available(iOS 26.0, *) {
                ToolbarItem(placement: .topBarLeading) {
                    Text("RecyclerView Sample").font(.system(size: 20, weight: .medium)).foregroundStyle(.white).fixedSize()
                }
                .sharedBackgroundVisibility(.hidden)
            } else {
                ToolbarItem(placement: .topBarLeading) {
                    Text("RecyclerView Sample").font(.system(size: 20, weight: .medium)).foregroundStyle(.white).fixedSize()
                }
            }
#else
            ToolbarItem(placement: .topBarLeading) {
                Text("RecyclerView Sample").font(.system(size: 20, weight: .medium)).foregroundStyle(.white).fixedSize()
            }
#endif
        }
        .toolbarBackground(Color(red: 0.384, green: 0, blue: 0.933), for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarColorScheme(.dark, for: .navigationBar)
    }

    private func onFabClick() {
        newfloweractivityrequestcodeLauncherResult = nil
        newfloweractivityrequestcodeLauncherPending = true
        showAddFlowerActivity = true
    }

    private func onNewfloweractivityrequestcodeLauncherResult(_ result: OneNativeActivityResult) {
        if result.resultCode == OneNativeActivityResult.ok {
            let flowerName: String? = (result.data?["name"] as? String)
            let flowerDescription: String? = (result.data?["description"] as? String)
            flowersListViewModel.insertFlower(flowerName, flowerDescription)
        }
    }

    private func returnFromAddFlowerActivity() {
        if newfloweractivityrequestcodeLauncherPending {
            newfloweractivityrequestcodeLauncherPending = false
            onNewfloweractivityrequestcodeLauncherResult(newfloweractivityrequestcodeLauncherResult ?? OneNativeActivityResult(resultCode: OneNativeActivityResult.canceled, data: nil))
        }
    }
}
