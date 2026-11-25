import UIKit

/// LIVE REGION — Fail tier.
///
/// Elements covered (3):
///   1. "Upload failed"    — no live-region trait  → BB40103 Fail (family liveRegion)
///   2. "Changes saved"    — no live-region trait  → BB40103 Fail
///   3. "Account overview" — ordinary text         → no row (not a status message)
final class AccessibleLiveRegionFailViewController: NewRuleScreen {

    override var screenTitle: String { "Live Region (Fail)" }

    override func build() {
        plainLabel("Account overview", tag: 0)
        statusLabel("Upload failed", live: false, tag: 1)
        statusLabel("Changes saved", live: false, tag: 2)
    }
}
