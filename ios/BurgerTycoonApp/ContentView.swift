import SwiftUI

struct ContentView: View {
    var body: some View {
        GameWebView()
            .ignoresSafeArea()
            .onAppear { IdleNotification.requestAuthorizationIfNeeded() }
    }
}
