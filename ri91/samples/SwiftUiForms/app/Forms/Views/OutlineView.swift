import SwiftUI

struct OutlineView: View {
    struct Node: Identifiable {
        let id = UUID()
        let name: String
        var children: [Node]?
    }

    let nodes = [Node(name: "root", children: [Node(name: "leaf")])]

    var body: some View {
        List(nodes, children: \.children) { node in
            Text(node.name)
        }
    }
}
