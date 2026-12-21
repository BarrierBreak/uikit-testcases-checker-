//
//  AccessibleNamePassViewController.swift
//  A11yInspect – UIKit fixtures
//
//  PASS fixtures for "Button provided with an accessible name".
//  WCAG 2.1 SC 4.1.2 Name, Role, Value (Level A) and
//  SC 2.5.3 Label in Name (Level A).
//
//  Every button on this screen HAS a valid accessible name. The cases cover
//  the different ways UIKit can give a button its name, so the rule can be
//  checked against each one. There are no failing cases in this file.
//  Where a button shows text, its accessible name contains that visible text.
//
//  All buttons are on THIS screen (scrolls on smaller phones), and every
//  button works: tapping it shows a short toast with its name.
//
//  Elements covered (21):
//    NAME-PASS-01  UIButton, title from UIButton.Configuration              "Save"
//    NAME-PASS-02  UIButton (.system), legacy setTitle(_:for:)              "Cancel"
//    NAME-PASS-03  UIButton, attributed title                               "Continue"
//    NAME-PASS-04  UIButton, icon + title                                   "Add to cart"
//    NAME-PASS-05  UIButton, title + subtitle                               "Upgrade, ₹199 per month"
//    NAME-PASS-06  UIButton, icon only + accessibilityLabel                 "Search"
//    NAME-PASS-07  UIButton, icon only (xmark) + accessibilityLabel         "Close"
//    NAME-PASS-08  UIButton, short visible text + longer label
//                  that starts with the visible text                       "Buy" → "Buy now"
//    NAME-PASS-09  UIButton, emoji + text                                   "🛒 Cart" → "Cart"
//    NAME-PASS-10  UIButton, long multi-line title                          "Download your full statement…"
//    NAME-PASS-11  UIButton, non-English title + accessibilityLanguage      "Continuar" (es-ES)
//    NAME-PASS-12  UIButton, name + accessibilityUserInputLabels
//                  (extra Voice Control names)                             "Settings"
//    NAME-PASS-13  UIButton, pull-down menu (showsMenuAsPrimaryAction)      "Sort"
//    NAME-PASS-14  Custom UIView, .button trait + accessibilityLabel        "Gift wrap"
//    NAME-PASS-15  Custom UIView with a child UILabel, name taken from
//                  the child's text                                         "View offers"
//    NAME-PASS-16  UIBarButtonItem, title                                   "Edit"
//    NAME-PASS-17  UIBarButtonItem, system item (.add), name from the system "Add"
//    NAME-PASS-18  UIBarButtonItem, image + accessibilityLabel              "Share"
//
//  Name + hint (the name is in accessibilityLabel; the hint only adds how to use it):
//    NAME-PASS-19  UIButton, icon only, label "Search" + hint "Opens the search screen"
//    NAME-PASS-20  Custom UIView, label "Gift wrap" + hint "Adds gift wrapping to your order"
//    NAME-PASS-21  UIBarButtonItem, image, label "Delete" + hint "Removes the selected items"
//

import UIKit

final class AccessibleNamePassViewController: UIViewController {

    private let scrollView = UIScrollView()
    private let stack = UIStackView()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "NamePass"
        view.backgroundColor = .systemBackground
        view.accessibilityIdentifier = "AccessibleNamePass.root"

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

        // 01 — Title from UIButton.Configuration.
        var c01 = UIButton.Configuration.filled()
        c01.title = "Save"
        addRow("01 Configuration title", makeButton(c01, id: "NAME-PASS-01"))

        // 02 — Legacy .system button with setTitle(_:for:).
        let b02 = UIButton(type: .system)
        b02.setTitle("Cancel", for: .normal)
        b02.accessibilityIdentifier = "NAME-PASS-02"
        b02.addAction(toastAction("Cancel"), for: .primaryActionTriggered)
        addRow("02 setTitle(_:for:)", b02)

        // 03 — Attributed title.
        var c03 = UIButton.Configuration.bordered()
        c03.attributedTitle = AttributedString("Continue",
                                               attributes: AttributeContainer([.font: UIFont.boldSystemFont(ofSize: 17)]))
        addRow("03 Attributed title", makeButton(c03, id: "NAME-PASS-03"))

        // 04 — Icon + title.
        var c04 = UIButton.Configuration.filled()
        c04.title = "Add to cart"
        c04.image = UIImage(systemName: "cart.badge.plus")
        c04.imagePadding = 6
        addRow("04 Icon + title", makeButton(c04, id: "NAME-PASS-04"))

