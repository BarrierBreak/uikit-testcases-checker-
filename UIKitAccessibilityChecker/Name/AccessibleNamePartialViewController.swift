//
//  AccessibleNamePartialViewController.swift
//  A11yInspect – UIKit fixtures
//
//  PARTIAL fixtures for "Button accessible name": the same screen mixes
//  buttons with a valid name (pass) and buttons without one (fail).
//  WCAG 2.1 SC 4.1.2 Name, Role, Value (Level A),
//          SC 1.1.1 Non-text Content (Level A) and
//          SC 2.5.3 Label in Name (Level A).
//
//  Rule: every button needs an accessible name that tells a VoiceOver user
//  what it does, and when the button shows text, its name must contain it.
//
//  Pass and fail cases alternate, and each pass case is the fixed version of
//  the fail case next to it, so the scanner has to tell them apart on the
//  same screen.
//
//  Icon images are drawn in code (not SF Symbols), because iOS can guess a
//  name for some SF Symbols, which would hide the failures.
//
//  All buttons are on THIS screen (scrolls on smaller phones), and every
//  button works: tapping it shows a short toast saying what it did.
//
//  Elements covered (16 — 8 pass, 8 fail):
//    NAME-PART-01-PASS  UIButton, title "Save"                                 → Pass
//    NAME-PART-02-FAIL  UIButton, icon only, no accessibilityLabel             → Fail (no name)
//    NAME-PART-03-PASS  UIButton, icon only, accessibilityLabel "Search"       → Pass
//    NAME-PART-04-FAIL  UIButton, empty title "" and no label                  → Fail (no name)
//    NAME-PART-05-PASS  UIButton, icon + title "Add to cart"                   → Pass
//    NAME-PART-06-FAIL  UIButton, icon only, accessibilityLabel "Button"       → Fail (generic name)
//    NAME-PART-07-PASS  UIButton, visible "Buy", accessibilityLabel "Buy now"  → Pass (label contains visible text)
//    NAME-PART-08-FAIL  UIButton, visible "Next", accessibilityLabel
//                       "Continue to payment"                                  → Fail (label doesn't contain visible text)
//    NAME-PART-09-PASS  Custom UIView, .button trait, label "Gift wrap"        → Pass
//    NAME-PART-10-FAIL  Custom UIView, .button trait, icon only, no label      → Fail (no name)
//    NAME-PART-11-PASS  UIBarButtonItem, title "Edit"                          → Pass
//    NAME-PART-12-FAIL  UIBarButtonItem, icon only, no accessibilityLabel      → Fail (no name)
//
//  Name in the label + hint (pass) vs. name only in the hint (fail):
//    NAME-PART-13-PASS  UIButton, icon only, label "Search" + hint "Opens search"  → Pass
//    NAME-PART-14-FAIL  UIButton, icon only, hint "Search", no label               → Fail (name in hint)
//    NAME-PART-15-PASS  Custom UIView, label "Gift wrap" + hint                    → Pass
//    NAME-PART-16-FAIL  Custom UIView, hint "Gift wrap", no label                  → Fail (name in hint)
//

import UIKit

final class AccessibleNamePartialViewController: UIViewController {

    private let scrollView = UIScrollView()
    private let stack = UIStackView()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "NamePartial"
        view.backgroundColor = .systemBackground
        view.accessibilityIdentifier = "AccessibleNamePartial.root"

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

        // 01 — ✅ PASS: clear title.
        var c01 = UIButton.Configuration.filled()
        c01.title = "Save"
        addRow("01 ✅ Title \"Save\"", makeButton(c01, id: "NAME-PART-01-PASS", toast: "Saved"))

        // 02 — ❌ FAIL: icon only, no accessibilityLabel.
        addRow("02 ❌ Icon only, no label",
               iconButton(Icons.magnifier, id: "NAME-PART-02-FAIL", toast: "Search opened"))

        // 03 — ✅ PASS: same icon, with an accessibilityLabel.
        let b03 = iconButton(Icons.magnifier, id: "NAME-PART-03-PASS", toast: "Search opened")
        b03.accessibilityLabel = "Search"
        addRow("03 ✅ Icon only + label \"Search\"", b03)

        // 04 — ❌ FAIL: empty title and no label.
        var c04 = UIButton.Configuration.filled()
        c04.title = ""
        let b04 = makeButton(c04, id: "NAME-PART-04-FAIL", toast: "Submitted")
        b04.widthAnchor.constraint(equalToConstant: 120).isActive = true
        addRow("04 ❌ Empty title", b04)

        // 05 — ✅ PASS: icon + title.
        var c05 = UIButton.Configuration.filled()
        c05.title = "Add to cart"
        c05.image = Icons.cart
        c05.imagePadding = 6
        addRow("05 ✅ Icon + title", makeButton(c05, id: "NAME-PART-05-PASS", toast: "Added to cart"))

        // 06 — ❌ FAIL: generic name that says nothing about the action.
        let b06 = iconButton(Icons.heart, id: "NAME-PART-06-FAIL", toast: "Added to favourites")
        b06.accessibilityLabel = "Button"
        addRow("06 ❌ Generic label \"Button\"", b06)

