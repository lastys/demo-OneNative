import SwiftUI

struct ShopViewScreenView: View {
    @State private var bought = false

    var body: some View {
        let fruits = ["Apple", "Banana", "Cherry"]
        VStack(alignment: .center, spacing: 0) {
            List {
                Section {
                    Group {
                        ForEach(fruits, id: \.self) { fruit in
                            ZStack(alignment: .topLeading) {
                                Text(fruit)
                            }
                                .padding(.horizontal, 18)
                                .padding(.vertical, 14)
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                    }
                    .listRowInsets(EdgeInsets())
                } header: {
                    Text("Fruit")
                }
                Section {
                    Group {
                        HStack(alignment: .center, spacing: 0) {
                            Text("Organic only")
                                .font(.system(size: 15.5))
                            Toggle("", isOn: $bought)
                        }
                            .padding(.horizontal, 18)
                            .padding(.vertical, 14)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        ZStack(alignment: .topLeading) {
                            Text("Delivered")
                        }
                            .padding(.horizontal, 18)
                            .padding(.vertical, 14)
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    .listRowInsets(EdgeInsets())
                } header: {
                    Text("Order")
                } footer: {
                    Text("Prices are per kilo")
                }
                Section {
                    Group {
                        ForEach(1..<21, id: \.self) { number in
                            ZStack(alignment: .topLeading) {
                                Text("Row \(number)")
                            }
                                .padding(.horizontal, 18)
                                .padding(.vertical, 14)
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                    }
                    .listRowInsets(EdgeInsets())
                } header: {
                    Text("Numbers")
                }
            }
            .listStyle(.insetGrouped)
            Button(action: { bought = true }) {
                Text("Buy")
            }
                .buttonStyle(.plain)
        }
    }
}