        // 05 — Title + subtitle.
        var c05 = UIButton.Configuration.filled()
        c05.title = "Upgrade"
        c05.subtitle = "₹199 per month"
        c05.titleAlignment = .center
        addRow("05 Title + subtitle", makeButton(c05, id: "NAME-PASS-05"))

        // 06 — Icon only, with accessibilityLabel.
        var c06 = UIButton.Configuration.plain()
        c06.image = UIImage(systemName: "magnifyingglass")
        let b06 = makeButton(c06, id: "NAME-PASS-06", name: "Search")
        b06.accessibilityLabel = "Search"
        addRow("06 Icon only + label", b06)

        // 07 — Icon only (xmark), with accessibilityLabel.
        var c07 = UIButton.Configuration.plain()
        c07.image = UIImage(systemName: "xmark")
        let b07 = makeButton(c07, id: "NAME-PASS-07", name: "Close")
        b07.accessibilityLabel = "Close"
        addRow("07 Close icon + label", b07)

        // 08 — Short visible text, longer label that starts with it (Label in Name).
        var c08 = UIButton.Configuration.filled()
        c08.title = "Buy"
        let b08 = makeButton(c08, id: "NAME-PASS-08", name: "Buy now")
        b08.accessibilityLabel = "Buy now"
        addRow("08 Label contains visible text", b08)

        // 09 — Emoji + text; the label drops the emoji but keeps the word.
        var c09 = UIButton.Configuration.bordered()
        c09.title = "🛒 Cart"
        let b09 = makeButton(c09, id: "NAME-PASS-09", name: "Cart")
        b09.accessibilityLabel = "Cart"
        addRow("09 Emoji + text", b09)

        // 10 — Long, multi-line title.
        var c10 = UIButton.Configuration.bordered()
        c10.title = "Download your full statement for the last 12 months"
        c10.titleLineBreakMode = .byWordWrapping
        let b10 = makeButton(c10, id: "NAME-PASS-10")
        b10.titleLabel?.numberOfLines = 0
        addRow("10 Long title", b10)

        // 11 — Non-English title with its language declared.
        var c11 = UIButton.Configuration.filled()
        c11.title = "Continuar"
        let b11 = makeButton(c11, id: "NAME-PASS-11")
        b11.accessibilityLanguage = "es-ES"
        addRow("11 Non-English title", b11)

        // 12 — Name plus extra Voice Control names.
        var c12 = UIButton.Configuration.plain()
        c12.image = UIImage(systemName: "gearshape")
        c12.title = "Settings"
        let b12 = makeButton(c12, id: "NAME-PASS-12")
        b12.accessibilityUserInputLabels = ["Settings", "Preferences", "Options"]
        addRow("12 Voice Control input labels", b12)

        // 13 — Pull-down menu button.
        var c13 = UIButton.Configuration.bordered()
        c13.title = "Sort"
        c13.image = UIImage(systemName: "arrow.up.arrow.down")
        c13.imagePadding = 6
        let b13 = UIButton(configuration: c13)
        b13.menu = UIMenu(children: [
            UIAction(title: "Price: low to high") { [weak self] _ in self?.showToast("Sorted: price low to high") },
            UIAction(title: "Price: high to low") { [weak self] _ in self?.showToast("Sorted: price high to low") },
            UIAction(title: "Newest first") { [weak self] _ in self?.showToast("Sorted: newest first") }
        ])
        b13.showsMenuAsPrimaryAction = true
        b13.accessibilityIdentifier = "NAME-PASS-13"
        addRow("13 Pull-down menu", b13)

        // 14 — Custom UIView with .button trait and accessibilityLabel.
        let v14 = TappableView()
        v14.backgroundColor = .secondarySystemBackground
        v14.layer.cornerRadius = 8
        let icon14 = UIImageView(image: UIImage(systemName: "gift"))
        icon14.tintColor = .label
        pin(icon14, in: v14, inset: 10)
        v14.isAccessibilityElement = true
        v14.accessibilityTraits = .button
        v14.accessibilityLabel = "Gift wrap"
        v14.accessibilityIdentifier = "NAME-PASS-14"
        v14.onTap = { [weak self] in self?.showToast("Gift wrap tapped") }
        v14.widthAnchor.constraint(equalToConstant: 44).isActive = true
        v14.heightAnchor.constraint(equalToConstant: 44).isActive = true
        addRow("14 Custom view + label", v14)

