//
//  AccessibleTabControlFailViewController.swift
//  A11yInspect – UIKit fixtures
//
//  FAIL fixtures for segmented control and tab accessible names
//  (UISegmentedControl, UITabBar, custom tab strips with the .tabBar trait,
//  scrolling top tabs).
//    BB40037  Verify if accessible name specified for segmented control is descriptive (Validate)
//    BB40038  Missing accessible name for segmented control
//    BB40039  Missing accessible name for image segmented control
//  WCAG 2.1 SC 4.1.2 Name, Role, Value (Level A) and SC 1.1.1 Non-text Content (Level A).
//
//  Every case here is a failure: no segmented control on any screen has a valid name.
//
//  Layout: every case is on THIS ONE SCREEN (it scrolls), each with a small
//  caption above it, so one scan of the screen covers all of them. Tab bars
//  and scrolling tabs are shown inline at a fixed height.
//    • The screen:   "<root id>"
//    • Each control: "<case ID>"  (its tabs: "tab1", "tab2", …)
//  Choosing a segment shows a short toast ("toast") that is also announced.
//
//  Text segments are named by their titles; image segments by the image's
//  accessibilityLabel. Most icons are drawn in code so iOS cannot guess a name.
//
//  Cases:
//    SEG-FAIL-01  Empty titles "" / ""                                  → BB40038
//    SEG-FAIL-02  Titles of spaces only                                → BB40038
//    SEG-FAIL-03  Segments inserted with a nil title                   → BB40038
//    SEG-FAIL-04  Drawn icons, no image labels                         → BB40039
//    SEG-FAIL-05  SF Symbol icons, no labels (iOS may guess a name)    → BB40039
//    SEG-FAIL-06  Colour swatch images, no labels                      → BB40039
//    SEG-FAIL-07  UIAction segments with icons and empty titles        → BB40039
//    SEG-FAIL-08  Icons with names only in the image hints             → BB40039
//
//    SEG-FAIL-09  UITabBar: empty titles, no icons                    → BB40038
//    SEG-FAIL-10  UITabBar: titles of spaces only                     → BB40038
//    SEG-FAIL-11  UITabBar: drawn icons only, no labels               → BB40039
//    SEG-FAIL-12  UITabBar: icons, names only in the hint             → BB40039
//    SEG-FAIL-13  UITabBar: icons only, one with a badge, no labels   → BB40039
//    SEG-FAIL-14  Custom tab strip (.tabBar trait): empty titles      → BB40038
//    SEG-FAIL-15  Custom tab strip: icons, no labels                  → BB40039
//    SEG-FAIL-16  Scrolling top tabs: one icon tab with no name       → BB40039
//
//  Expected: BB40038 × 6, BB40039 × 10 (16 fails, no validates).
//


import UIKit

// MARK: - The screen (every case on this one screen)

final class AccessibleTabControlFailViewController: UIViewController {

    private let scrollView = UIScrollView()
    private let stack = UIStackView()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "TabControlFail"
        view.backgroundColor = .systemBackground
        view.accessibilityIdentifier = "AccessibleTabControlFail.root"

        scrollView.translatesAutoresizingMaskIntoConstraints = false
        stack.axis = .vertical
        stack.spacing = 6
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

        for segmentCase in SegmentCases.all {
            addCase(segmentCase)
        }
    }

    /// One case: a small caption (for humans only) above its control.
    private func addCase(_ segmentCase: SegmentCase) {
        let caption = UILabel()
        caption.text = "\(segmentCase.number) \(segmentCase.title)"
        caption.font = .preferredFont(forTextStyle: .caption1)
        caption.adjustsFontForContentSizeCategory = true
        caption.textColor = .secondaryLabel
        caption.numberOfLines = 0
        caption.isAccessibilityElement = false

        let control = segmentCase.build()
        control.accessibilityIdentifier = segmentCase.id
        wireSelectionToast(control)

        // Tab bars and scrolling tabs need a fixed height inside the list.
        if control is UITabBar {
            control.heightAnchor.constraint(equalToConstant: 49).isActive = true
            control.layer.borderColor = UIColor.separator.cgColor
            control.layer.borderWidth = 1
        } else if control is ScrollingTabs {
            control.heightAnchor.constraint(equalToConstant: 44).isActive = true
        }

        stack.addArrangedSubview(caption)
        stack.addArrangedSubview(control)
        stack.setCustomSpacing(18, after: control)
    }

    /// Shows a toast when a segment or tab is chosen, whatever kind of control it is.
    private func wireSelectionToast(_ control: UIView) {
        switch control {
        case let segmented as UISegmentedControl:
            segmented.selectedSegmentIndex = 0
            segmented.addAction(UIAction { [weak self, weak segmented] _ in
                guard let self, let segmented else { return }
                let i = segmented.selectedSegmentIndex
                let name = segmented.titleForSegment(at: i).flatMap { $0.trimmingCharacters(in: .whitespaces).isEmpty ? nil : $0 }
                    ?? segmented.imageForSegment(at: i)?.accessibilityLabel
                    ?? "Segment \(i + 1)"
                self.showToast("\(name) selected")
            }, for: .valueChanged)
        case let tabBar as ToastTabBar:
            tabBar.onSelect = { [weak self] name in self?.showToast("\(name) selected") }
        case let strip as TabStrip:
            strip.onSelect = { [weak self] name in self?.showToast("\(name) selected") }
        case let scrolling as ScrollingTabs:
            scrolling.strip.onSelect = { [weak self] name in self?.showToast("\(name) selected") }
        default:
            break
        }
    }

    // MARK: Toast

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

