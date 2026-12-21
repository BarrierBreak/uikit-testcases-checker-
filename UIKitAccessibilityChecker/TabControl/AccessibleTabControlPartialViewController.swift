//
//  AccessibleTabControlPartialViewController.swift
//  A11yInspect – UIKit fixtures
//
//  PARTIAL fixtures for "Segmented control segment names": the same screen
//  mixes controls whose segments all have a valid name (pass) and controls
//  with unnamed segments (fail).
//  WCAG 2.1 SC 4.1.2 Name, Role, Value (Level A) and
//  SC 1.1.1 Non-text Content (Level A).
//
//  Pass and fail cases alternate, and each pass case is the fixed version of
//  the fail case next to it, so the scanner has to tell them apart on the
//  same screen. Icons are drawn in code so iOS cannot guess a name for them.
//
//  All controls are on THIS screen (scrolls on smaller phones) and work:
//  choosing a segment shows a short toast.
//
//  Elements covered (14 — 7 pass, 7 fail):
//    SEG-PART-01-PASS  Text titles "Day" / "Week"                          → Pass
//    SEG-PART-02-FAIL  Empty titles "" / ""                                → Fail (no name)
//    SEG-PART-03-PASS  Drawn icons + image labels "List view" / "Grid view" → Pass
//    SEG-PART-04-FAIL  Same drawn icons, no image labels                   → Fail (no name)
//    SEG-PART-05-PASS  Colour swatches + labels "Red" / "Blue"             → Pass
//    SEG-PART-06-FAIL  Same colour swatches, no labels                     → Fail (no name)
//    SEG-PART-07-PASS  UIAction segments with titles "Map" / "List"        → Pass
//    SEG-PART-08-FAIL  Same UIAction segments, empty titles                → Fail (no name)
//    SEG-PART-09-PASS  Mixed: "All" + labelled icon "Favourites"           → Pass
//    SEG-PART-10-FAIL  Mixed: "All" + unlabelled icon                      → Fail (one segment unnamed)
//
//  Name in the label + hint (pass) vs. name only in the hint (fail):
//    SEG-PART-11-PASS  Drawn icons, labels "List view" / "Grid view" + hints   → Pass
//    SEG-PART-12-FAIL  Same icons, names only in hints, no labels              → Fail (name in hint)
//    SEG-PART-13-PASS  Labelled icons + control hint                           → Pass
//    SEG-PART-14-FAIL  Unlabelled icons + control hint                         → Fail (segments unnamed)
//


import UIKit

final class AccessibleTabControlPartialViewController: UIViewController {

    private let scrollView = UIScrollView()
    private let stack = UIStackView()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "SegmentedNamePartial"
        view.backgroundColor = .systemBackground
        view.accessibilityIdentifier = "AccessibleSegmentedNamePartial.root"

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

        // 01 — ✅ PASS: text titles.
        addRow("01 ✅ Text titles", makeSegmented(["Day", "Week"], id: "SEG-PART-01-PASS"))

        // 02 — ❌ FAIL: empty titles.
        addRow("02 ❌ Empty titles", makeSegmented(["", ""], id: "SEG-PART-02-FAIL"))

        // 03 — ✅ PASS: drawn icons with image labels.
        addRow("03 ✅ Drawn icons + labels", makeSegmented([
            labelled(Icons.list, "List view"),
            labelled(Icons.grid, "Grid view")
        ], id: "SEG-PART-03-PASS"))

        // 04 — ❌ FAIL: same drawn icons, no image labels.
        addRow("04 ❌ Drawn icons, no labels", makeSegmented([
            labelled(Icons.list, nil),
            labelled(Icons.grid, nil)
        ], id: "SEG-PART-04-FAIL"))

        // 05 — ✅ PASS: colour swatches with labels.
        addRow("05 ✅ Colour swatches + labels", makeSegmented([
            labelled(swatch(.systemRed), "Red"),
            labelled(swatch(.systemBlue), "Blue")
        ], id: "SEG-PART-05-PASS"))

        // 06 — ❌ FAIL: same colour swatches, no labels.
        addRow("06 ❌ Colour swatches, no labels", makeSegmented([
            swatch(.systemRed),
            swatch(.systemBlue)
        ], id: "SEG-PART-06-FAIL"))

        // 07 — ✅ PASS: UIAction segments with titles.
        addRow("07 ✅ UIAction segments with titles", makeActionSegmented([
            (title: "Map", image: Icons.map, toast: "Map"),
            (title: "List", image: Icons.rows, toast: "List")
        ], id: "SEG-PART-07-PASS"))

        // 08 — ❌ FAIL: same UIAction segments, empty titles.
        addRow("08 ❌ UIAction segments, empty titles", makeActionSegmented([
            (title: "", image: Icons.map, toast: "Map"),
            (title: "", image: Icons.rows, toast: "List")
        ], id: "SEG-PART-08-FAIL"))

        // 09 — ✅ PASS: text segment + labelled icon segment.
        addRow("09 ✅ Text + labelled icon", makeSegmented([
            "All",
            labelled(Icons.list, "Favourites")
        ], id: "SEG-PART-09-PASS"))

        // 10 — ❌ FAIL: text segment + unlabelled icon segment.
        addRow("10 ❌ Text + unlabelled icon", makeSegmented([
            "All",
            labelled(Icons.list, nil)
        ], id: "SEG-PART-10-FAIL"))

        // ── Name in label + hint (pass) vs. name only in hint (fail) ──────

        // 11 — ✅ PASS: labels are the names, hints add help.
        addRow("11 ✅ Icons: labels + hints", makeSegmented([
            named(Icons.list, label: "List view", hint: "Shows items as a list"),
            named(Icons.grid, label: "Grid view", hint: "Shows items as a grid")
        ], id: "SEG-PART-11-PASS"))

        // 12 — ❌ FAIL: same icons, names only in hints.
        addRow("12 ❌ Icons: names in hints, no labels", makeSegmented([
            named(Icons.list, label: nil, hint: "List view"),
            named(Icons.grid, label: nil, hint: "Grid view")
        ], id: "SEG-PART-12-FAIL"))

        // 13 — ✅ PASS: labelled segments, plus a hint on the control.
        let good = makeSegmented([
            labelled(Icons.map, "Map"),
            labelled(Icons.rows, "List")
        ], id: "SEG-PART-13-PASS")
        good.accessibilityHint = "Changes how results are shown"
        addRow("13 ✅ Labelled icons + control hint", good)

        // 14 — ❌ FAIL: same control hint, but the segments have no names.
        let bad = makeSegmented([
            labelled(Icons.map, nil),
            labelled(Icons.rows, nil)
        ], id: "SEG-PART-14-FAIL")
        bad.accessibilityHint = "Changes how results are shown"
        addRow("14 ❌ Unlabelled icons + control hint", bad)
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
