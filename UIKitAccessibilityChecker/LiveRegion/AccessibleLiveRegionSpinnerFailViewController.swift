import UIKit

/// LIVE REGION — Fail tier (UIKit, UIActivityIndicatorView).
///
/// Scenario: account details load automatically when the screen opens. A spinner runs for a few
/// seconds while "loading", then stops and the details appear. After a pause the screen refreshes
/// on its own and the cycle repeats.
///
/// Component covered (1):
///   Loading spinner (UIActivityIndicatorView)
///     — NO live-region trait (.updatesFrequently)
///     — NO VoiceOver announcement when loading starts or finishes
///     → BB40103 Fail (family liveRegion)
///
/// How to test: turn on VoiceOver and open the screen. Do not touch anything. The spinner starts and
/// stops on its own and the details appear and disappear, but VoiceOver says nothing.
final class AccessibleLiveRegionSpinnerFailViewController: UIViewController {

    /// How long the spinner runs, and how long the loaded content stays before refreshing.
    private let loadingDuration: TimeInterval = 4
    private let loadedDuration: TimeInterval = 6

    private let spinner = UIActivityIndicatorView(style: .large)
    private let detailsLabel = UILabel()
    private var cycleWorkItem: DispatchWorkItem?

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "LiveRegionSpinnerFail"
        view.backgroundColor = .systemBackground

        // ❌ FAIL: spinner with no live-region trait and no custom label.
        spinner.hidesWhenStopped = true
        spinner.accessibilityIdentifier = "loadingSpinner"

        detailsLabel.text = "Account balance: ₹12,450\nLast payment: 28 Nov"
        detailsLabel.font = .preferredFont(forTextStyle: .body)
        detailsLabel.adjustsFontForContentSizeCategory = true
        detailsLabel.numberOfLines = 0
        detailsLabel.isHidden = true
        detailsLabel.accessibilityIdentifier = "accountDetails"

        let stack = UIStackView(arrangedSubviews: [spinner, detailsLabel])
        stack.axis = .vertical
        stack.alignment = .center
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 24),
            stack.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -24)
        ])
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        startLoading()
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        cycleWorkItem?.cancel()
        cycleWorkItem = nil
        spinner.stopAnimating()
    }

    // MARK: - Automatic load cycle

    private func startLoading() {
        detailsLabel.isHidden = true
        spinner.startAnimating()
        // ❌ FAIL: loading start is not announced.
        schedule(after: loadingDuration) { [weak self] in self?.finishLoading() }
    }

    private func finishLoading() {
        spinner.stopAnimating()
        detailsLabel.isHidden = false
        // ❌ FAIL: loading finish is not announced.
        schedule(after: loadedDuration) { [weak self] in self?.startLoading() }
    }

    private func schedule(after delay: TimeInterval, _ block: @escaping () -> Void) {
        cycleWorkItem?.cancel()
        let work = DispatchWorkItem(block: block)
        cycleWorkItem = work
        DispatchQueue.main.asyncAfter(deadline: .now() + delay, execute: work)
    }
}
