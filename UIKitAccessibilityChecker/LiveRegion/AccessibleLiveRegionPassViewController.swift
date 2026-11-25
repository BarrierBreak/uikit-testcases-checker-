import UIKit

/// LIVE REGION — Pass tier.
///
/// Elements covered (3) — none is a defect:
///   1. "Profile saved"   — .updatesFrequently    → BB40104 Pass (family liveRegion)
///   2. "Upload complete" — .updatesFrequently    → BB40104 Pass
///   3. "Account overview" — ordinary text        → no row (not a status message)
final class AccessibleLiveRegionPassViewController: NewRuleScreen {

    override var screenTitle: String { "Live Region (Pass)" }

    override func build() {
        plainLabel("Account overview", tag: 0)
        statusLabel("Profile saved", live: true, tag: 1)
        statusLabel("Upload complete", live: true, tag: 2)
    }
}
