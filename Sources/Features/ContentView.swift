import SwiftUI
import WebKit

struct ContentView: View {
    @AppStorage("BossBattleSimulatorGameURL") private var savedURL = ""
    @State private var showSettings = false

    private var gameURL: URL? {
        let trimmed = savedURL.trimmingCharacters(in: .whitespacesAndNewlines)
        guard let url = URL(string: trimmed),
              url.scheme?.lowercased() == "https",
              url.host != nil else {
            return nil
        }
        return url
    }

    var body: some View {
        Group {
            if let gameURL {
                ZStack(alignment: .topLeading) {
                    GameWebView(url: gameURL)
                        .ignoresSafeArea()

                    Button {
                        showSettings = true
                    } label: {
                        Image(systemName: "gearshape.fill")
                            .font(.caption)
                            .foregroundStyle(.white.opacity(0.65))
                            .padding(8)
                            .background(.black.opacity(0.25), in: Circle())
                    }
                    .padding(.leading, 8)
                    .padding(.top, 8)
                }
                .sheet(isPresented: $showSettings) {
                    GameURLSettings(savedURL: $savedURL)
                        .presentationDetents([.medium])
                }
            } else {
                GameURLSettings(savedURL: $savedURL)
            }
        }
    }
}

private struct GameURLSettings: View {
    @Binding var savedURL: String
    @State private var draftURL = ""
    @State private var errorMessage: String?

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 16) {
                Text("Boss Battle Simulator")
                    .font(.title.bold())

                Text("Enter the HTTPS URL of your hosted Unity WebGL build. The game’s persistent top-right JS button toggles joystick movement.")
                    .foregroundStyle(.secondary)

                TextField("https://example.com/BossBattleSimulator/", text: $draftURL)
                    .textFieldStyle(.roundedBorder)
                    .keyboardType(.URL)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .onAppear { draftURL = savedURL }

                if let errorMessage {
                    Text(errorMessage)
                        .font(.callout)
                        .foregroundStyle(.red)
                }

                Button("Load Game") {
                    let trimmed = draftURL.trimmingCharacters(in: .whitespacesAndNewlines)
                    guard let url = URL(string: trimmed),
                          url.scheme?.lowercased() == "https",
                          url.host != nil else {
                        errorMessage = "Enter a valid HTTPS Unity WebGL URL."
                        return
                    }
                    savedURL = trimmed
                    errorMessage = nil
                }
                .buttonStyle(.borderedProminent)

                Spacer()
            }
            .padding()
            .navigationTitle("Game URL")
        }
    }
}

private struct GameWebView: UIViewRepresentable {
    let url: URL

    final class Coordinator {
        var lastRequestedURL: URL?
    }

    func makeCoordinator() -> Coordinator {
        Coordinator()
    }

    func makeUIView(context: Context) -> WKWebView {
        let configuration = WKWebViewConfiguration()
        configuration.allowsInlineMediaPlayback = true
        configuration.preferences.javaScriptEnabled = true

        let webView = WKWebView(frame: .zero, configuration: configuration)
        webView.allowsBackForwardNavigationGestures = false
        webView.scrollView.isScrollEnabled = false
        webView.scrollView.bounces = false
        webView.isOpaque = false
        webView.backgroundColor = .black
        webView.scrollView.backgroundColor = .black
        return webView
    }

    func updateUIView(_ webView: WKWebView, context: Context) {
        guard context.coordinator.lastRequestedURL != url else { return }
        context.coordinator.lastRequestedURL = url
        webView.load(URLRequest(url: url))
    }
}

#Preview {
    ContentView()
}
