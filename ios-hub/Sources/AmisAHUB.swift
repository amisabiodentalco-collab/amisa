import SwiftUI
import WebKit
import SafariServices

@main struct AmisAHUBApp: App {
    var body: some Scene { WindowGroup { HubView() } }
}

final class HubBrowser: ObservableObject {
    let webView = WKWebView(frame: .zero, configuration: WKWebViewConfiguration())
    let home = URL(string: "https://amisa-dental-connect.base44.app/")!
    init() { webView.load(URLRequest(url: home)) }
    func open(_ path: String) {
        if let url = URL(string: path, relativeTo: home)?.absoluteURL {
            webView.load(URLRequest(url: url))
        }
    }
}

struct HubView: View {
    @StateObject private var browser = HubBrowser()
    @State private var showInfo = false
    var body: some View {
        NavigationStack {
            HubWebView(browser: browser)
                .navigationTitle("AmisA HUB")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItemGroup(placement: .bottomBar) {
                        Button { browser.webView.goBack() } label: { Label("Back", systemImage: "chevron.left") }
                        Spacer()
                        Button { browser.open("/") } label: { Label("Home", systemImage: "house") }
                        Spacer()
                        Button { browser.webView.reload() } label: { Label("Reload", systemImage: "arrow.clockwise") }
                        Spacer()
                        Button { showInfo = true } label: { Label("Information", systemImage: "info.circle") }
                    }
                }
                .sheet(isPresented: $showInfo) {
                    NavigationStack {
                        List {
                            Section("AmisA HUB") {
                                Text("Professional dental laboratory coordination, digital workflows and education. Not a dental clinic.")
                            }
                            Section("Legal") {
                                ForEach([("Terms of Use", "/legal/terms-of-use"), ("Privacy Policy", "/legal/privacy-policy"), ("Account Deletion", "/legal/account-deletion-retention")], id: \.0) { item in
                                    Button(item.0) { browser.open(item.1); showInfo = false }
                                }
                            }
                            Section("Support") {
                                Link("Company website", destination: URL(string: "https://www.amisabc.com")!)
                            }
                        }.navigationTitle("Information").toolbar {
                            ToolbarItem(placement: .confirmationAction) { Button("Done") { showInfo = false } }
                        }
                    }
                }
        }
    }
}

struct HubWebView: UIViewRepresentable {
    @ObservedObject var browser: HubBrowser
    func makeUIView(context: Context) -> WKWebView { browser.webView }
    func updateUIView(_ uiView: WKWebView, context: Context) {}
}
