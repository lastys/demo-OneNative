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
    for (axis, name) in [(Axis, String)]() {
        print("\(name)\t-\t" + views.map(\.0).joined(separator: "\t"))
        for (a, va) in views { print("\(name)\t\(a)\t" + views.map { f(gap(axis, va, $0.1)) }.joined(separator: "\t")) }
    }
    let box = Color.red.frame(width: 9, height: 9)
    print("lazyV boxes", size(LazyVStack { Color.red.frame(width: 9, height: 9); Color.red.frame(width: 9, height: 9) }), "texts", size(LazyVStack { Text("a"); Text("b") }), "one text", size(Text("a")))
    print("lazyH boxes", size(LazyHStack { Color.red.frame(width: 9, height: 9); Color.red.frame(width: 9, height: 9) }))
    print("gridV boxes", size(LazyVGrid(columns: [GridItem()]) { Color.red.frame(width: 9, height: 9); Color.red.frame(width: 9, height: 9) }), "texts", size(LazyVGrid(columns: [GridItem()]) { Text("a"); Text("b") }))
    let more: [(String, AnyView)] = [
        ("h text+box", AnyView(HStack { Text("a"); Color.red.frame(width: 9, height: 9) })), ("h text+symbol", AnyView(HStack { Text("a"); Image(systemName: "star") })), ("h text+tallbox", AnyView(HStack { Text("a"); Color.red.frame(width: 60, height: 60) })),
        ("h text+spacer", AnyView(HStack { Text("a"); Spacer() })), ("v box,text", AnyView(VStack { Color.red.frame(width: 9, height: 9); Text("a") })), ("v text,box", AnyView(VStack { Text("a"); Color.red.frame(width: 9, height: 9) })),
        ("z text+box", AnyView(ZStack { Color.red.frame(width: 9, height: 9); Text("a") })), ("menu", AnyView(Menu("a") { Button("b") {} })), ("button hstack", AnyView(Button {} label: { HStack { Image(systemName: "star"); Text("a") } })),
        ("button box", AnyView(Button {} label: { Color.red.frame(width: 9, height: 9) })), ("text padTop0", AnyView(Text("a").padding(.top, 0))), ("text minHeight", AnyView(Text("a").frame(minHeight: 40))), ("text scale", AnyView(Text("a").offset(y: 3).opacity(0.5))),
        ("group", AnyView(Group { Text("a") })), ("foreach", AnyView(VStack { ForEach(0..<2) { _ in Text("a") } })), ("bordered", AnyView(Button("a") {}.buttonStyle(.bordered))), ("spacerV", AnyView(VStack { Spacer(); Text("a") })), ("symbol resizable", AnyView(Image(systemName: "star").resizable())),
    ]
    for (n, v) in more { print("more \(n)\ttext>x", f(gap(.vertical, Text("a"), v)), "x>text", f(gap(.vertical, v, Text("a"))), "box>x", f(gap(.vertical, box, v)), "x>box", f(gap(.vertical, v, box)), "H", f(gap(.horizontal, v, v))) }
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
