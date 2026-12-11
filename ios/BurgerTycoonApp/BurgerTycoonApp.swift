import SwiftUI
import UserNotifications

@main
struct BurgerTycoonApp: App {
    @Environment(\.scenePhase) private var scenePhase

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .onChange(of: scenePhase) { _, phase in
            if phase == .background {
                IdleNotification.schedule()
            } else if phase == .active {
                IdleNotification.cancel()
            }
        }
    }
}

/// 放置中に利益がたまった頃合いを知らせるローカル通知（外部通信なし）。
enum IdleNotification {
    static func requestAuthorizationIfNeeded() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound]) { _, _ in }
    }

    static func schedule() {
        let center = UNUserNotificationCenter.current()
        center.removePendingNotificationRequests(withIdentifiers: ["idle-profit"])
        let content = UNMutableNotificationContent()
        content.title = "バーガータイクーン"
        content.body = "お店は今日も営業中。たまった利益を受け取りにいこう。"
        content.sound = .default
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 4 * 3600, repeats: false)
        center.add(UNNotificationRequest(identifier: "idle-profit", content: content, trigger: trigger))
    }

    static func cancel() {
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: ["idle-profit"])
    }
}
