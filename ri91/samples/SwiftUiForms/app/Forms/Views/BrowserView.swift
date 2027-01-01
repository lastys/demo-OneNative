import SwiftUI
import WebKit

struct Browser: UIViewRepresentable {
    let url: URL
    @Binding var isLoading: Bool
    @Binding var title: String

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    func makeUIView(context: Context) -> WKWebView {
        let webView = WKWebView()
        webView.navigationDelegate = context.coordinator
        webView.load(URLRequest(url: url))
        return webView
    }

    func updateUIView(_ webView: WKWebView, context: Context) {}

    class Coordinator: NSObject, WKNavigationDelegate {
        var parent: Browser

        init(_ parent: Browser) {
            self.parent = parent
        }

        func webView(_ webView: WKWebView, didStartProvisionalNavigation navigation: WKNavigation!) {
            parent.isLoading = true
        }

        func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
            parent.isLoading = false
            parent.title = webView.title ?? ""
        }

        func webView(_ webView: WKWebView, decidePolicyFor navigationAction: WKNavigationAction, decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
            if let host = navigationAction.request.url?.host, host.contains("example.org") {
                decisionHandler(.cancel)
                return
            }
            decisionHandler(.allow)
        }
    }
}

struct Page: UIViewRepresentable {
    let url: URL
    @Binding var title: String
    var onLoad: (String) -> Void

    func makeCoordinator() -> PageEvents {
        PageEvents(title: $title, onLoad: onLoad)
    }

    func makeUIView(context: Context) -> WKWebView {
        let webView = WKWebView()
        webView.navigationDelegate = context.coordinator
        webView.uiDelegate = context.coordinator
        webView.load(URLRequest(url: url))
        return webView
    }

    func updateUIView(_ webView: WKWebView, context: Context) {}

    final class PageEvents: NSObject, WKNavigationDelegate, WKUIDelegate {
        @Binding var title: String
        private let onLoad: (String) -> Void

        init(title: Binding<String>, onLoad: @escaping (String) -> Void) {
            _title = title
            self.onLoad = onLoad
        }

        func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
            onLoad(webView.title ?? "")
        }

        func webView(_ webView: WKWebView, didReceive challenge: URLAuthenticationChallenge, completionHandler: @escaping (URLSession.AuthChallengeDisposition, URLCredential?) -> Void) {
            guard challenge.protectionSpace.authenticationMethod == NSURLAuthenticationMethodHTTPBasic else {
                completionHandler(.performDefaultHandling, nil)
                return
            }
            completionHandler(.useCredential, URLCredential(user: "ada", password: "pw", persistence: .forSession))
        }

        func webView(_ webView: WKWebView, runJavaScriptAlertPanelWithMessage message: String, initiatedByFrame frame: WKFrameInfo, completionHandler: @escaping () -> Void) {
            title = message
            completionHandler()
        }
    }
}

struct BrowserView: View {
    @State private var isLoading = false
    @State private var title = ""

    var body: some View {
        VStack {
            Text(isLoading ? "Loading" : title)
            Browser(url: URL(string: "https://example.com")!, isLoading: $isLoading, title: $title)
            Page(url: URL(string: "https://example.org")!, title: $title) { loaded in
                print(loaded)
            }
            Button("Clear") { title = "" }
        }
    }
}
