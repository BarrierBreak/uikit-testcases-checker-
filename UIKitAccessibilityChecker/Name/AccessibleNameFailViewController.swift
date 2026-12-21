//
//  AccessibleNameFailViewController.swift
//  A11yInspect – UIKit fixtures
//
//  FAIL fixtures for "Button missing a valid accessible name".
//  WCAG 2.1 SC 4.1.2 Name, Role, Value (Level A),
//          SC 1.1.1 Non-text Content (Level A) and
//          SC 2.5.3 Label in Name (Level A).
//
//  Rule: every button needs an accessible name that tells a VoiceOver user
//  what it does. A missing, empty, blank, generic or file-name label fails,
//  and when the button shows text, its name must contain that text.
//
//  Icon images in this file are drawn in code (not SF Symbols), because iOS
//  can guess a name for some SF Symbols (e.g. "magnifyingglass" → "Search"),
//  which would hide the failure.
//
//  All buttons are on THIS screen (scrolls on smaller phones), and every
//  button works: tapping it shows a short toast saying what it did.
//
//  Elements covered (17):
//    NAME-FAIL-01  UIButton, icon only, no accessibilityLabel                → Fail (no name)
//    NAME-FAIL-02  UIButton, empty title "" and no label                     → Fail (no name)
//    NAME-FAIL-03  UIButton, title of spaces only "   "                      → Fail (blank name)
//    NAME-FAIL-04  UIButton, title "Pay", but accessibilityLabel = ""        → Fail (name wiped out)
//    NAME-FAIL-05  UIButton, icon only, accessibilityLabel "Button"          → Fail (generic name)
//    NAME-FAIL-06  UIButton, icon only, accessibilityLabel "btn_submit"      → Fail (developer ID as name)
//    NAME-FAIL-07  UIButton, icon only, accessibilityLabel "ic_cart_24.png"  → Fail (file name as name)
//    NAME-FAIL-08  UIButton, title "›" only, no label                        → Fail (symbol, not a name)
//    NAME-FAIL-09  UIButton, visible "Next", accessibilityLabel
//                  "Continue to payment"                                     → Fail (label doesn't contain visible text)
//    NAME-FAIL-10  Custom UIView, .button trait, icon only, no label         → Fail (no name)
//    NAME-FAIL-11  Custom UIView with tap gesture, isAccessibilityElement
//                  = true, no label and no text inside                       → Fail (no name)
//    NAME-FAIL-12  UIBarButtonItem, icon only, no accessibilityLabel         → Fail (no name)
//    NAME-CTRL-13  UIButton, title "Save"                                    → no row
//
//  Name put in the HINT instead of the label (VoiceOver users who turn hints
//  off never hear it, and Voice Control can't use it):
//    NAME-FAIL-14  UIButton, icon only, accessibilityHint "Search", no label   → Fail (name in hint)
//    NAME-FAIL-15  Custom UIView, .button trait, hint "Gift wrap", no label    → Fail (name in hint)
//    NAME-FAIL-16  UIBarButtonItem, icon only, hint "Share", no label          → Fail (name in hint)
//    NAME-FAIL-17  UIButton, icon only, label "Button", real name in the
//                  hint "Delete item"                                          → Fail (name in hint)
//

import UIKit

final class AccessibleNameFailViewController: UIViewController {

    private let scrollView = UIScrollView()
    private let stack = UIStackView()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "NameFail"
        view.backgroundColor = .systemBackground
        view.accessibilityIdentifier = "AccessibleNameFail.root"