// MARK: - Cases

private struct SegmentCase {
    let number: String
    let id: String
    let title: String
    let summary: String
    let build: () -> UIView
}

private enum SegmentCases {
    static let all: [SegmentCase] = [
        SegmentCase(number: "01", id: "SEG-FAIL-01",
                    title: "Empty titles",
                    summary: "Two segments with empty titles. Expected: BB40038.",
                    build: { UISegmentedControl(items: ["", ""]) }),
        SegmentCase(number: "02", id: "SEG-FAIL-02",
                    title: "Titles of spaces only",
                    summary: "Two segments whose titles are only spaces. Expected: BB40038.",
                    build: { UISegmentedControl(items: ["  ", "  "]) }),
        SegmentCase(number: "03", id: "SEG-FAIL-03",
                    title: "Segments with no title set",
                    summary: "Segments inserted with a nil title. Expected: BB40038.",
                    build: { let control = UISegmentedControl()
                        control.insertSegment(withTitle: nil, at: 0, animated: false)
                        control.insertSegment(withTitle: nil, at: 1, animated: false)
                        return control }),
        SegmentCase(number: "04", id: "SEG-FAIL-04",
                    title: "Drawn icons, no labels",
                    summary: "Two drawn icon segments with no image labels. Expected: BB40039.",
                    build: { UISegmentedControl(items: [named(Icons.list, label: nil), named(Icons.grid, label: nil)]) }),
        SegmentCase(number: "05", id: "SEG-FAIL-05",
                    title: "SF Symbol icons, no labels",
                    summary: "Real SF Symbols with no labels; iOS may guess a name. Expected: BB40039.",
                    build: { UISegmentedControl(items: [symbol("list.bullet"), symbol("square.grid.2x2")]) }),
        SegmentCase(number: "06", id: "SEG-FAIL-06",
                    title: "Colour swatches, no labels",
                    summary: "Three colour swatch images with no labels. Expected: BB40039.",
                    build: { UISegmentedControl(items: [swatch(.systemRed), swatch(.systemBlue), swatch(.systemGreen)]) }),
        SegmentCase(number: "07", id: "SEG-FAIL-07",
                    title: "Action segments: icons, empty titles",
                    summary: "Segments built from UIActions with icons and empty titles. Expected: BB40039.",
                    build: { UISegmentedControl(frame: .zero, actions: [UIAction(title: "", image: Icons.map) { _ in }, UIAction(title: "", image: Icons.rows) { _ in }]) }),
        SegmentCase(number: "08", id: "SEG-FAIL-08",
                    title: "Icons: names only in hints",
                    summary: "Icon segments whose names are only in the image hints, no labels. Expected: BB40039.",
                    build: { UISegmentedControl(items: [named(Icons.list, label: nil, hint: "List view"), named(Icons.grid, label: nil, hint: "Grid view")]) }),
        SegmentCase(number: "09", id: "SEG-FAIL-09",
                    title: "Tab bar: empty titles",
                    summary: "Tab bar items with empty titles and no icons. Expected: BB40038.",
                    build: { makeTabBar([tabItem("", nil, tag: 0), tabItem("", nil, tag: 1), tabItem("", nil, tag: 2)]) }),
        SegmentCase(number: "10", id: "SEG-FAIL-10",
                    title: "Tab bar: titles of spaces only",
                    summary: "Tab bar items whose titles are only spaces. Expected: BB40038.",
                    build: { makeTabBar([tabItem("  ", nil, tag: 0), tabItem("  ", nil, tag: 1)]) }),
        SegmentCase(number: "11", id: "SEG-FAIL-11",
                    title: "Tab bar: icons only, no labels",
                    summary: "Drawn icon tab items with no title and no label. Expected: BB40039.",
                    build: { makeTabBar([tabItem(nil, Icons.home, tag: 0), tabItem(nil, Icons.bag, tag: 1), tabItem(nil, Icons.person, tag: 2)]) }),
        SegmentCase(number: "12", id: "SEG-FAIL-12",
                    title: "Tab bar: icons, names only in hints",
                    summary: "Icon tab items whose names are only in the hint. Expected: BB40039.",
                    build: { makeTabBar([tabItem(nil, Icons.home, tag: 0, hint: "Home"), tabItem(nil, Icons.bag, tag: 1, hint: "Orders")]) }),
        SegmentCase(number: "13", id: "SEG-FAIL-13",
                    title: "Tab bar: icon with badge, no label",
                    summary: "Icon-only tab items, one with a badge, no labels. Expected: BB40039.",
                    build: { makeTabBar([tabItem(nil, Icons.home, tag: 0), tabItem(nil, Icons.bag, tag: 1, badge: "3")]) }),
        SegmentCase(number: "14", id: "SEG-FAIL-14",
                    title: "Custom tab strip: empty titles",
                    summary: "A custom row of tabs (.tabBar trait) whose buttons have empty titles. Expected: BB40038.",
                    build: { TabStrip([StripTab(title: ""), StripTab(title: ""), StripTab(title: "")]) }),
        SegmentCase(number: "15", id: "SEG-FAIL-15",
                    title: "Custom tab strip: icons, no labels",
                    summary: "A custom row of icon tabs with no labels. Expected: BB40039.",
                    build: { TabStrip([StripTab(title: nil, image: Icons.list), StripTab(title: nil, image: Icons.grid), StripTab(title: nil, image: Icons.map)]) }),
        SegmentCase(number: "16", id: "SEG-FAIL-16",
                    title: "Scrolling top tabs: one unlabelled icon",
                    summary: "All / Photos / (icon, no name). One tab has no name. Expected: BB40039.",
                    build: { ScrollingTabs([StripTab(title: "All"), StripTab(title: "Photos"), StripTab(title: nil, image: Icons.heart)]) })
    ]
}

