//
//  AccessibleTabControlPassViewController.swift
//  A11yInspect – UIKit fixtures
//
//  PASS fixtures for "Segmented control segments provided with a name".
//  WCAG 2.1 SC 4.1.2 Name, Role, Value (Level A) and
//  SC 1.1.1 Non-text Content (Level A).
//
//  Every segment on this screen HAS a valid accessible name. The cases cover
//  the different ways UIKit gives a segment its name: text titles, SF Symbol
//  icons, drawn icons, "photo"-style colour images, mixed text + image, and
//  segments built from UIActions. There are no failing cases in this file.
//
//  For image segments, the name comes from the UIImage's accessibilityLabel,
//  which UISegmentedControl reads for that segment.
//
//  All controls are on THIS screen (scrolls on smaller phones) and work:
//  choosing a segment shows a short toast with its name.
//
//  Elements covered (12):
//    SEG-PASS-01  Text titles                         "Day" / "Week" / "Month"
//    SEG-PASS-02  SF Symbol icons + image labels      "List view" / "Grid view"
//    SEG-PASS-03  Drawn icons + image labels          "Map" / "List"
//    SEG-PASS-04  Colour swatch images + labels       "Red" / "Blue" / "Green"
//    SEG-PASS-05  Mixed: text segment + labelled icon "All" / "Favourites"
//    SEG-PASS-06  Built from UIActions (title + icon) "Map" / "Satellite"
//    SEG-PASS-07  Non-English titles + accessibilityLanguage (hi-IN)  "दिन" / "सप्ताह"
//    SEG-PASS-08  Text titles + a label for the whole control         "Delivery slot": "Morning" / "Evening"
//    SEG-PASS-09  Long titles, widths fit the content "Recommended" / "Price: low to high"
//    SEG-PASS-10  Emoji + text titles                 "🔥 Hot" / "🆕 New"
//
//  Name + hint (the name is in the label; the hint only adds how to use it):
//    SEG-PASS-11  Drawn icons with image labels "List view" / "Grid view"
//                 + a hint on the control "Changes how results are shown"
//    SEG-PASS-12  Drawn icons with image labels "Map" / "List"
//                 + a hint on each image ("Shows results on a map" / "Shows results as a list")
//


import UIKit

final class AccessibleTabControlPassViewController: UIViewController {

    private let scrollView = UIScrollView()
    private let stack = UIStackView()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "SegmentedNamePass"
        view.backgroundColor = .systemBackground
        view.accessibilityIdentifier = "AccessibleSegmentedNamePass.root"

        scrollView.translatesAutoresizingMaskIntoConstraints = false
        stack.axis = .vertical
        stack.spacing = 12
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

        // 01 — Text titles.
        addRow("01 Text titles", makeSegmented(["Day", "Week", "Month"], id: "SEG-PASS-01"))

        // 02 — SF Symbol icons, each image has an accessibilityLabel.
        addRow("02 SF Symbol icons + labels", makeSegmented([
            labelled(symbol("list.bullet"), "List view"),
            labelled(symbol("square.grid.2x2"), "Grid view")
        ], id: "SEG-PASS-02"))

        // 03 — Drawn icons, each image has an accessibilityLabel.
        addRow("03 Drawn icons + labels", makeSegmented([
            labelled(Icons.map, "Map"),
            labelled(Icons.rows, "List")
        ], id: "SEG-PASS-03"))

        // 04 — Colour swatch images ("photo"-style), each with a label.
        addRow("04 Colour swatches + labels", makeSegmented([
            labelled(swatch(.systemRed), "Red"),
            labelled(swatch(.systemBlue), "Blue"),
            labelled(swatch(.systemGreen), "Green")
        ], id: "SEG-PASS-04"))

        // 05 — Mixed: one text segment, one labelled icon segment.
        addRow("05 Text + labelled icon", makeSegmented([
            "All",
            labelled(symbol("heart.fill"), "Favourites")
        ], id: "SEG-PASS-05"))

        // 06 — Built from UIActions: the action title is the segment's name.
        addRow("06 UIAction segments (title + icon)", makeActionSegmented([
            (title: "Map", image: Icons.map, toast: "Map"),
            (title: "Satellite", image: symbol("globe"), toast: "Satellite")
        ], id: "SEG-PASS-06"))

        // 07 — Non-English titles with the language declared.
        let hindi = makeSegmented(["दिन", "सप्ताह"], id: "SEG-PASS-07")
        hindi.accessibilityLanguage = "hi-IN"
        addRow("07 Hindi titles + hi-IN", hindi)

        // 08 — Text titles, plus a label for the whole control.
        let slot = makeSegmented(["Morning", "Evening"], id: "SEG-PASS-08")
        slot.accessibilityLabel = "Delivery slot"
        addRow("08 Titles + control label", slot)

        // 09 — Long titles, segment widths sized to their text.
        let sort = makeSegmented(["Recommended", "Price: low to high"], id: "SEG-PASS-09")
        sort.apportionsSegmentWidthsByContent = true
        addRow("09 Long titles", sort)

        // 10 — Emoji + text titles.
        addRow("10 Emoji + text", makeSegmented(["🔥 Hot", "🆕 New"], id: "SEG-PASS-10"))

        // ── Name + hint cases ─────────────────────────────────────────────

        // 11 — Labelled icon segments, plus a hint on the whole control.
        let layout = makeSegmented([
            labelled(Icons.list, "List view"),
            labelled(Icons.grid, "Grid view")
        ], id: "SEG-PASS-11")
        layout.accessibilityHint = "Changes how results are shown"
        addRow("11 Labelled icons + control hint", layout)