        // 07 — ✅ PASS: the label starts with the visible text.
        var c07 = UIButton.Configuration.filled()
        c07.title = "Buy"
        let b07 = makeButton(c07, id: "NAME-PART-07-PASS", toast: "Bought")
        b07.accessibilityLabel = "Buy now"
        addRow("07 ✅ Visible \"Buy\", label \"Buy now\"", b07)

        // 08 — ❌ FAIL: the label does not contain the visible text "Next".
        var c08 = UIButton.Configuration.filled()
        c08.title = "Next"
        let b08 = makeButton(c08, id: "NAME-PART-08-FAIL", toast: "Going to payment")
        b08.accessibilityLabel = "Continue to payment"
        addRow("08 ❌ Visible \"Next\", label doesn't match", b08)

        // 09 — ✅ PASS: custom view with the button trait and a label.
        let v09 = TappableView()
        v09.backgroundColor = .secondarySystemBackground
        v09.layer.cornerRadius = 8
        pin(UIImageView(image: Icons.gift), in: v09, inset: 10)
        v09.isAccessibilityElement = true
        v09.accessibilityTraits = .button
        v09.accessibilityLabel = "Gift wrap"
        v09.accessibilityIdentifier = "NAME-PART-09-PASS"
        v09.onTap = { [weak self] in self?.showToast("Gift wrap added") }
        sized(v09, 44, 44)
        addRow("09 ✅ Custom view + label", v09)

        // 10 — ❌ FAIL: same custom view, no label.
        let v10 = TappableView()
        v10.backgroundColor = .secondarySystemBackground
        v10.layer.cornerRadius = 8
        pin(UIImageView(image: Icons.gift), in: v10, inset: 10)
        v10.isAccessibilityElement = true
        v10.accessibilityTraits = .button
        v10.accessibilityIdentifier = "NAME-PART-10-FAIL"
        v10.onTap = { [weak self] in self?.showToast("Gift wrap added") }
        sized(v10, 44, 44)
        addRow("10 ❌ Custom view, no label", v10)

        // 11 — ✅ PASS / 12 — ❌ FAIL: toolbar buttons.
        let toolbar = UIToolbar()
        let edit = UIBarButtonItem(title: "Edit", image: nil,
                                   primaryAction: toastAction("Edit mode on"), menu: nil)
        edit.accessibilityIdentifier = "NAME-PART-11-PASS"
        let share = UIBarButtonItem(title: nil, image: Icons.share,
                                    primaryAction: toastAction("Share sheet opened"), menu: nil)
        share.accessibilityIdentifier = "NAME-PART-12-FAIL"
        toolbar.items = [edit, .flexibleSpace(), share]
        toolbar.accessibilityIdentifier = "NAME-PART-toolbar"
        stack.addArrangedSubview(caption("11 ✅ Toolbar \"Edit\" · 12 ❌ Toolbar icon, no label"))
        stack.addArrangedSubview(toolbar)

        // ── Name in label + hint (pass) vs. name only in hint (fail) ──────

        // 13 — ✅ PASS: label is the name, hint adds help.
        let b13 = iconButton(Icons.magnifier, id: "NAME-PART-13-PASS", toast: "Search opened")
        b13.accessibilityLabel = "Search"
        b13.accessibilityHint = "Opens search"
        addRow("13 ✅ Icon: label + hint", b13)

        // 14 — ❌ FAIL: the name is only in the hint.
        let b14 = iconButton(Icons.magnifier, id: "NAME-PART-14-FAIL", toast: "Search opened")
        b14.accessibilityHint = "Search"
        addRow("14 ❌ Icon: name in hint, no label", b14)

        // 15 — ✅ PASS: custom view, label is the name, hint adds help.
        let v15 = TappableView()
        v15.backgroundColor = .secondarySystemBackground
        v15.layer.cornerRadius = 8
        pin(UIImageView(image: Icons.gift), in: v15, inset: 10)
        v15.isAccessibilityElement = true
        v15.accessibilityTraits = .button
        v15.accessibilityLabel = "Gift wrap"
        v15.accessibilityHint = "Adds gift wrapping to your order"
        v15.accessibilityIdentifier = "NAME-PART-15-PASS"
        v15.onTap = { [weak self] in self?.showToast("Gift wrap added") }
        sized(v15, 44, 44)
        addRow("15 ✅ Custom view: label + hint", v15)

        // 16 — ❌ FAIL: same custom view, the name is only in the hint.
        let v16 = TappableView()
        v16.backgroundColor = .secondarySystemBackground
        v16.layer.cornerRadius = 8
        pin(UIImageView(image: Icons.gift), in: v16, inset: 10)
        v16.isAccessibilityElement = true
        v16.accessibilityTraits = .button
        v16.accessibilityHint = "Gift wrap"
        v16.accessibilityIdentifier = "NAME-PART-16-FAIL"
        v16.onTap = { [weak self] in self?.showToast("Gift wrap added") }
        sized(v16, 44, 44)
        addRow("16 ❌ Custom view: name in hint, no label", v16)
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