        scrollView.translatesAutoresizingMaskIntoConstraints = false
        stack.axis = .vertical
        stack.spacing = 10
        stack.alignment = .fill
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)
        scrollView.addSubview(stack)

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            stack.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor, constant: 12),
            stack.leadingAnchor.constraint(equalTo: scrollView.frameLayoutGuide.leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: scrollView.frameLayoutGuide.trailingAnchor, constant: -16),
            stack.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor, constant: -12)
        ])

        // 01 — ❌ FAIL: icon only, no accessibilityLabel.
        addRow("01 Icon only, no label",
               iconButton(Icons.magnifier, id: "NAME-FAIL-01", toast: "Search opened"))

        // 02 — ❌ FAIL: empty title and no label.
        var c02 = UIButton.Configuration.filled()
        c02.title = ""
        let b02 = makeButton(c02, id: "NAME-FAIL-02", toast: "Submitted")
        b02.widthAnchor.constraint(equalToConstant: 120).isActive = true
        addRow("02 Empty title", b02)

        // 03 — ❌ FAIL: title is only spaces.
        var c03 = UIButton.Configuration.filled()
        c03.title = "   "
        let b03 = makeButton(c03, id: "NAME-FAIL-03", toast: "Saved")
        b03.widthAnchor.constraint(equalToConstant: 120).isActive = true
        addRow("03 Title of spaces only", b03)

        // 04 — ❌ FAIL: visible title "Pay", but the label is set to "" and wipes it out.
        var c04 = UIButton.Configuration.filled()
        c04.title = "Pay"
        let b04 = makeButton(c04, id: "NAME-FAIL-04", toast: "Payment started")
        b04.accessibilityLabel = ""
        addRow("04 Title wiped by empty label", b04)

        // 05 — ❌ FAIL: generic name that says nothing about the action.
        let b05 = iconButton(Icons.heart, id: "NAME-FAIL-05", toast: "Added to favourites")
        b05.accessibilityLabel = "Button"
        addRow("05 Generic label \"Button\"", b05)

        // 06 — ❌ FAIL: a developer identifier used as the name.
        let b06 = iconButton(Icons.arrow, id: "NAME-FAIL-06", toast: "Form submitted")
        b06.accessibilityLabel = "btn_submit"
        addRow("06 Developer ID \"btn_submit\"", b06)

        // 07 — ❌ FAIL: an image file name used as the name.
        let b07 = iconButton(Icons.cart, id: "NAME-FAIL-07", toast: "Cart opened")
        b07.accessibilityLabel = "ic_cart_24.png"
        addRow("07 File name \"ic_cart_24.png\"", b07)

        // 08 — ❌ FAIL: a symbol as the only title; VoiceOver reads the symbol's name.
        var c08 = UIButton.Configuration.bordered()
        c08.title = "›"
        addRow("08 Symbol \"›\" as title", makeButton(c08, id: "NAME-FAIL-08", toast: "Next page"))

        // 09 — ❌ FAIL: the label does not contain the visible text "Next".
        var c09 = UIButton.Configuration.filled()
        c09.title = "Next"
        let b09 = makeButton(c09, id: "NAME-FAIL-09", toast: "Going to payment")
        b09.accessibilityLabel = "Continue to payment"
        addRow("09 Label doesn't match visible \"Next\"", b09)

        // 10 — ❌ FAIL: custom view with the button trait, icon only, no label.
        let v10 = TappableView()
        v10.backgroundColor = .secondarySystemBackground
        v10.layer.cornerRadius = 8
        pin(UIImageView(image: Icons.gift), in: v10, inset: 10)
        v10.isAccessibilityElement = true
        v10.accessibilityTraits = .button
        v10.accessibilityIdentifier = "NAME-FAIL-10"
        v10.onTap = { [weak self] in self?.showToast("Gift wrap added") }
        sized(v10, 44, 44)
        addRow("10 Custom view, no label", v10)

        // 11 — ❌ FAIL: tappable view exposed to VoiceOver, but nothing to read.
        let v11 = TappableView()
        v11.backgroundColor = .systemBlue
        v11.layer.cornerRadius = 22
        v11.isAccessibilityElement = true
        v11.accessibilityIdentifier = "NAME-FAIL-11"
        v11.onTap = { [weak self] in self?.showToast("Chat opened") }
        sized(v11, 44, 44)
        addRow("11 Tappable circle, no label or text", v11)

        // 12 — ❌ FAIL: toolbar icon button with no label.
        let toolbar = UIToolbar()
        let share = UIBarButtonItem(title: nil, image: Icons.share,
                                    primaryAction: toastAction("Share sheet opened"), menu: nil)
        share.accessibilityIdentifier = "NAME-FAIL-12"
        toolbar.items = [share, .flexibleSpace()]
        toolbar.accessibilityIdentifier = "NAME-FAIL-toolbar"
        stack.addArrangedSubview(caption("12 Toolbar icon, no label"))
        stack.addArrangedSubview(toolbar)

        // 13 — Control: a normal button with a clear title.
        var c13 = UIButton.Configuration.filled()
        c13.title = "Save"
        addRow("13 Control", makeButton(c13, id: "NAME-CTRL-13", toast: "Saved"))

        // ── Name in the hint instead of the label ─────────────────────────

        // 14 — ❌ FAIL: the name is only in the hint.
        let b14 = iconButton(Icons.magnifier, id: "NAME-FAIL-14", toast: "Search opened")
        b14.accessibilityHint = "Search"
        addRow("14 Icon only: name in hint, no label", b14)

        // 15 — ❌ FAIL: custom view, the name is only in the hint.
        let v15 = TappableView()
        v15.backgroundColor = .secondarySystemBackground
        v15.layer.cornerRadius = 8
        pin(UIImageView(image: Icons.gift), in: v15, inset: 10)
        v15.isAccessibilityElement = true
        v15.accessibilityTraits = .button
        v15.accessibilityHint = "Gift wrap"
        v15.accessibilityIdentifier = "NAME-FAIL-15"
        v15.onTap = { [weak self] in self?.showToast("Gift wrap added") }
        sized(v15, 44, 44)
        addRow("15 Custom view: name in hint, no label", v15)

        // 16 — ❌ FAIL: toolbar icon, the name is only in the hint.
        let hintToolbar = UIToolbar()

        var shareConfig = UIButton.Configuration.plain()
        shareConfig.image = Icons.share
        let shareButton = UIButton(configuration: shareConfig,
                                   primaryAction: toastAction("Share sheet opened"))
        shareButton.accessibilityHint = "Share"          // name only in the hint, no label
        shareButton.accessibilityIdentifier = "NAME-FAIL-16"

        let hintShare = UIBarButtonItem(customView: shareButton)
        hintToolbar.items = [hintShare, .flexibleSpace()]
        hintToolbar.accessibilityIdentifier = "NAME-FAIL-hintToolbar"
        stack.addArrangedSubview(caption("16 Toolbar icon: name in hint, no label"))
        stack.addArrangedSubview(hintToolbar)

        // 17 — ❌ FAIL: generic label, the real name is in the hint.
        let b17 = iconButton(Icons.arrow, id: "NAME-FAIL-17", toast: "Item deleted")
        b17.accessibilityLabel = "Button"
        b17.accessibilityHint = "Delete item"
        addRow("17 Label \"Button\", real name in hint", b17)
    }

    // MARK: - Builders

    private func makeButton(_ config: UIButton.Configuration, id: String, toast: String) -> UIButton {
        let button = UIButton(configuration: config, primaryAction: toastAction(toast))
        button.accessibilityIdentifier = id
        button.heightAnchor.constraint(greaterThanOrEqualToConstant: 44).isActive = true
        return button
    }

    /// Icon-only button using a drawn image (no name guessed by iOS).
    private func iconButton(_ image: UIImage, id: String, toast: String) -> UIButton {
        var config = UIButton.Configuration.plain()
        config.image = image
        let button = makeButton(config, id: id, toast: toast)
        sized(button, 44, 44)
        return button
    }

    private func toastAction(_ message: String) -> UIAction {
        UIAction { [weak self] _ in self?.showToast(message) }
    }

    // MARK: - Layout

    private func addRow(_ captionText: String, _ control: UIView) {
        let row = UIStackView(arrangedSubviews: [caption(captionText), control])
        row.axis = .vertical
        row.alignment = .leading
        row.spacing = 4
        stack.addArrangedSubview(row)
    }

    private func caption(_ text: String) -> UILabel {
        let label = UILabel()
        label.text = text
        label.font = .preferredFont(forTextStyle: .caption1)
        label.adjustsFontForContentSizeCategory = true
        label.textColor = .secondaryLabel
        label.numberOfLines = 0
        label.isAccessibilityElement = false // captions are for humans only
        return label
    }

    private func pin(_ child: UIView, in parent: UIView, inset: CGFloat) {
        child.translatesAutoresizingMaskIntoConstraints = false
        parent.addSubview(child)
        NSLayoutConstraint.activate([
            child.topAnchor.constraint(equalTo: parent.topAnchor, constant: inset),
            child.bottomAnchor.constraint(equalTo: parent.bottomAnchor, constant: -inset),
            child.leadingAnchor.constraint(equalTo: parent.leadingAnchor, constant: inset),
            child.trailingAnchor.constraint(equalTo: parent.trailingAnchor, constant: -inset)
        ])
    }

    private func sized(_ v: UIView, _ w: CGFloat, _ h: CGFloat) {
        v.translatesAutoresizingMaskIntoConstraints = false
        v.widthAnchor.constraint(equalToConstant: w).isActive = true
        v.heightAnchor.constraint(equalToConstant: h).isActive = true
    }

    // MARK: - Toast

    private var toastLabel: UILabel?
    private var toastHideWorkItem: DispatchWorkItem?

    /// Shows a short message near the bottom of the screen for 2 seconds,
    /// and announces it to VoiceOver.
    private func showToast(_ message: String) {
        toastHideWorkItem?.cancel()
        toastLabel?.removeFromSuperview()

        let toast = PaddedLabel()
        toast.text = message
        toast.font = .preferredFont(forTextStyle: .subheadline)
        toast.adjustsFontForContentSizeCategory = true
        toast.textColor = .white
        toast.backgroundColor = UIColor.black.withAlphaComponent(0.85)
        toast.textAlignment = .center
        toast.numberOfLines = 0
        toast.layer.cornerRadius = 10
        toast.layer.masksToBounds = true
        toast.alpha = 0
        toast.accessibilityIdentifier = "toast"
        toast.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(toast)

        NSLayoutConstraint.activate([
            toast.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            toast.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -16),
            toast.leadingAnchor.constraint(greaterThanOrEqualTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 24),
            toast.trailingAnchor.constraint(lessThanOrEqualTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -24)
        ])
        toastLabel = toast

        UIView.animate(withDuration: 0.2) { toast.alpha = 1 }
        UIAccessibility.post(notification: .announcement, argument: message)

        let hide = DispatchWorkItem { [weak toast] in
            UIView.animate(withDuration: 0.3, animations: { toast?.alpha = 0 },
                           completion: { _ in toast?.removeFromSuperview() })
        }
        toastHideWorkItem = hide
        DispatchQueue.main.asyncAfter(deadline: .now() + 2, execute: hide)
    }
}

