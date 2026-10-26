// pi-notify: post a macOS notification under the "pi" app (with pi's logo as icon).
// Usage: pi-notify <title> [subtitle] [body]
import Foundation
import UserNotifications

let args = CommandLine.arguments.dropFirst()
guard let title = args.first else { exit(0) }  // launched without text (e.g. a click): nothing to do
let subtitle = args.dropFirst().first ?? ""
let body = args.dropFirst(2).first ?? ""

let center = UNUserNotificationCenter.current()
let done = DispatchSemaphore(value: 0)
var failed = false

center.requestAuthorization(options: [.alert, .sound]) { granted, error in
    guard granted else {
        FileHandle.standardError.write("pi-notify: notifications not allowed (\(error?.localizedDescription ?? "denied"))\n".data(using: .utf8)!)
        failed = true
        done.signal()
        return
    }
    let content = UNMutableNotificationContent()
    content.title = title
    content.subtitle = subtitle
    content.body = body
    content.sound = UNNotificationSound(named: UNNotificationSoundName("Glass.aiff"))
    let request = UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: nil)
    center.add(request) { error in
        if let error { FileHandle.standardError.write("pi-notify: \(error.localizedDescription)\n".data(using: .utf8)!); failed = true }
        done.signal()
    }
}
// The first run waits for you to click "Allow"; later runs return at once.
_ = done.wait(timeout: .now() + 120)
exit(failed ? 1 : 0)
