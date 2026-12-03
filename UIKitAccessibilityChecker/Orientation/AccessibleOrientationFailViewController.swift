//import UIKit
//
///// ORIENTATION — Fail tier.
/////
///// The screen holds the user to portrait: it will not turn into landscape. It reports BB40056
///// "Screen is locked in orientation".
/////
///// Elements covered (1):
/////   1. The screen   — portrait only              → BB40056 Fail
//final class AccessibleOrientationFailViewController: OrientationDemoViewController {
//
//    override var screenTitle: String { "Orientation (Fail)" }
//
//    override var supportedInterfaceOrientations: UIInterfaceOrientationMask { .portrait }
//}


//
//  AccessibleOrientationFailViewController.swift
//  A11yInspect – UIKit fixtures
//
//  FAIL fixtures for WCAG 2.1 SC 1.3.4 Orientation (Level AA).
//  Each case restricts, blocks, or degrades content in one orientation
//  where that orientation is NOT essential to the function.
//
//  Setup requirements (otherwise the fixtures cannot demonstrate the failure):
//  • Info.plist → UISupportedInterfaceOrientations (and ~ipad) must list ALL
//    orientations, so any lock comes from code, not project settings.
//  • iPad: leave "Requires full screen" ON (UIRequiresFullScreen = YES),
//    or iPadOS ignores supportedInterfaceOrientations.
//  • Each demo is presented .fullScreen so its supportedInterfaceOrientations
//    is honoured (a UINavigationController would otherwise ignore it).
//
 
import UIKit
 
// MARK: - Fail case catalogue
 
enum OrientationFailCase: Int, CaseIterable {
    case portraitOnlyLock = 1
    case landscapeOnlyLock
    case runtimeForcedPortrait
    case rotateDeviceOverlay
    case counterRotatedContent
    case contentHiddenInLandscape
    case controlsDisabledInLandscape
    case contentClippedInLandscape
 
    var id: String { String(format: "ORIENT-FAIL-%02d", rawValue) }
 
    var title: String {
        switch self {
        case .portraitOnlyLock:            return "Locked to portrait"
        case .landscapeOnlyLock:           return "Locked to landscape"
        case .runtimeForcedPortrait:       return "Forced back to portrait at runtime"
        case .rotateDeviceOverlay:         return "\"Rotate your device\" blocking overlay"
        case .counterRotatedContent:       return "Content counter-rotated to stay portrait"
        case .contentHiddenInLandscape:    return "Content hidden in landscape"
        case .controlsDisabledInLandscape: return "Controls disabled in landscape"
        case .contentClippedInLandscape:   return "Content clipped and unreachable in landscape"
        }
    }
 
    var failureDescription: String {
        switch self {
        case .portraitOnlyLock:
            return "supportedInterfaceOrientations returns .portrait for a login form. Rotating the device does nothing, so users with a mounted device in landscape cannot use the screen."
        case .landscapeOnlyLock:
            return "supportedInterfaceOrientations returns .landscape for an ordinary settings list. Landscape is not essential to this content."
        case .runtimeForcedPortrait:
            return "The screen allows all orientations but, on detecting landscape, calls requestGeometryUpdate to snap back to portrait. A dynamic lock is still a lock."
        case .rotateDeviceOverlay:
            return "In landscape a full-screen overlay says \"Please rotate to portrait\" and hides the content underneath. The screen technically rotates but the content is unusable."
        case .counterRotatedContent:
            return "In landscape the content view is transformed −90° so it keeps its portrait layout, appearing sideways. VoiceOver focus frames and reading direction no longer match what is shown."
        case .contentHiddenInLandscape:
            return "In landscape the terms text and the Submit button are set isHidden = true. Functionality is removed in one orientation."
        case .controlsDisabledInLandscape:
            return "In landscape the text fields and Pay button are disabled with the message \"Available in portrait only\"."
        case .contentClippedInLandscape:
            return "The form uses fixed portrait heights inside a non-scrolling container with clipsToBounds. In landscape the lower fields and button fall off screen and cannot be reached."
        }
    }
 
