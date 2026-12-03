//Pass UIView:
import UIKit
// 
/// LIVE REGION — Pass tier (UIKit, custom UIView).
//
///
//
/// Scenario: Order tracking card that updates automatically.
//
///   A custom UIView ("DeliveryStatusCardView") shows the order status and the
//
///   estimated arrival time. Every few seconds the card updates on its own:
//
///   Order placed → Packed → Out for delivery → Delivered, then repeats.
//
///
//
/// Component covered (1):
//
///   DeliveryStatusCardView (custom UIView container)
//
///     — IS one accessibility element, with a combined label ("Order status: Packed. Arriving in 30 minutes")
//
///     — HAS the live-region trait (.updatesFrequently)
//
///     — posts a VoiceOver announcement whenever the status changes
//
///     → BB40103 Pass (family liveRegion)
//
///
//
/// How to test:
//
///   Turn on VoiceOver and open the screen. Do not touch anything.
//
///   Each time the card changes, VoiceOver speaks the new status and ETA
//
///   without the user moving focus.

final class AccessibleLiveRegionFailViewController: UIViewController {
 
    private let updateInterval: TimeInterval = 4
 
    private let statusCard = DeliveryStatusCardView()

    private var timer: Timer?

    private var stepIndex = 0
 
    private let steps: [(status: String, eta: String)] = [

        ("Order placed", "Arriving in 45 minutes"),

        ("Packed", "Arriving in 30 minutes"),

        ("Out for delivery", "Arriving in 10 minutes"),

        ("Delivered", "Delivered at your door")

    ]
 
    override func viewDidLoad() {

        super.viewDidLoad()

        title = "LiveRegionPass"

        view.backgroundColor = .systemBackground
 
        statusCard.accessibilityIdentifier = "deliveryStatusCard"

        statusCard.update(status: steps[0].status, eta: steps[0].eta)

        statusCard.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(statusCard)
 
        NSLayoutConstraint.activate([

            statusCard.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 24),

            statusCard.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 24),

            statusCard.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -24)

        ])

    }
 
    override func viewDidAppear(_ animated: Bool) {

        super.viewDidAppear(animated)

        timer?.invalidate()

        timer = Timer.scheduledTimer(withTimeInterval: updateInterval, repeats: true) { [weak self] _ in

            self?.tick()

        }

    }
 
    override func viewWillDisappear(_ animated: Bool) {

        super.viewWillDisappear(animated)

        timer?.invalidate()

        timer = nil

    }
 
    private func tick() {

        stepIndex = (stepIndex + 1) % steps.count

        let step = steps[stepIndex]

        statusCard.update(status: step.status, eta: step.eta)

        // ✅ PASS: every automatic change is announced to VoiceOver.

        UIAccessibility.post(notification: .announcement, argument: statusCard.accessibilityLabel)

    }

}
 
// MARK: - Custom view
// 
/// A card with an icon, a status line and an ETA line.
//
/// ✅ PASS: exposed as ONE accessibility element with a combined label and the live-region trait.

final class DeliveryStatusCardView: UIView {
 
    private let iconView = UIImageView(image: UIImage(systemName: "shippingbox.fill"))

    private let statusLabel = UILabel()

    private let etaLabel = UILabel()
 
    override init(frame: CGRect) {

        super.init(frame: frame)

        backgroundColor = .secondarySystemBackground

        layer.cornerRadius = 12
 
        // ✅ PASS: the whole card is one element, marked as a live region.

        isAccessibilityElement = true

        accessibilityTraits = [.staticText, .updatesFrequently]
 
        iconView.tintColor = .tintColor

        iconView.contentMode = .scaleAspectFit
 
        statusLabel.font = .preferredFont(forTextStyle: .headline)

        statusLabel.adjustsFontForContentSizeCategory = true

        statusLabel.numberOfLines = 0

        statusLabel.accessibilityIdentifier = "deliveryStatus"
 
        etaLabel.font = .preferredFont(forTextStyle: .subheadline)

        etaLabel.adjustsFontForContentSizeCategory = true

        etaLabel.textColor = .secondaryLabel

        etaLabel.numberOfLines = 0

        etaLabel.accessibilityIdentifier = "deliveryEta"
 
        let textStack = UIStackView(arrangedSubviews: [statusLabel, etaLabel])

        textStack.axis = .vertical

        textStack.spacing = 4
 
        let row = UIStackView(arrangedSubviews: [iconView, textStack])

        row.spacing = 12

        row.alignment = .center

        row.translatesAutoresizingMaskIntoConstraints = false

        addSubview(row)
 
        NSLayoutConstraint.activate([

            iconView.widthAnchor.constraint(equalToConstant: 32),

            iconView.heightAnchor.constraint(equalToConstant: 32),

            row.topAnchor.constraint(equalTo: topAnchor, constant: 16),

            row.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -16),

            row.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),

            row.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16)

        ])

    }
 
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
 
    func update(status: String, eta: String) {

        statusLabel.text = status

        etaLabel.text = eta

        // ✅ PASS: the card's accessible name always matches what is on screen.

        accessibilityLabel = "Order status: \(status). \(eta)"

    }

}
 
//Fail :
//import UIKit
// 
/// LIVE REGION — Fail tier (UIKit, custom UIView).

