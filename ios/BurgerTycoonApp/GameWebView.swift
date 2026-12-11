import SwiftUI
import WebKit

/// 同梱したゲーム本体（game/index.html）を表示する WebView。
/// セーブデータは localStorage に保存され、既定の永続データストアで保持される。
/// 画面タップ時に軽い触覚フィードバックを返すブリッジを持つ。
struct GameWebView: UIViewRepresentable {
    func makeCoordinator() -> Coordinator { Coordinator() }

    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.websiteDataStore = .default()
        let controller = WKUserContentController()
        let script = WKUserScript(
            source: "document.addEventListener('click',function(){try{window.webkit.messageHandlers.haptics.postMessage(1);}catch(e){}},true);",
            injectionTime: .atDocumentEnd,
            forMainFrameOnly: true
        )
        controller.addUserScript(script)
        controller.add(context.coordinator, name: "haptics")
        config.userContentController = controller

        let webView = WKWebView(frame: .zero, configuration: config)
        webView.scrollView.bounces = false
        webView.backgroundColor = UIColor(red: 1.0, green: 0.969, blue: 0.925, alpha: 1.0)
        if let url = Bundle.main.url(forResource: "index", withExtension: "html", subdirectory: "game") {
            webView.loadFileURL(url, allowingReadAccessTo: url.deletingLastPathComponent())
        }
        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}

    final class Coordinator: NSObject, WKScriptMessageHandler {
        private let feedback = UIImpactFeedbackGenerator(style: .light)

        func userContentController(_ userContentController: WKUserContentController, didReceive message: WKScriptMessage) {
            if message.name == "haptics" {
                feedback.impactOccurred()
            }
        }
    }
}
