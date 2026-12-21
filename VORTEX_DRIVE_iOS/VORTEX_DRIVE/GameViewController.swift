import UIKit
import WebKit

final class GameViewController: UIViewController {
    private var webView: WKWebView!

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .black

        let configuration = WKWebViewConfiguration()
        configuration.allowsInlineMediaPlayback = true
        webView = WKWebView(frame: .zero, configuration: configuration)
        webView.isOpaque = false
        webView.backgroundColor = .black
        webView.scrollView.contentInsetAdjustmentBehavior = .never
        webView.scrollView.bounces = false
        webView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(webView)

        NSLayoutConstraint.activate([
            webView.topAnchor.constraint(equalTo: view.topAnchor),
            webView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            webView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            webView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])

        loadBundledGame()
    }

    private func loadBundledGame() {
        guard let folder = Bundle.main.resourceURL?.appendingPathComponent("HTML_PARTS", isDirectory: true),
              let files = try? FileManager.default.contentsOfDirectory(at: folder, includingPropertiesForKeys: nil)
                .filter({ $0.pathExtension == "txt" })
                .sorted(by: { $0.lastPathComponent < $1.lastPathComponent }) else {
            showLoadError("Не удалось найти файлы игры.")
            return
        }

        var html = ""
        for file in files {
            guard let piece = try? String(contentsOf: file, encoding: .utf8) else {
                showLoadError("Не удалось прочитать файл игры: \(file.lastPathComponent)")
                return
            }
            html += piece
        }

        guard html.contains("<html") || html.contains("<!DOCTYPE html") else {
            showLoadError("Файлы игры неполные или повреждены.")
            return
        }
        webView.loadHTMLString(html, baseURL: folder)
    }

    private func showLoadError(_ message: String) {
        let html = "<html><body style='background:#080b12;color:white;font:18px -apple-system;padding:32px'>\(message)</body></html>"
        webView.loadHTMLString(html, baseURL: nil)
    }
}