import SwiftUI

@main
struct OsakaShareApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    @StateObject private var model = WebViewModel()

    var body: some View {
        ZStack {
            WebContainerView(model: model)
                .ignoresSafeArea(.container, edges: [.top, .bottom])

            if model.isLoading && !model.hasLoadedOnce {
                VStack(spacing: 12) {
                    ProgressView()
                        .scaleEffect(1.2)
                    Text("正在连接 OsakaShare...")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .padding(22)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
            }

            if let err = model.errorMessage {
                VStack(spacing: 14) {
                    Image(systemName: "wifi.exclamationmark")
                        .font(.system(size: 38))
                        .foregroundColor(.secondary)
                    Text("无法加载 OsakaShare")
                        .font(.headline)
                    Text(err)
                        .font(.footnote)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 12)
                    Button("重新加载") {
                        model.reload()
                    }
                    .buttonStyle(.borderedProminent)
                }
                .padding(24)
                .frame(maxWidth: 320)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 18))
            }
        }
        .background(Color(uiColor: .systemGroupedBackground).ignoresSafeArea())
    }
}
