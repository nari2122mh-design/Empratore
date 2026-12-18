import SwiftUI
import WebKit

struct WebContentView: View {
    var body: some View {
        LocalWebView().ignoresSafeArea()
    }
}

/// يعرض نفس صفحة HTML الأصلية (محرر عظام UMA) من داخل التطبيق، بدون حاجة للإنترنت.
struct LocalWebView: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView {
        let webView = WKWebView(frame: .zero)
        webView.scrollView.bounces = false
        guard let url = Bundle.main.url(forResource: "index", withExtension: "html") else {
            return webView
        }
        webView.loadFileURL(url, allowingReadAccessTo: url.deletingLastPathComponent())
        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}
}
