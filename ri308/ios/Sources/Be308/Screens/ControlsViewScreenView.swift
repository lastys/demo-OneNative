import SwiftUI

struct ControlsViewScreenView: View {
    @State private var on = true
    @State private var count = 0

    var body: some View {
        NavigationStack {
            VStack(alignment: .center, spacing: 0) {
                Button(action: { count += 1 }) {
                    Text("blue button")
                }
                Button(action: { count += 1 }) {
                    Text("plain button")
                }
                    .padding(0)
                    .buttonStyle(.plain)
                Button(action: { count += 1 }) {
                    Text("red button")
                }
                    .foregroundColor(Color.red)
                HStack(alignment: .center, spacing: 0) {
                    Text("wide switch")
                    Toggle("", isOn: $on)
                }
                    .frame(maxWidth: .infinity, alignment: .leading)
                HStack(alignment: .center, spacing: 0) {
                    HStack(alignment: .center, spacing: 0) {
                        Text("in a row")
                        Toggle("", isOn: $on)
                    }
                    Text("after")
                }
                Text("count \(count) \((on ? "is on" : "is off"))")
                List {
                    Group {
                        ZStack(alignment: .topLeading) {
                            SwitchRowScreenView(on: on, onOnChange: { on = $0 })
                        }
                            .padding(.horizontal, 18)
                            .padding(.vertical, 14)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        ZStack(alignment: .topLeading) {
                            LinkRowScreenView(movie: movies[0])
                        }
                            .padding(.horizontal, 18)
                            .padding(.vertical, 14)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        ZStack(alignment: .topLeading) {
                            HStack(alignment: .center, spacing: 0) {
                                Button(action: { count += 10 }) {
                                    Text("one")
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                }
                                    .frame(maxWidth: .infinity)
                                    .padding(.horizontal, 18)
                                    .padding(.vertical, 14)
                                    .buttonStyle(.plain)
                                Button(action: { count += 100 }) {
                                    Text("two")
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                }
                                    .frame(maxWidth: .infinity)
                                    .padding(.horizontal, 18)
                                    .padding(.vertical, 14)
                                    .buttonStyle(.plain)
                            }
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                            .padding(.horizontal, 18)
                            .padding(.vertical, 14)
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    .listRowInsets(EdgeInsets())
                }
                .listStyle(.insetGrouped)
            }
                .navigationBarTitleDisplayMode(.large)
                .navigationTitle("Controls")
        }
    }
}