    func makeDemo() -> OrientationDemoBaseViewController {
        switch self {
        case .portraitOnlyLock:            return PortraitOnlyLockDemo(failCase: self)
        case .landscapeOnlyLock:           return LandscapeOnlyLockDemo(failCase: self)
        case .runtimeForcedPortrait:       return RuntimeForcedPortraitDemo(failCase: self)
        case .rotateDeviceOverlay:         return RotateDeviceOverlayDemo(failCase: self)
        case .counterRotatedContent:       return CounterRotatedContentDemo(failCase: self)
        case .contentHiddenInLandscape:    return ContentHiddenInLandscapeDemo(failCase: self)
        case .controlsDisabledInLandscape: return ControlsDisabledInLandscapeDemo(failCase: self)
        case .contentClippedInLandscape:   return ContentClippedInLandscapeDemo(failCase: self)
        }
    }
}
 
// MARK: - Main fixture screen
 
final class AccessibleOrientationFailViewController: UIViewController {
 
    private let scrollView = UIScrollView()
    private let stack = UIStackView()
 
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Orientation – Fail"
        view.backgroundColor = .systemBackground
        view.accessibilityIdentifier = "AccessibleOrientationFail.root"
 
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        stack.axis = .vertical
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false
 
        view.addSubview(scrollView)
        scrollView.addSubview(stack)
 
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
 
            stack.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor, constant: 20),
            stack.leadingAnchor.constraint(equalTo: scrollView.frameLayoutGuide.leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: scrollView.frameLayoutGuide.trailingAnchor, constant: -16),
            stack.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor, constant: -20)
        ])
 
        let header = UILabel()
        header.text = "WCAG 2.1 SC 1.3.4 Orientation – failing examples"
        header.font = .preferredFont(forTextStyle: .title2)
        header.adjustsFontForContentSizeCategory = true
        header.numberOfLines = 0
        header.accessibilityTraits = .header
        stack.addArrangedSubview(header)
 
        let intro = UILabel()
        intro.text = "Open each case, then rotate the device. Every case restricts or degrades the screen in one orientation without that orientation being essential."
        intro.font = .preferredFont(forTextStyle: .body)
        intro.adjustsFontForContentSizeCategory = true
        intro.numberOfLines = 0
        stack.addArrangedSubview(intro)
 
        OrientationFailCase.allCases.forEach { stack.addArrangedSubview(makeCard(for: $0)) }
    }
 
    private func makeCard(for failCase: OrientationFailCase) -> UIView {
        let card = UIStackView()
        card.axis = .vertical
        card.spacing = 8
        card.isLayoutMarginsRelativeArrangement = true
        card.layoutMargins = UIEdgeInsets(top: 12, left: 12, bottom: 12, right: 12)
        card.backgroundColor = .secondarySystemBackground
        card.layer.cornerRadius = 12
 
        let title = UILabel()
        title.text = "\(failCase.id): \(failCase.title)"
        title.font = .preferredFont(forTextStyle: .headline)
        title.adjustsFontForContentSizeCategory = true
        title.numberOfLines = 0
        title.accessibilityTraits = .header
 
        let detail = UILabel()
        detail.text = failCase.failureDescription
        detail.font = .preferredFont(forTextStyle: .subheadline)
        detail.adjustsFontForContentSizeCategory = true
        detail.textColor = .secondaryLabel
        detail.numberOfLines = 0
 
        var config = UIButton.Configuration.filled()
        config.title = "Open \(failCase.id)"
        let button = UIButton(configuration: config, primaryAction: UIAction { [weak self] _ in
            self?.present(failCase)
        })
        button.accessibilityIdentifier = "\(failCase.id).open"
 
        [title, detail, button].forEach { card.addArrangedSubview($0) }
        return card
    }
 
    private func present(_ failCase: OrientationFailCase) {
        let demo = failCase.makeDemo()
        demo.modalPresentationStyle = .fullScreen
        present(demo, animated: true)
    }
}
 
// MARK: - Shared demo base
 
class OrientationDemoBaseViewController: UIViewController {
 
    let failCase: OrientationFailCase
    let contentStack = UIStackView()
    let closeButton = UIButton(configuration: .gray())
 
    init(failCase: OrientationFailCase) {
        self.failCase = failCase
        super.init(nibName: nil, bundle: nil)
    }
 
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
 
