import SwiftUI
import WebKit

/// 醍醐骑自行车 iOS 版: a thin WKWebView shell around the single-file
/// web game (index.html bundled as a resource, copied from ../../index.html).
/// Runs fully offline; login state and best score persist in WKWebView storage.
struct ContentView: View {
    var body: some View {
        GameWebView()
            .ignoresSafeArea()
            .statusBarHidden(true)
    }
}

struct GameWebView: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.allowsInlineMediaPlayback = true
        let webView = WKWebView(frame: .zero, configuration: config)
        webView.scrollView.isScrollEnabled = false
        webView.scrollView.bounces = false
        if let url = Bundle.main.url(forResource: "index", withExtension: "html") {
            webView.loadFileURL(url, allowingReadAccessTo: url.deletingLastPathComponent())
        }
        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}
}
