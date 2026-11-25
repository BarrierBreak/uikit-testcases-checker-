import UIKit

/// MODAL KEYBOARD — Pass tier.
///
/// Elements covered (1) — none is a defect:
///   1. Delete draft? — Save and Close buttons  → BB40245 Pass (family modalKeyboard); nothing in family modal
final class AccessibleModalKeyboardPassViewController: NewRuleScreen {

    override var screenTitle: String { "Modal Keyboard (Pass)" }

    override func build() {
        modalDialog("Delete draft?", message: "This cannot be undone.", buttons: ["Save", "Close"], tag: 0)
    }
}
