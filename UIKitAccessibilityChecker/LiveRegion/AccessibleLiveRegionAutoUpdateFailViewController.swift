import UIKit

/// LIVE REGION — auto-updating status, Fail tier (UIKit).
///
///   "Upload status" label — updates AUTOMATICALLY every few seconds (no user action), has NO
///   live-region trait (.updatesFrequently) and posts NO VoiceOver announcement when it changes.
///   → BB40103 Fail (family liveRegion)
///
/// How to test: turn on VoiceOver and open the screen. The label keeps changing ("Uploading… 25%",
/// … "Upload complete") but VoiceOver says nothing.
final class AccessibleLiveRegionAutoUpdateFailViewController: UIViewController {

    private let updateInterval: TimeInterval = 4
    private let statusLabel = UILabel()
    private var timer: Timer?
    private var progress = 0

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "LiveRegionAutoUpdateFail"
        view.backgroundColor = .systemBackground

        // ❌ FAIL: auto-updating status message with no live-region trait.
        statusLabel.text = "Upload starting…"
        statusLabel.font = .preferredFont(forTextStyle: .body)
        statusLabel.adjustsFontForContentSizeCategory = true
        statusLabel.numberOfLines = 0
        statusLabel.accessibilityIdentifier = "uploadStatus"
        statusLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(statusLabel)

        NSLayoutConstraint.activate([
            statusLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 24),
            statusLabel.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 24),
            statusLabel.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -24)
        ])
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: updateInterval, repeats: true) { [weak self] _ in self?.tick() }
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        timer?.invalidate()
        timer = nil
    }

    /// Advances progress 25% → 50% → 75% → complete, then starts again.
    private func tick() {
        progress = progress >= 100 ? 25 : progress + 25
        // ❌ FAIL: text changes visually only; no announcement is posted.
        statusLabel.text = progress >= 100 ? "Upload complete" : "Uploading… \(progress)%"
    }
}
