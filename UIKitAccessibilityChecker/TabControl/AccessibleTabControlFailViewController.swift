//
//  AccessibleTabControlFailViewController.swift
//  A11yInspect – UIKit fixtures
//
//  FAIL fixtures for "Segmented control segments missing a valid name".
//  WCAG 2.1 SC 4.1.2 Name, Role, Value (Level A) and
//  SC 1.1.1 Non-text Content (Level A).
//
//  Rule: every segment needs an accessible name that tells a VoiceOver user
//  what choosing it does. A missing, empty, blank, generic, file-name or
//  symbol-only name fails. One unnamed segment is enough to fail the control.
//
//  For image segments, the name comes from the UIImage's accessibilityLabel;
//  in this file it is missing or bad. Most icons are drawn in code, because
//  iOS can guess a name for some SF Symbols, which would hide the failure.
//  Case 04 uses real SF Symbols on purpose, to check how the scanner treats
//  that guessed name.
//
//  All controls are on THIS screen (scrolls on smaller phones) and work:
//  choosing a segment shows a short toast.
//
//  Elements covered (14):
//    SEG-FAIL-01  Drawn icons, no image labels                    → Fail (no name)
//    SEG-FAIL-02  Empty titles "" / ""                            → Fail (no name)
//    SEG-FAIL-03  Titles of spaces only "  " / "  "               → Fail (blank name)
//    SEG-FAIL-04  SF Symbol icons, no image labels                → Fail (no name set; iOS may guess one)
//    SEG-FAIL-05  Images labelled with file names
//                 "ic_list.png" / "ic_grid.png"                   → Fail (file name as name)
//    SEG-FAIL-06  Generic titles "Segment 1" / "Segment 2"        → Fail (generic name)
//    SEG-FAIL-07  Colour swatch images, no labels                 → Fail (no name)
//    SEG-FAIL-08  Built from UIActions with icons, empty titles   → Fail (no name)
//    SEG-FAIL-09  Mixed: "All" has a title, icon segment
//                 has no label                                    → Fail (one segment unnamed)
//    SEG-FAIL-10  Symbol-only titles "‹" / "›"                    → Fail (symbol, not a name)
//    SEG-CTRL-11  Text titles "On" / "Off"                        → no row
//
//  Name put in the HINT instead of the label:
//    SEG-FAIL-12  Drawn icons, names only in the image hints
//                 "List view" / "Grid view", no image labels          → Fail (name in hint)
//    SEG-FAIL-13  Unlabelled drawn icons; the control has a hint
//                 "Choose list or grid view" but no segment names     → Fail (segments unnamed)
//    SEG-FAIL-14  Colour swatches, names only in the image hints
//                 "Red" / "Blue", no image labels                     → Fail (name in hint)
//


import UIKit

final class AccessibleTabControlFailViewController: UIViewController {

    private let scrollView = UIScrollView()
    private let stack = UIStackView()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "SegmentedNameFail"
        view.backgroundColor = .systemBackground
        view.accessibilityIdentifier = "AccessibleSegmentedNameFail.root"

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

        // 01 — ❌ FAIL: drawn icons with no image labels.
        addRow("01 Drawn icons, no labels", makeSegmented([
            labelled(Icons.list, nil),
            labelled(Icons.grid, nil)
        ], id: "SEG-FAIL-01"))

        // 02 — ❌ FAIL: empty titles.
        let empty = makeSegmented(["", ""], id: "SEG-FAIL-02")
        addRow("02 Empty titles", empty)

        // 03 — ❌ FAIL: titles of spaces only.
        addRow("03 Titles of spaces only", makeSegmented(["  ", "  "], id: "SEG-FAIL-03"))

        // 04 — ❌ FAIL: real SF Symbols with no labels (iOS may guess a name).
        addRow("04 SF Symbol icons, no labels", makeSegmented([
            symbol("list.bullet"),
            symbol("square.grid.2x2")
        ], id: "SEG-FAIL-04"))

        // 05 — ❌ FAIL: image labels are file names.
        addRow("05 File names as labels", makeSegmented([
            labelled(Icons.list, "ic_list.png"),
            labelled(Icons.grid, "ic_grid.png")
        ], id: "SEG-FAIL-05"))

        // 06 — ❌ FAIL: generic titles that say nothing about the choice.
        addRow("06 Generic titles", makeSegmented(["Segment 1", "Segment 2"], id: "SEG-FAIL-06"))

        // 07 — ❌ FAIL: colour swatch images with no labels.
        addRow("07 Colour swatches, no labels", makeSegmented([
            swatch(.systemRed),
            swatch(.systemBlue),
            swatch(.systemGreen)
        ], id: "SEG-FAIL-07"))

        // 08 — ❌ FAIL: UIAction segments with icons and empty titles.
        addRow("08 UIAction segments, empty titles", makeActionSegmented([
            (title: "", image: Icons.map, toast: "Map"),
            (title: "", image: Icons.rows, toast: "List")
        ], id: "SEG-FAIL-08"))

        // 09 — ❌ FAIL: one segment has a title, the icon segment has no label.
        addRow("09 Text + unlabelled icon", makeSegmented([
            "All",
            labelled(Icons.list, nil)
        ], id: "SEG-FAIL-09"))

        // 10 — ❌ FAIL: symbol-only titles; VoiceOver reads the character names.
        addRow("10 Symbol-only titles", makeSegmented(["‹", "›"], id: "SEG-FAIL-10"))

        // 11 — Control: clear text titles.
        addRow("11 Control", makeSegmented(["On", "Off"], id: "SEG-CTRL-11"))

        // ── Name in the hint instead of the label ─────────────────────────

        // 12 — ❌ FAIL: segment names are only in the image hints.
        addRow("12 Icons: names in hints, no labels", makeSegmented([
            named(Icons.list, label: nil, hint: "List view"),
            named(Icons.grid, label: nil, hint: "Grid view")
        ], id: "SEG-FAIL-12"))

        // 13 — ❌ FAIL: the control has a hint, but the segments have no names.
        let hintedControl = makeSegmented([
            labelled(Icons.list, nil),
            labelled(Icons.grid, nil)
        ], id: "SEG-FAIL-13")
        hintedControl.accessibilityHint = "Choose list or grid view"
        addRow("13 Control hint, segments unnamed", hintedControl)

        // 14 — ❌ FAIL: colour swatch names are only in the image hints.
        addRow("14 Swatches: names in hints, no labels", makeSegmented([
            named(swatch(.systemRed), label: nil, hint: "Red"),
            named(swatch(.systemBlue), label: nil, hint: "Blue")
        ], id: "SEG-FAIL-14"))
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