///

/// Scenario: Order tracking card that updates automatically.

///   A custom UIView ("DeliveryStatusCardView") shows the order status and the

///   estimated arrival time. Every few seconds the card updates on its own:

///   Order placed → Packed → Out for delivery → Delivered, then repeats.

///

/// Component covered (1):

///   DeliveryStatusCardView (custom UIView container)

///     — NOT an accessibility element as a whole (VoiceOver reads its labels one by one)

///     — NO live-region trait (.updatesFrequently)

///     — NO VoiceOver announcement when the status changes

///     → BB40103 Fail (family liveRegion)

///

/// How to test:

///   Turn on VoiceOver and open the screen. Do not touch anything.

///   The card's text changes on its own, but VoiceOver says nothing.

///   A VoiceOver user does not learn that the order status has changed.

//final class AccessibleLiveRegionFailViewController: UIViewController {
// 
//    private let updateInterval: TimeInterval = 4
// 
//    private let statusCard = DeliveryStatusCardView()
//
//    private var timer: Timer?
//
//    private var stepIndex = 0
// 
//    private let steps: [(status: String, eta: String)] = [
//
//        ("Order placed", "Arriving in 45 minutes"),
//
//        ("Packed", "Arriving in 30 minutes"),
//
//        ("Out for delivery", "Arriving in 10 minutes"),
//
//        ("Delivered", "Delivered at your door")
//
//    ]
// 
//    override func viewDidLoad() {
//
//        super.viewDidLoad()
//
//        title = "LiveRegionFail"
//
//        view.backgroundColor = .systemBackground
// 
//        // ❌ FAIL: custom view is a plain container with no live-region setup.
//
//        statusCard.accessibilityIdentifier = "deliveryStatusCard"
//
//        statusCard.update(status: steps[0].status, eta: steps[0].eta)
//
//        statusCard.translatesAutoresizingMaskIntoConstraints = false
//
//        view.addSubview(statusCard)
// 
//        NSLayoutConstraint.activate([
//
//            statusCard.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 24),
//
//            statusCard.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 24),
//
//            statusCard.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -24)
//
//        ])
//
//    }
// 
//    override func viewDidAppear(_ animated: Bool) {
//
//        super.viewDidAppear(animated)
//
//        timer?.invalidate()
//
//        timer = Timer.scheduledTimer(withTimeInterval: updateInterval, repeats: true) { [weak self] _ in
//
//            self?.tick()
//
//        }
//
//    }
// 
//    override func viewWillDisappear(_ animated: Bool) {
//
//        super.viewWillDisappear(animated)
//
//        timer?.invalidate()
//
//        timer = nil
//
//    }
// 
//    private func tick() {
//
//        stepIndex = (stepIndex + 1) % steps.count
//
//        let step = steps[stepIndex]
//
//        // ❌ FAIL: card changes visually only; no announcement is posted.
//
//        statusCard.update(status: step.status, eta: step.eta)
//
//    }
//
//}
 
// MARK: - Custom view
 
/// A card with an icon, a status line and an ETA line.

/// ❌ FAIL: left as a plain container — not one accessibility element, no trait.

//final class DeliveryStatusCardView: UIView {
// 
//    private let iconView = UIImageView(image: UIImage(systemName: "shippingbox.fill"))
//
//    private let statusLabel = UILabel()
//
//    private let etaLabel = UILabel()
// 
//    override init(frame: CGRect) {
//
//        super.init(frame: frame)
//
//        backgroundColor = .secondarySystemBackground
//
//        layer.cornerRadius = 12
// 
//        iconView.tintColor = .tintColor
//
//        iconView.contentMode = .scaleAspectFit
// 
//        statusLabel.font = .preferredFont(forTextStyle: .headline)
//
//        statusLabel.adjustsFontForContentSizeCategory = true
//
//        statusLabel.numberOfLines = 0
//
//        statusLabel.accessibilityIdentifier = "deliveryStatus"
// 
//        etaLabel.font = .preferredFont(forTextStyle: .subheadline)
//
//        etaLabel.adjustsFontForContentSizeCategory = true
//
//        etaLabel.textColor = .secondaryLabel
//
//        etaLabel.numberOfLines = 0
//
//        etaLabel.accessibilityIdentifier = "deliveryEta"
// 
//        let textStack = UIStackView(arrangedSubviews: [statusLabel, etaLabel])
//
//        textStack.axis = .vertical
//
//        textStack.spacing = 4
// 
//        let row = UIStackView(arrangedSubviews: [iconView, textStack])
//
//        row.spacing = 12
//
//        row.alignment = .center
//
//        row.translatesAutoresizingMaskIntoConstraints = false
//
//        addSubview(row)
// 
//        NSLayoutConstraint.activate([
//
//            iconView.widthAnchor.constraint(equalToConstant: 32),
//
//            iconView.heightAnchor.constraint(equalToConstant: 32),
//
//            row.topAnchor.constraint(equalTo: topAnchor, constant: 16),
//
//            row.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -16),
//
//            row.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
//
//            row.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16)
//
//        ])
//
//    }
// 
//    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
// 
//    func update(status: String, eta: String) {
//
//        statusLabel.text = status
//
//        etaLabel.text = eta
//
//    }
//
//}
 