    var isLandscape: Bool { view.bounds.width > view.bounds.height }
 
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        view.accessibilityIdentifier = "\(failCase.id).root"
 
        closeButton.configuration?.title = "Close"
        closeButton.accessibilityIdentifier = "\(failCase.id).close"
        closeButton.addAction(UIAction { [weak self] _ in self?.dismiss(animated: true) }, for: .primaryActionTriggered)
 
        contentStack.axis = .vertical
        contentStack.spacing = 12
        contentStack.translatesAutoresizingMaskIntoConstraints = false
 
        let heading = UILabel()
        heading.text = "\(failCase.id): \(failCase.title)"
        heading.font = .preferredFont(forTextStyle: .title3)
        heading.adjustsFontForContentSizeCategory = true
        heading.numberOfLines = 0
        heading.accessibilityTraits = .header
 
        contentStack.addArrangedSubview(closeButton)
        contentStack.addArrangedSubview(heading)
        view.addSubview(contentStack)
 
        NSLayoutConstraint.activate([
            contentStack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            contentStack.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 16),
            contentStack.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -16)
        ])
        buildContent()
    }
 
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        orientationDidChange(isLandscape: isLandscape)
    }
 
    /// Subclasses add their sample UI here.
    func buildContent() {}
 
    /// Subclasses react to orientation here (this is where the failures happen).
    func orientationDidChange(isLandscape: Bool) {}
 
    // Helpers
    func makeField(_ placeholder: String, id: String) -> UITextField {
        let field = UITextField()
        field.placeholder = placeholder
        field.accessibilityLabel = placeholder
        field.borderStyle = .roundedRect
        field.font = .preferredFont(forTextStyle: .body)
        field.adjustsFontForContentSizeCategory = true
        field.accessibilityIdentifier = "\(failCase.id).\(id)"
        return field
    }
 
    func makeButton(_ title: String, id: String) -> UIButton {
        var config = UIButton.Configuration.filled()
        config.title = title
        let button = UIButton(configuration: config)
        button.accessibilityIdentifier = "\(failCase.id).\(id)"
        return button
    }
 
    func makeLabel(_ text: String, id: String) -> UILabel {
        let label = UILabel()
        label.text = text
        label.font = .preferredFont(forTextStyle: .body)
        label.adjustsFontForContentSizeCategory = true
        label.numberOfLines = 0
        label.accessibilityIdentifier = "\(failCase.id).\(id)"
        return label
    }
}
 
// MARK: - ORIENT-FAIL-01: Portrait-only lock
 
final class PortraitOnlyLockDemo: OrientationDemoBaseViewController {
    // ❌ FAIL: hard lock to portrait for non-essential content.
    override var supportedInterfaceOrientations: UIInterfaceOrientationMask { .portrait }
    override var preferredInterfaceOrientationForPresentation: UIInterfaceOrientation { .portrait }
 
    override func buildContent() {
        contentStack.addArrangedSubview(makeLabel("Sign in to your account", id: "intro"))
        contentStack.addArrangedSubview(makeField("Email", id: "email"))
        contentStack.addArrangedSubview(makeField("Password", id: "password"))
        contentStack.addArrangedSubview(makeButton("Sign in", id: "signin"))
    }
}
 
// MARK: - ORIENT-FAIL-02: Landscape-only lock
 
final class LandscapeOnlyLockDemo: OrientationDemoBaseViewController {
    // ❌ FAIL: hard lock to landscape for a plain settings list.
    override var supportedInterfaceOrientations: UIInterfaceOrientationMask { .landscape }
    override var preferredInterfaceOrientationForPresentation: UIInterfaceOrientation { .landscapeRight }
 
    override func buildContent() {
        ["Notifications", "Privacy", "Language", "Help"].forEach { item in
            let row = UISwitch()
            row.accessibilityLabel = item
            row.accessibilityIdentifier = "\(failCase.id).\(item.lowercased())"
            let label = makeLabel(item, id: "\(item.lowercased()).label")
            label.isAccessibilityElement = false
            let h = UIStackView(arrangedSubviews: [label, row])
            h.spacing = 12
            contentStack.addArrangedSubview(h)
        }
    }
}
 
