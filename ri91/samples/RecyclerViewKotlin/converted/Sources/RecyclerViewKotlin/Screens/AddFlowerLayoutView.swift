import SwiftUI

struct AddFlowerLayoutView: View {
    @State private var add_flower_name: String = ""
    @State private var add_flower_description: String = ""

    var body: some View {
        Group {
            VStack(alignment: .leading, spacing: 0) {
                Text("Add Flower")
                    .font(.system(size: 34))
                    .foregroundColor(Color(red: 0, green: 0, blue: 0).opacity(0.541))
                    .multilineTextAlignment(.center)
                    .padding(.top, 3.5)
                    .padding(.bottom, 1)
                    .padding(.top, 16)
                    .padding(.bottom, 16)
                    .frame(maxWidth: .infinity, alignment: .center)
                VStack(alignment: .leading, spacing: 0) {
                    TextField("Flower Name", text: $add_flower_name)
                        .frame(maxWidth: .infinity)
                        .padding(12)
                        .frame(minHeight: 62)
                        .background(RoundedRectangle(cornerRadius: 4).fill(Color.gray.opacity(0.12)))
                        .overlay(Rectangle().fill(Color.secondary).frame(height: 1), alignment: .bottom)
                        .accessibilityLabel("Flower Name")
                }
                    .padding(.top, 16)
                    .padding(.bottom, 16)
                    .frame(maxWidth: .infinity, alignment: .topLeading)
                    .frame(maxWidth: .infinity, alignment: .center)
                VStack(alignment: .leading, spacing: 0) {
                    TextField("Flower Description", text: $add_flower_description)
                        .frame(maxWidth: .infinity)
                        .padding(12)
                        .frame(minHeight: 62)
                        .background(RoundedRectangle(cornerRadius: 4).fill(Color.gray.opacity(0.12)))
                        .overlay(Rectangle().fill(Color.secondary).frame(height: 1), alignment: .bottom)
                        .accessibilityLabel("Flower Description")
                }
                    .padding(.top, 16)
                    .padding(.bottom, 16)
                    .frame(maxWidth: .infinity, alignment: .topLeading)
                    .frame(maxWidth: .infinity, alignment: .center)
                Button(action: { }) {
                    Text("Done")
                        .textCase(.uppercase)
                }
                    .buttonStyle(.bordered)
                    .frame(width: 240)
                    .frame(maxWidth: .infinity, alignment: .center)
            }
                .padding(.leading, 16)
                .padding(.trailing, 16)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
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
}
