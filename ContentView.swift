import SwiftUI
import SafariServices

struct ContentView: View {
    @State private var enabled = false
    var body: some View {
        VStack(spacing: 16) {
            Text("🍑 PeachAdBlock").font(.largeTitle).bold()
            Text(enabled ? "已开启，去 Safari 逛逛吧" : "未开启：设置 → Safari → 扩展 → 打开 PeachAdBlock")
                .multilineTextAlignment(.center)
            Button("刷新状态") { check() }
        }.padding().onAppear { check() }
    }
    func check() {
        SFContentBlockerManager.getStateOfContentBlocker(withIdentifier: "com.cameron.peachadblock.extension") { state, _ in
            DispatchQueue.main.async { enabled = state?.isEnabled ?? false }
        }
    }
}
