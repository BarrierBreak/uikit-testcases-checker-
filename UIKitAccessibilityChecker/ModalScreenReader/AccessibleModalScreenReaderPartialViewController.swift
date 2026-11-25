import UIKit

/// MODAL SCREEN READER — Partial tier.
///
/// Elements covered (2):
///   1. Delete draft? — Save and Close buttons          → BB40116 Pass (family modalScreenReader)
///   2. Share draft?  — Save only, no Close, no escape  → BB40115 Fail (family modal)
final class AccessibleModalScreenReaderPartialViewController: NewRuleScreen {

    override var screenTitle: String { "Modal Screen Reader (Partial)" }

    override func build() {
        modalDialog("Delete draft?", message: "This cannot be undone.", buttons: ["Save", "Close"], tag: 0)
        modalDialog("Share draft?", message: "Anyone with the link can read it.", buttons: ["Save"], tag: 1)
    }
}