// MARK: - Drawn icons (no names guessed by iOS)

private enum Icons {
    static let magnifier = draw { ctx in
        ctx.strokeEllipse(in: CGRect(x: 3, y: 3, width: 12, height: 12))
        ctx.move(to: CGPoint(x: 13.5, y: 13.5)); ctx.addLine(to: CGPoint(x: 20, y: 20)); ctx.strokePath()
    }
    static let heart = draw { ctx in
        let p = UIBezierPath()
        p.move(to: CGPoint(x: 12, y: 20))
        p.addCurve(to: CGPoint(x: 12, y: 7), controlPoint1: CGPoint(x: 0, y: 12), controlPoint2: CGPoint(x: 6, y: 0))
        p.addCurve(to: CGPoint(x: 12, y: 20), controlPoint1: CGPoint(x: 18, y: 0), controlPoint2: CGPoint(x: 24, y: 12))
        ctx.addPath(p.cgPath); ctx.fillPath()
    }
    static let arrow = draw { ctx in
        ctx.move(to: CGPoint(x: 4, y: 12)); ctx.addLine(to: CGPoint(x: 20, y: 12))
        ctx.move(to: CGPoint(x: 14, y: 6)); ctx.addLine(to: CGPoint(x: 20, y: 12)); ctx.addLine(to: CGPoint(x: 14, y: 18))
        ctx.strokePath()
    }
    static let cart = draw { ctx in
        ctx.move(to: CGPoint(x: 2, y: 4)); ctx.addLine(to: CGPoint(x: 6, y: 4))
        ctx.addLine(to: CGPoint(x: 8, y: 15)); ctx.addLine(to: CGPoint(x: 19, y: 15)); ctx.addLine(to: CGPoint(x: 21, y: 7))
        ctx.addLine(to: CGPoint(x: 7, y: 7)); ctx.strokePath()
        ctx.fillEllipse(in: CGRect(x: 8, y: 18, width: 3, height: 3))
        ctx.fillEllipse(in: CGRect(x: 16, y: 18, width: 3, height: 3))
    }
    static let gift = draw { ctx in
        ctx.stroke(CGRect(x: 4, y: 9, width: 16, height: 11))
        ctx.stroke(CGRect(x: 3, y: 6, width: 18, height: 3))
        ctx.move(to: CGPoint(x: 12, y: 6)); ctx.addLine(to: CGPoint(x: 12, y: 20)); ctx.strokePath()
    }
    static let share = draw { ctx in
        ctx.move(to: CGPoint(x: 12, y: 3)); ctx.addLine(to: CGPoint(x: 12, y: 15))
        ctx.move(to: CGPoint(x: 8, y: 7)); ctx.addLine(to: CGPoint(x: 12, y: 3)); ctx.addLine(to: CGPoint(x: 16, y: 7))
        ctx.move(to: CGPoint(x: 6, y: 11)); ctx.addLine(to: CGPoint(x: 4, y: 11)); ctx.addLine(to: CGPoint(x: 4, y: 21))
        ctx.addLine(to: CGPoint(x: 20, y: 21)); ctx.addLine(to: CGPoint(x: 20, y: 11)); ctx.addLine(to: CGPoint(x: 18, y: 11))
        ctx.strokePath()
    }

