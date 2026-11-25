import UIKit

/// MODAL SCREEN READER — Pass tier.
///
/// Elements covered (2) — none is a defect:
///   1. Delete draft? — Save and Close buttons                 → BB40116 Pass (family modalScreenReader)
///   2. Share draft?  — Save only, but handles the escape gesture → BB40116 Pass
final class AccessibleModalScreenReaderPassViewController: NewRuleScreen {

    override var screenTitle: String { "Modal Screen Reader (Pass)" }

    override func build() {
        modalDialog("Delete draft?", message: "This cannot be undone.", buttons: ["Save", "Close"], tag: 0)
        modalDialog("Share draft?", message: "Anyone with the link can read it.", buttons: ["Save"], escape: true, tag: 1)
    }
}