        // 12 — Labelled icon segments, each image also has a hint.
        addRow("12 Labelled icons + image hints", makeSegmented([
            named(Icons.map, label: "Map", hint: "Shows results on a map"),
            named(Icons.rows, label: "List", hint: "Shows results as a list")
        ], id: "SEG-PASS-12"))
    }

    // MARK: - Builders

    /// A segmented control from titles and/or images. Shows a toast when a
    /// segment is chosen.
    private func makeSegmented(_ items: [Any], id: String) -> UISegmentedControl {
        let segmented = UISegmentedControl(items: items)
        segmented.selectedSegmentIndex = 0
        segmented.accessibilityIdentifier = id
        segmented.addAction(UIAction { [weak self, weak segmented] _ in
            guard let segmented else { return }
            let i = segmented.selectedSegmentIndex
            let name = segmented.titleForSegment(at: i).flatMap { $0.trimmingCharacters(in: .whitespaces).isEmpty ? nil : $0 }
                ?? segmented.imageForSegment(at: i)?.accessibilityLabel
                ?? "Segment \(i + 1)"
            self?.showToast("\(name) selected")
        }, for: .valueChanged)
        return segmented
    }

    /// A segmented control built from UIActions (iOS 14+). Each action shows a toast.
    private func makeActionSegmented(_ items: [(title: String, image: UIImage?, toast: String)], id: String) -> UISegmentedControl {
        let actions = items.map { item in
            UIAction(title: item.title, image: item.image) { [weak self] _ in self?.showToast("\(item.toast) selected") }
        }
        let segmented = UISegmentedControl(frame: .zero, actions: actions)
        segmented.selectedSegmentIndex = 0
        segmented.accessibilityIdentifier = id
        return segmented
    }

    /// Returns a NEW copy of the image with the given accessibility label (or none).
    /// The image is redrawn so the label never leaks onto a shared/cached image.
    private func labelled(_ image: UIImage, _ label: String?) -> UIImage {
        let renderer = UIGraphicsImageRenderer(size: image.size)
        let copy = renderer.image { _ in image.draw(at: .zero) }
            .withRenderingMode(image.renderingMode == .alwaysOriginal ? .alwaysOriginal : .alwaysTemplate)
        copy.accessibilityLabel = label
        return copy
    }

    private func symbol(_ name: String) -> UIImage {
        UIImage(systemName: name, withConfiguration: UIImage.SymbolConfiguration(pointSize: 15, weight: .semibold))!
    }

    /// A small filled colour circle, drawn in its own colour (a "photo"-style image).
    private func swatch(_ color: UIColor) -> UIImage {
        let renderer = UIGraphicsImageRenderer(size: CGSize(width: 18, height: 18))
        return renderer.image { _ in
            color.setFill()
            UIBezierPath(ovalIn: CGRect(x: 1, y: 1, width: 16, height: 16)).fill()
        }.withRenderingMode(.alwaysOriginal)
    }

    /// Returns a NEW copy of the image with a label and/or a hint.
    private func named(_ image: UIImage, label: String?, hint: String?) -> UIImage {
        let copy = labelled(image, label)
        copy.accessibilityHint = hint
        return copy
    }

    // MARK: - Layout

    private func addRow(_ captionText: String, _ control: UIView) {
        let label = UILabel()
        label.text = captionText
        label.font = .preferredFont(forTextStyle: .caption1)
        label.adjustsFontForContentSizeCategory = true
        label.textColor = .secondaryLabel
        label.numberOfLines = 0
        label.isAccessibilityElement = false // captions are for humans only
        let row = UIStackView(arrangedSubviews: [label, control])
        row.axis = .vertical
        row.spacing = 4
        stack.addArrangedSubview(row)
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
    static var list: UIImage { draw { ctx in
        for y in [6.0, 12.0, 18.0] {
            ctx.fillEllipse(in: CGRect(x: 3, y: y - 1.5, width: 3, height: 3))
            ctx.move(to: CGPoint(x: 9, y: y)); ctx.addLine(to: CGPoint(x: 21, y: y))
        }
        ctx.strokePath()
    } }
    static var grid: UIImage { draw { ctx in
        for (x, y) in [(3.0, 3.0), (13.0, 3.0), (3.0, 13.0), (13.0, 13.0)] {
            ctx.stroke(CGRect(x: x, y: y, width: 8, height: 8))
        }
    } }
    static var map: UIImage { draw { ctx in
        ctx.move(to: CGPoint(x: 3, y: 6)); ctx.addLine(to: CGPoint(x: 9, y: 3)); ctx.addLine(to: CGPoint(x: 15, y: 6))
        ctx.addLine(to: CGPoint(x: 21, y: 3)); ctx.addLine(to: CGPoint(x: 21, y: 18)); ctx.addLine(to: CGPoint(x: 15, y: 21))
        ctx.addLine(to: CGPoint(x: 9, y: 18)); ctx.addLine(to: CGPoint(x: 3, y: 21)); ctx.closePath()
        ctx.move(to: CGPoint(x: 9, y: 3)); ctx.addLine(to: CGPoint(x: 9, y: 18))
        ctx.move(to: CGPoint(x: 15, y: 6)); ctx.addLine(to: CGPoint(x: 15, y: 21))
        ctx.strokePath()
    } }
    static var rows: UIImage { draw { ctx in
        for y in [4.0, 10.0, 16.0] { ctx.stroke(CGRect(x: 3, y: y, width: 18, height: 4)) }
    } }

    /// Draws a 24×24 template image, so it takes the control's tint colour.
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
