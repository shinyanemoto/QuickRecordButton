import Cocoa
import ApplicationServices

class AppDelegate: NSObject, NSApplicationDelegate {
    var statusItem: NSStatusItem?

    func applicationDidFinishLaunching(_ notification: Notification) {
        // Create the status item in the menu bar
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        
        if let button = statusItem?.button {
            // Using a simple system symbol or text
            if #available(macOS 11.0, *) {
                button.image = NSImage(systemSymbolName: "record.circle", accessibilityDescription: "Record")
            } else {
                button.title = "Rec"
            }
            button.action = #selector(statusBarButtonClicked(_:))
            button.target = self
        }
    }

    @objc func statusBarButtonClicked(_ sender: Any?) {
        if checkAccessibilityPermissions() {
            triggerScreenRecordingShortcut()
        } else {
            showAccessibilityAlert()
        }
    }

    func checkAccessibilityPermissions() -> Bool {
        let options = [kAXTrustedCheckOptionPrompt.takeUnretainedValue() as String: true]
        return AXIsProcessTrustedWithOptions(options as CFDictionary)
    }

    func showAccessibilityAlert() {
        let alert = NSAlert()
        alert.messageText = "アクセシビリティ権限が必要です"
        alert.informativeText = "画面収録UIを呼び出すためのショートカット(⌘⇧5)を送信するには、「システム設定 > プライバシーとセキュリティ > アクセシビリティ」でこのアプリを許可してください。"
        alert.alertStyle = .warning
        alert.addButton(withTitle: "システム設定を開く")
        alert.addButton(withTitle: "キャンセル")
        
        let response = alert.runModal()
        if response == .alertFirstButtonReturn {
            if let url = URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility") {
                NSWorkspace.shared.open(url)
            }
        }
    }

    func triggerScreenRecordingShortcut() {
        // Key codes for Command + Shift + 5
        // CMD: 0x37 (55), Shift: 0x38 (56), 5: 0x17 (23)
        let fiveKey: CGKeyCode = 0x17
        
        let src = CGEventSource(stateID: .hidSystemState)
        
        let flags: CGEventFlags = [.maskCommand, .maskShift]
        
        guard let keyDown = CGEvent(keyboardEventSource: src, virtualKey: fiveKey, keyDown: true) else { return }
        keyDown.flags = flags
        
        guard let keyUp = CGEvent(keyboardEventSource: src, virtualKey: fiveKey, keyDown: false) else { return }
        keyUp.flags = flags
        
        keyDown.post(tap: .cghidEventTap)
        keyUp.post(tap: .cghidEventTap)
    }
}