// MARK: - Image helpers

/// Returns a NEW copy of the image with the given label and/or hint.
/// The image is redrawn so the label never leaks onto a shared/cached image.
private func named(_ image: UIImage, label: String?, hint: String? = nil) -> UIImage {
    let renderer = UIGraphicsImageRenderer(size: image.size)
    let copy = renderer.image { _ in image.draw(at: .zero) }
        .withRenderingMode(image.renderingMode == .alwaysOriginal ? .alwaysOriginal : .alwaysTemplate)
    copy.accessibilityLabel = label
    copy.accessibilityHint = hint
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

/// Icons drawn in code, so iOS cannot guess a name for them.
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
        ctx.strokePath()
    } }
    static var rows: UIImage { draw { ctx in
        for y in [4.0, 10.0, 16.0] { ctx.stroke(CGRect(x: 3, y: y, width: 18, height: 4)) }
    } }
    static var home: UIImage { draw { ctx in
        ctx.move(to: CGPoint(x: 3, y: 11)); ctx.addLine(to: CGPoint(x: 12, y: 3)); ctx.addLine(to: CGPoint(x: 21, y: 11))
        ctx.move(to: CGPoint(x: 5, y: 10)); ctx.addLine(to: CGPoint(x: 5, y: 21)); ctx.addLine(to: CGPoint(x: 19, y: 21)); ctx.addLine(to: CGPoint(x: 19, y: 10))
        ctx.strokePath()
    } }
    static var bag: UIImage { draw { ctx in
        ctx.stroke(CGRect(x: 4, y: 8, width: 16, height: 13))
        ctx.move(to: CGPoint(x: 8, y: 8)); ctx.addLine(to: CGPoint(x: 8, y: 5)); ctx.addLine(to: CGPoint(x: 16, y: 5)); ctx.addLine(to: CGPoint(x: 16, y: 8))
        ctx.strokePath()
    } }
    static var person: UIImage { draw { ctx in
        ctx.strokeEllipse(in: CGRect(x: 8, y: 3, width: 8, height: 8))
        ctx.move(to: CGPoint(x: 4, y: 21)); ctx.addCurve(to: CGPoint(x: 20, y: 21), control1: CGPoint(x: 5, y: 12), control2: CGPoint(x: 19, y: 12))
        ctx.strokePath()
    } }
    static var heart: UIImage { draw { ctx in
        let p = UIBezierPath()
        p.move(to: CGPoint(x: 12, y: 20))
        p.addCurve(to: CGPoint(x: 12, y: 7), controlPoint1: CGPoint(x: 0, y: 12), controlPoint2: CGPoint(x: 6, y: 0))
        p.addCurve(to: CGPoint(x: 12, y: 20), controlPoint1: CGPoint(x: 18, y: 0), controlPoint2: CGPoint(x: 24, y: 12))
        ctx.addPath(p.cgPath); ctx.fillPath()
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

// MARK: - Tab helpers

/// A tab bar item. Pass a label and/or hint to set them on the item.
private func tabItem(_ title: String?, _ image: UIImage?, tag: Int,
                     label: String? = nil, hint: String? = nil, badge: String? = nil) -> UITabBarItem {
    let item = UITabBarItem(title: title, image: image, tag: tag)
    item.accessibilityLabel = label
    item.accessibilityHint = hint
    item.badgeValue = badge
    return item
}

private func tabItem(system: UITabBarItem.SystemItem, tag: Int) -> UITabBarItem {
    UITabBarItem(tabBarSystemItem: system, tag: tag)
}

/// A standalone UITabBar that reports the chosen tab.
private func makeTabBar(_ items: [UITabBarItem]) -> ToastTabBar {
    let tabBar = ToastTabBar()
    tabBar.items = items
    tabBar.selectedItem = items.first
    for (i, item) in items.enumerated() { item.accessibilityIdentifier = "tab\(i + 1)" }
    return tabBar
}

private final class ToastTabBar: UITabBar, UITabBarDelegate {
    var onSelect: ((String) -> Void)?

    override init(frame: CGRect) {
        super.init(frame: frame)
        delegate = self
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    func tabBar(_ tabBar: UITabBar, didSelect item: UITabBarItem) {
        let title = item.title.flatMap { $0.trimmingCharacters(in: .whitespaces).isEmpty ? nil : $0 }
        onSelect?(title ?? item.accessibilityLabel ?? "Tab \(item.tag + 1)")
    }
}

/// One tab in a custom tab strip.
private struct StripTab {
    var title: String?
    var image: UIImage? = nil
    var label: String? = nil
    var hint: String? = nil
}

/// A custom row of buttons that acts as tabs. The row has the .tabBar trait,
/// so VoiceOver announces each button as "tab, N of M".
private final class TabStrip: UIStackView {
    var onSelect: ((String) -> Void)?
    private var buttons: [UIButton] = []

    init(_ tabs: [StripTab]) {
        super.init(frame: .zero)
        axis = .horizontal
        distribution = .fillEqually
        spacing = 4
        backgroundColor = .secondarySystemBackground
        layer.cornerRadius = 8
        accessibilityTraits = .tabBar

        for (i, tab) in tabs.enumerated() {
            var config = UIButton.Configuration.plain()
            config.title = tab.title
            config.image = tab.image
            let button = UIButton(configuration: config, primaryAction: UIAction { [weak self] _ in
                self?.select(i)
            })
            button.accessibilityLabel = tab.label
            button.accessibilityHint = tab.hint
            button.accessibilityIdentifier = "tab\(i + 1)"
            button.heightAnchor.constraint(greaterThanOrEqualToConstant: 44).isActive = true
            buttons.append(button)
            addArrangedSubview(button)
        }
        select(0, notify: false)
    }

    required init(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    private func select(_ index: Int, notify: Bool = true) {
        for (i, button) in buttons.enumerated() {
            let selected = i == index
            button.configuration?.background.backgroundColor = selected ? .systemBackground : .clear
            if selected { button.accessibilityTraits.insert(.selected) } else { button.accessibilityTraits.remove(.selected) }
        }
        guard notify else { return }
        let button = buttons[index]
        let title = button.configuration?.title.flatMap { $0.trimmingCharacters(in: .whitespaces).isEmpty ? nil : $0 }
        onSelect?(title ?? button.accessibilityLabel ?? "Tab \(index + 1)")
    }
}

/// A horizontally scrolling strip of tabs, like "All / Photos / Videos" at the top of a screen.
private final class ScrollingTabs: UIScrollView {
    let strip: TabStrip

    init(_ tabs: [StripTab]) {
        strip = TabStrip(tabs)
        super.init(frame: .zero)
        showsHorizontalScrollIndicator = false
        strip.distribution = .fill
        strip.translatesAutoresizingMaskIntoConstraints = false
        addSubview(strip)
        NSLayoutConstraint.activate([
            strip.topAnchor.constraint(equalTo: contentLayoutGuide.topAnchor),
            strip.bottomAnchor.constraint(equalTo: contentLayoutGuide.bottomAnchor),
            strip.leadingAnchor.constraint(equalTo: contentLayoutGuide.leadingAnchor),
            strip.trailingAnchor.constraint(equalTo: contentLayoutGuide.trailingAnchor),
            strip.heightAnchor.constraint(equalTo: frameLayoutGuide.heightAnchor)
        ])
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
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