        // 15 — Custom UIView; name taken from its child label's text.
        let v15 = TappableView()
        v15.backgroundColor = .systemBlue.withAlphaComponent(0.12)
        v15.layer.cornerRadius = 8
        let text15 = UILabel()
        text15.text = "View offers"
        text15.font = .preferredFont(forTextStyle: .body)
        text15.textColor = .systemBlue
        pin(text15, in: v15, inset: 10)
        v15.isAccessibilityElement = true
        v15.accessibilityTraits = .button
        v15.accessibilityLabel = text15.text
        v15.accessibilityIdentifier = "NAME-PASS-15"
        v15.onTap = { [weak self] in self?.showToast("View offers tapped") }
        addRow("15 Custom view, name from child text", v15)

        // 16–18 — Bar button items in a toolbar.
        let toolbar = UIToolbar()
        let edit = UIBarButtonItem(title: "Edit", image: nil, primaryAction: toastAction("Edit"), menu: nil)
        edit.accessibilityIdentifier = "NAME-PASS-16"
        let add = UIBarButtonItem(systemItem: .add, primaryAction: toastAction("Add"), menu: nil)
        add.accessibilityIdentifier = "NAME-PASS-17"
        let share = UIBarButtonItem(title: nil, image: UIImage(systemName: "square.and.arrow.up"), primaryAction: toastAction("Share"), menu: nil)
        share.accessibilityLabel = "Share"
        share.accessibilityIdentifier = "NAME-PASS-18"
        toolbar.items = [edit, .flexibleSpace(), add, .flexibleSpace(), share]
        toolbar.accessibilityIdentifier = "NAME-PASS-toolbar"
        stack.addArrangedSubview(caption("16 Bar item title · 17 System item · 18 Image + label"))
        stack.addArrangedSubview(toolbar)

        // ── Name + hint cases ─────────────────────────────────────────────
        // The name is in accessibilityLabel; the hint only adds extra help.

        // 19 — Icon only: label is the name, hint explains what happens.
        var c19 = UIButton.Configuration.plain()
        c19.image = UIImage(systemName: "magnifyingglass")
        let b19 = makeButton(c19, id: "NAME-PASS-19", name: "Search")
        b19.accessibilityLabel = "Search"
        b19.accessibilityHint = "Opens the search screen"
        addRow("19 Icon only: label + hint", b19)

        // 20 — Custom view: label is the name, plus a hint.
        let v20 = TappableView()
        v20.backgroundColor = .secondarySystemBackground
        v20.layer.cornerRadius = 8
        let icon20 = UIImageView(image: UIImage(systemName: "gift"))
        icon20.tintColor = .label
        pin(icon20, in: v20, inset: 10)
        v20.isAccessibilityElement = true
        v20.accessibilityTraits = .button
        v20.accessibilityLabel = "Gift wrap"
        v20.accessibilityHint = "Adds gift wrapping to your order"
        v20.accessibilityIdentifier = "NAME-PASS-20"
        v20.onTap = { [weak self] in self?.showToast("Gift wrap tapped") }
        v20.widthAnchor.constraint(equalToConstant: 44).isActive = true
        v20.heightAnchor.constraint(equalToConstant: 44).isActive = true
        addRow("20 Custom view: label + hint", v20)

        // 21 — Toolbar image item: label is the name, plus a hint.
        let hintToolbar = UIToolbar()
        let delete = UIBarButtonItem(title: nil, image: UIImage(systemName: "trash"),
                                     primaryAction: toastAction("Delete"), menu: nil)
        delete.accessibilityLabel = "Delete"
        delete.accessibilityHint = "Removes the selected items"
        delete.accessibilityIdentifier = "NAME-PASS-21"
        hintToolbar.items = [delete, .flexibleSpace()]
        hintToolbar.accessibilityIdentifier = "NAME-PASS-hintToolbar"
        stack.addArrangedSubview(caption("21 Toolbar image: label + hint"))
        stack.addArrangedSubview(hintToolbar)
    }

    // MARK: - Builders

    /// A configuration button that shows a toast with its name when tapped.
    private func makeButton(_ config: UIButton.Configuration, id: String, name: String? = nil) -> UIButton {
        let toastName = name ?? config.title ?? "Button"
        let button = UIButton(configuration: config, primaryAction: toastAction(toastName))
        button.accessibilityIdentifier = id
        button.heightAnchor.constraint(greaterThanOrEqualToConstant: 44).isActive = true
        return button
    }

    private func toastAction(_ name: String) -> UIAction {
        UIAction { [weak self] _ in self?.showToast("\(name) tapped") }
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
