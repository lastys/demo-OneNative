// OneNative remaining-issues 317: the space SwiftUI's HStack and VStack put between two views by themselves.
import SwiftUI
import UIKit

final class Log { static var gaps: [CGFloat] = [] }

struct Gap: Layout {
    let axis: Axis
    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        if subviews.count == 2 { Log.gaps.append(subviews[0].spacing.distance(to: subviews[1].spacing, along: axis)) } else { Log.gaps.append(-CGFloat(subviews.count)) }
        return CGSize(width: 10, height: 10)
    }
    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {}
}

struct Wrapped: View { var body: some View { Text("ab") } }
struct WrappedStack: View { var body: some View { VStack { Text("ab"); Image(systemName: "star") } } }

let views: [(String, AnyView)] = [
    ("text", AnyView(Text("ab"))), ("title", AnyView(Text("ab").font(.largeTitle))), ("caption", AnyView(Text("ab").font(.caption))),
    ("size40", AnyView(Text("ab").font(.system(size: 40)))), ("bold", AnyView(Text("ab").bold())), ("textColor", AnyView(Text("ab").foregroundColor(.red))),
    ("textPad", AnyView(Text("ab").padding())), ("textPadH", AnyView(Text("ab").padding(.horizontal, 4))), ("textBg", AnyView(Text("ab").background(Color.red))), ("textFrame", AnyView(Text("ab").frame(width: 100))),
    ("textWide", AnyView(Text("ab").frame(maxWidth: .infinity, alignment: .leading))), ("textFrameH", AnyView(Text("ab").frame(height: 50))), ("textClip", AnyView(Text("ab").clipShape(Capsule()))), ("textOverlay", AnyView(Text("ab").overlay(Color.red))),
    ("wrapped", AnyView(Wrapped())), ("wrappedStack", AnyView(WrappedStack())),
    ("symbol", AnyView(Image(systemName: "star"))), ("symbolFrame", AnyView(Image(systemName: "star").resizable().frame(width: 20, height: 20))),
    ("image", AnyView(Image(uiImage: UIGraphicsImageRenderer(size: CGSize(width: 9, height: 9)).image { _ in }))), ("label", AnyView(Label("ab", systemImage: "star"))),
    ("color", AnyView(Color.red)), ("colorFrame", AnyView(Color.red.frame(width: 20, height: 20))), ("shape", AnyView(Circle().frame(width: 20, height: 20))),
    ("spacer", AnyView(Spacer())), ("spacer0", AnyView(Spacer(minLength: 0))), ("spacerFrameH", AnyView(Spacer().frame(height: 20))), ("spacerFrameW", AnyView(Spacer().frame(width: 20))),
    ("divider", AnyView(Divider())), ("empty", AnyView(Color.clear.frame(width: 0, height: 0))),
    ("button", AnyView(Button("ab") {})), ("buttonPlain", AnyView(Button("ab") {}.buttonStyle(.plain))), ("buttonProminent", AnyView(Button("ab") {}.buttonStyle(.borderedProminent))), ("buttonSymbol", AnyView(Button {} label: { Image(systemName: "star") })),
    ("link", AnyView(NavigationLink(destination: Text("x")) { Text("ab") })),
    ("field", AnyView(TextField("a", text: .constant("")))), ("fieldRounded", AnyView(TextField("a", text: .constant("")).textFieldStyle(.roundedBorder))), ("secure", AnyView(SecureField("a", text: .constant("")))), ("editor", AnyView(TextEditor(text: .constant("")).frame(height: 50))),
    ("toggle", AnyView(Toggle("a", isOn: .constant(true)))), ("toggleBare", AnyView(Toggle("", isOn: .constant(true)).labelsHidden())), ("slider", AnyView(Slider(value: .constant(0.5)))), ("stepper", AnyView(Stepper("a", value: .constant(1)))),
    ("picker", AnyView(Picker("a", selection: .constant(1)) { Text("1").tag(1) })), ("segmented", AnyView(Picker("a", selection: .constant(1)) { Text("1").tag(1) }.pickerStyle(.segmented))),
    ("progress", AnyView(ProgressView())), ("progressBar", AnyView(ProgressView(value: 0.5))),
    ("hstack", AnyView(HStack { Text("ab"); Text("c") })), ("vstack", AnyView(VStack { Text("ab"); Text("c") })), ("vstackSymbols", AnyView(VStack { Image(systemName: "star"); Image(systemName: "star") })), ("hstackSymbols", AnyView(HStack { Image(systemName: "star"); Image(systemName: "star") })),
    ("hstackPad", AnyView(HStack { Text("ab"); Text("c") }.padding())), ("zstack", AnyView(ZStack { Color.red; Text("ab") }.frame(height: 40))), ("zstackText", AnyView(ZStack { Text("ab") })),
    ("scroll", AnyView(ScrollView { Text("ab") })), ("list", AnyView(List { Text("ab") })), ("lazyv", AnyView(LazyVStack { Text("ab") })), ("lazygrid", AnyView(LazyVGrid(columns: [GridItem()]) { Text("ab") })), ("groupbox", AnyView(GroupBox { Text("ab") })),
    ("geometry", AnyView(GeometryReader { _ in Text("ab") })),
]