    /// Draws a 24×24 template image, so it takes the button's tint colour.
    private static func draw(_ body: (CGContext) -> Void) -> UIImage {
        let renderer = UIGraphicsImageRenderer(size: CGSize(width: 24, height: 24))
        let image = renderer.image { context in
            let ctx = context.cgContext
            UIColor.black.setStroke()
            UIColor.black.setFill()
            ctx.setLineWidth(2)
            ctx.setLineCap(.round)
            ctx.setLineJoin(.round)
            body(ctx)
        }
        return image.withRenderingMode(.alwaysTemplate)
    }
}

// MARK: - Supporting views

/// A plain UIView that runs `onTap` when tapped, or when activated by VoiceOver.
private final class TappableView: UIView {
    var onTap: (() -> Void)?

    override init(frame: CGRect) {
        super.init(frame: frame)
        addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(tapped)))
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    @objc private func tapped() { onTap?() }

    override func accessibilityActivate() -> Bool {
        onTap?()
        return true
    }
}

/// A label with inner padding, used for the toast.
private final class PaddedLabel: UILabel {
    private let insets = UIEdgeInsets(top: 10, left: 16, bottom: 10, right: 16)

    override func drawText(in rect: CGRect) {
        super.drawText(in: rect.inset(by: insets))
    }

    override var intrinsicContentSize: CGSize {
        let size = super.intrinsicContentSize
        return CGSize(width: size.width + insets.left + insets.right,
                      height: size.height + insets.top + insets.bottom)
    }
}