// MARK: - ORIENT-FAIL-03: Runtime forced portrait
 
final class RuntimeForcedPortraitDemo: OrientationDemoBaseViewController {
    private var lockedMask: UIInterfaceOrientationMask = .all
 
    override var supportedInterfaceOrientations: UIInterfaceOrientationMask { lockedMask }
 
    override func buildContent() {
        contentStack.addArrangedSubview(makeLabel("Checkout summary: 3 items, ₹2,450", id: "summary"))
        contentStack.addArrangedSubview(makeButton("Place order", id: "placeOrder"))
    }
 
    override func viewWillTransition(to size: CGSize, with coordinator: UIViewControllerTransitionCoordinator) {
        super.viewWillTransition(to: size, with: coordinator)
        guard size.width > size.height else { return }
 
        // ❌ FAIL: as soon as landscape is detected, force the UI back to portrait.
        coordinator.animate(alongsideTransition: nil) { [weak self] _ in
            guard let self else { return }
            self.lockedMask = .portrait
            if #available(iOS 16.0, *) {
                self.setNeedsUpdateOfSupportedInterfaceOrientations()
                self.view.window?.windowScene?.requestGeometryUpdate(.iOS(interfaceOrientations: .portrait)) { _ in }
            } else {
                UIDevice.current.setValue(UIInterfaceOrientation.portrait.rawValue, forKey: "orientation")
                UIViewController.attemptRotationToDeviceOrientation()
            }
        }
    }
}
 
// MARK: - ORIENT-FAIL-04: "Rotate your device" overlay
 
final class RotateDeviceOverlayDemo: OrientationDemoBaseViewController {
    private let overlay = UIView()
 
    override func buildContent() {
        contentStack.addArrangedSubview(makeLabel("Your boarding pass – Flight AI 202, Seat 14C", id: "pass"))
        contentStack.addArrangedSubview(makeButton("Add to Wallet", id: "wallet"))
 
        overlay.backgroundColor = .black
        overlay.translatesAutoresizingMaskIntoConstraints = false
        overlay.accessibilityIdentifier = "\(failCase.id).overlay"
        overlay.accessibilityViewIsModal = true // hides content underneath from VoiceOver too
 
        let icon = UIImageView(image: UIImage(systemName: "rectangle.portrait.rotate"))
        icon.tintColor = .white
        icon.isAccessibilityElement = false
        let message = UILabel()
        message.text = "Please rotate your device to portrait"
        message.textColor = .white
        message.font = .preferredFont(forTextStyle: .title2)
        message.numberOfLines = 0
        message.textAlignment = .center
        message.accessibilityIdentifier = "\(failCase.id).overlayMessage"
 
        let v = UIStackView(arrangedSubviews: [icon, message])
        v.axis = .vertical
        v.alignment = .center
        v.spacing = 16
        v.translatesAutoresizingMaskIntoConstraints = false
        overlay.addSubview(v)
        view.addSubview(overlay)
 
        NSLayoutConstraint.activate([
            overlay.topAnchor.constraint(equalTo: view.topAnchor),
            overlay.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            overlay.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            overlay.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            v.centerXAnchor.constraint(equalTo: overlay.centerXAnchor),
            v.centerYAnchor.constraint(equalTo: overlay.centerYAnchor),
            v.leadingAnchor.constraint(greaterThanOrEqualTo: overlay.leadingAnchor, constant: 24),
            icon.widthAnchor.constraint(equalToConstant: 64),
            icon.heightAnchor.constraint(equalToConstant: 64)
        ])
        overlay.isHidden = true
    }
 
    override func orientationDidChange(isLandscape: Bool) {
        // ❌ FAIL: content blocked (no close path) whenever the device is landscape.
        overlay.isHidden = !isLandscape
        view.bringSubviewToFront(overlay)
    }
}
 
// MARK: - ORIENT-FAIL-05: Counter-rotated content
 
final class CounterRotatedContentDemo: OrientationDemoBaseViewController {
    private let rotatedContainer = UIView()
 
