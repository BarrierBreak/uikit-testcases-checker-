import UIKit

/// MODAL KEYBOARD — Partial tier.
///
/// Elements covered (2):
///   1. Delete draft? — Save and Close buttons                → BB40245 Pass (family modalKeyboard)
///   2. Notice        — text only, nothing a keyboard can focus → BB40244 Fail and BB40115 Fail (family modal)
final class AccessibleModalKeyboardPartialViewController: NewRuleScreen {

    override var screenTitle: String { "Modal Keyboard (Partial)" }

    override func build() {
        modalDialog("Delete draft?", message: "This cannot be undone.", buttons: ["Save", "Close"], tag: 0)
        modalDialog("Notice", message: "Your draft was shared.", buttons: [], tag: 1)
    }
}
