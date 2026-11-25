import UIKit

/// MODAL SCREEN READER — Fail tier.
///
/// Elements covered (1) — a defect:
///   1. Share draft? — Save only, no Close, no escape  → BB40115 Fail (family modal); nothing in modalScreenReader
final class AccessibleModalScreenReaderFailViewController: NewRuleScreen {

    override var screenTitle: String { "Modal Screen Reader (Fail)" }

    override func build() {
        modalDialog("Share draft?", message: "Anyone with the link can read it.", buttons: ["Save"], tag: 0)
    }
}