    override func buildContent() {
        rotatedContainer.backgroundColor = .secondarySystemBackground
        rotatedContainer.accessibilityIdentifier = "\(failCase.id).rotatedContainer"
 
        let inner = UIStackView(arrangedSubviews: [
            makeLabel("Ticket #4821", id: "ticket"),
            makeField("Add a comment", id: "comment"),
            makeButton("Send", id: "send")
        ])
        inner.axis = .vertical
        inner.spacing = 12
        inner.frame = CGRect(x: 16, y: 16, width: 288, height: 160)
        rotatedContainer.addSubview(inner)
        rotatedContainer.bounds = CGRect(x: 0, y: 0, width: 320, height: 200)
        view.addSubview(rotatedContainer)
    }
 
    override func orientationDidChange(isLandscape: Bool) {
        rotatedContainer.center = CGPoint(x: view.bounds.midX, y: view.bounds.midY + 40)
        // ❌ FAIL: rotate content back so it stays in portrait layout; it now reads sideways.
        rotatedContainer.transform = isLandscape ? CGAffineTransform(rotationAngle: -.pi / 2) : .identity
    }
}
 
// MARK: - ORIENT-FAIL-06: Content hidden in landscape
 
final class ContentHiddenInLandscapeDemo: OrientationDemoBaseViewController {
    private var terms: UILabel!
    private var submit: UIButton!
 
    override func buildContent() {
        terms = makeLabel("By continuing you agree to the Terms of Service and Privacy Policy.", id: "terms")
        submit = makeButton("Agree and submit", id: "submit")
        contentStack.addArrangedSubview(makeField("Full name", id: "name"))
        contentStack.addArrangedSubview(terms)
        contentStack.addArrangedSubview(submit)
    }
 
    override func orientationDidChange(isLandscape: Bool) {
        // ❌ FAIL: essential information and the primary action disappear in landscape.
        terms.isHidden = isLandscape
        submit.isHidden = isLandscape
    }
}
 
// MARK: - ORIENT-FAIL-07: Controls disabled in landscape
 
final class ControlsDisabledInLandscapeDemo: OrientationDemoBaseViewController {
    private var card: UITextField!
    private var amount: UITextField!
    private var pay: UIButton!
    private var notice: UILabel!
 
    override func buildContent() {
        card = makeField("UPI ID", id: "upi")
        amount = makeField("Amount", id: "amount")
        pay = makeButton("Pay", id: "pay")
        notice = makeLabel("Available in portrait only", id: "notice")
        notice.textColor = .systemRed
        [card, amount, pay, notice].forEach { contentStack.addArrangedSubview($0) }
    }
 
    override func orientationDidChange(isLandscape: Bool) {
        // ❌ FAIL: inputs and action are disabled in landscape.
        card.isEnabled = !isLandscape
        amount.isEnabled = !isLandscape
        pay.isEnabled = !isLandscape
        notice.isHidden = !isLandscape
    }
}
 
// MARK: - ORIENT-FAIL-08: Content clipped in landscape
 
final class ContentClippedInLandscapeDemo: OrientationDemoBaseViewController {
    private let fixedContainer = UIView()
 
    override func buildContent() {
        // ❌ FAIL: fixed portrait heights, no scroll view, clipsToBounds.
        fixedContainer.clipsToBounds = true
        fixedContainer.translatesAutoresizingMaskIntoConstraints = false
        fixedContainer.accessibilityIdentifier = "\(failCase.id).container"
        contentStack.addArrangedSubview(fixedContainer)
 
        let fields = ["Address line 1", "Address line 2", "City", "PIN code", "Phone"]
        var y: CGFloat = 0
        for (i, f) in fields.enumerated() {
            let field = makeField(f, id: "field\(i + 1)")
            field.frame = CGRect(x: 0, y: y, width: 300, height: 44)
            fixedContainer.addSubview(field)
            y += 64
        }
        let save = makeButton("Save address", id: "save")
        save.frame = CGRect(x: 0, y: y + 40, width: 300, height: 50) // sits near y ≈ 360
        fixedContainer.addSubview(save)
 
        // Container height tied to the screen, so it shrinks in landscape and cuts off the lower fields.
        fixedContainer.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.6).isActive = true
    }
}
