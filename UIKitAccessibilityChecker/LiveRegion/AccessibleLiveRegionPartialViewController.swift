import UIKit

/// LIVE REGION — Partial tier.
///
/// Elements covered (3):
///   1. "Profile saved"    — .updatesFrequently    → BB40104 Pass (family liveRegion)
///   2. "Upload failed"    — no live-region trait  → BB40103 Fail
///   3. "Account overview" — ordinary text         → no row (not a status message)
final class AccessibleLiveRegionPartialViewController: NewRuleScreen {

    override var screenTitle: String { "Live Region (Partial)" }

    override func build() {
        plainLabel("Account overview", tag: 0)
        statusLabel("Profile saved", live: true, tag: 1)
        statusLabel("Upload failed", live: false, tag: 2)
    }
}
