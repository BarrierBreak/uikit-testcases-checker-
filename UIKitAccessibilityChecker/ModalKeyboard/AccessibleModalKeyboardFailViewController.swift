import UIKit

/// MODAL KEYBOARD — Fail tier.
///
/// Elements covered (1) — a defect:
///   1. Notice — text only, nothing a keyboard can focus → BB40244 Fail and BB40115 Fail (family modal); nothing in modalKeyboard
final class AccessibleModalKeyboardFailViewController: NewRuleScreen {

    override var screenTitle: String { "Modal Keyboard (Fail)" }

    override func build() {
        modalDialog("Notice", message: "Your draft was shared.", buttons: [], tag: 0)
    }
}