@MainActor func gap<A: View, B: View>(_ axis: Axis, _ a: A, _ b: B) -> CGFloat {
    Log.gaps = []
    let host = UIHostingController(rootView: Gap(axis: axis) { a; b })
    _ = host.sizeThatFits(in: CGSize(width: 390, height: 800))
    return Log.gaps.last ?? .nan
}
@MainActor func size<V: View>(_ v: V) -> CGSize { UIHostingController(rootView: v).sizeThatFits(in: CGSize(width: 390, height: 800)) }
func f(_ x: CGFloat) -> String { String(format: "%.2f", x) }

@MainActor func measure() {
    print("BEGIN317 \(UIDevice.current.systemVersion)")
    for (axis, name) in [(Axis.horizontal, "H"), (Axis.vertical, "V")] {
        print("\(name)\t-\t" + views.map(\.0).joined(separator: "\t"))
        for (a, va) in views { print("\(name)\t\(a)\t" + views.map { f(gap(axis, va, $0.1)) }.joined(separator: "\t")) }
    }
    print("plain H text text", f(gap(.horizontal, Text("ab"), Text("ab"))), "V", f(gap(.vertical, Text("ab"), Text("ab"))), "V symbol", f(gap(.vertical, Image(systemName: "star"), Image(systemName: "star"))))
    print("stack V text", size(VStack { Text("a"); Text("b") }), "0:", size(VStack(spacing: 0) { Text("a"); Text("b") }))
    print("stack H text", size(HStack { Text("a"); Text("b") }), "0:", size(HStack(spacing: 0) { Text("a"); Text("b") }))
    print("stack V color", size(VStack { Color.red.frame(width: 9, height: 9); Color.red.frame(width: 9, height: 9) }))
    print("stack H text spacer text", size(HStack { Text("a"); Spacer(); Text("b") }.fixedSize()), "spacer min0:", size(HStack { Text("a"); Spacer(minLength: 0); Text("b") }.fixedSize()))
    print("stack V text spacer20 text", size(VStack { Text("a"); Spacer().frame(height: 20); Text("b") }.fixedSize()))
    for s in [10, 14, 17, 20, 28, 34, 40, 60] as [CGFloat] {
        let t = Text("a").font(.system(size: s)); let c = Color.red.frame(width: 9, height: 9)
        print("font \(s) VV", f(gap(.vertical, t, t)), "text-color", f(gap(.vertical, t, c)), "color-text", f(gap(.vertical, c, t)), "height", f(size(t).height), "lineHeight", f(UIFont.systemFont(ofSize: s).lineHeight), "body-t", f(gap(.vertical, Text("a"), t)), "t-body", f(gap(.vertical, t, Text("a"))))
    }
    print("END317")
}

class Delegate: UIResponder, UIApplicationDelegate {
    func application(_ application: UIApplication, didFinishLaunchingWithOptions options: [UIApplication.LaunchOptionsKey: Any]? = nil) -> Bool {
        setvbuf(stdout, nil, _IONBF, 0)
        DispatchQueue.main.async { measure(); exit(0) }
        return true
    }
}
@main struct ProbeApp: App { @UIApplicationDelegateAdaptor(Delegate.self) var delegate; var body: some Scene { WindowGroup { Text("probe") } } }
