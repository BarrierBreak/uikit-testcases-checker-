//
//  AccessibleHiddenTabsFailViewController.swift
//  A11yInspect – UIKit fixtures
//
//  FAIL fixtures for "Tabs / segmented control hidden from VoiceOver users".
//  WCAG 2.1 SC 4.1.2 Name, Role, Value (Level A) and
//  SC 2.1.1 Keyboard (Level A — no other way to reach the tabs).
//
//  Rule: tabs and segments that are visible and usable on screen must also be
//  reachable by VoiceOver. If VoiceOver cannot focus them, a blind user cannot
//  switch between views.
//
//  All controls are on THIS screen and visible at launch (no menu, no
//  navigation), so one scan of the screen finds all of them.
//  Every tab / segment has a clear title and works when tapped (a toast shows
//  which one was chosen), so only "hidden from VoiceOver" fails.
//
//  Elements covered (8):
//    HT-FAIL-01  UISegmentedControl (Day/Week/Month)   segmented.accessibilityElementsHidden = true      → Fail
//    HT-FAIL-02  UISegmentedControl (All/Unread)       parent view.accessibilityElementsHidden = true    → Fail
//    HT-FAIL-03  UITabBar (Home/Orders/Profile)        tabBar.accessibilityElementsHidden = true         → Fail
//    HT-FAIL-04  UITabBar (Chats/Calls)                parent card.isAccessibilityElement = true
//                                                      (card swallows the tabs)                          → Fail
//    HT-FAIL-05  Custom tab strip (4 tabs)             parent's accessibilityElements lists only 2 of 4
//                                                      ("Reviews" and "Q&A" unreachable)                 → Fail
//    HT-FAIL-06  Custom tab strip (3 tabs)             each tab isAccessibilityElement = false;
//                                                      strip is one element labelled "Tabs"              → Fail
//    HT-FAIL-07  UISegmentedControl (Map/List)         sibling banner has accessibilityViewIsModal = true,
//                                                      which hides the segmented control                 → Fail
//    HT-CTRL-08  UISegmentedControl (Light/Dark)       normal, reachable by VoiceOver                    → no row
//
//  Reported as:
//    01, 02, 05, 06, 07  BB40046 Fail, one row per hidden control (05: 2 rows, 06: 3 rows)
//    03, 04              BB40036 Validate, one row per tab bar
//

import UIKit

final class AccessibleHiddenTabsFailViewController: UIViewController, UITabBarDelegate {

    private let stack = UIStackView()
    private var customTabGroups: [[UIButton]] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "HiddenTabsFail"
        view.backgroundColor = .systemBackground
        view.accessibilityIdentifier = "AccessibleHiddenTabsFail.root"

        stack.axis = .vertical
        stack.spacing = 8
        stack.alignment = .fill
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 12),
            stack.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -16)
        ])

        // 01 — ❌ FAIL: the segmented control hides all its segments.
        let range = makeSegmented(["Day", "Week", "Month"], id: "HT-FAIL-01")
        range.accessibilityElementsHidden = true
        addSection("01 Segmented control (hidden itself)", range)

        // 02 — ❌ FAIL: the parent view hides the segmented control.
        let filterHolder = UIView()
        let filter = makeSegmented(["All", "Unread"], id: "HT-FAIL-02")
        pin(filter, in: filterHolder)
        filterHolder.accessibilityElementsHidden = true
        filterHolder.accessibilityIdentifier = "HT-FAIL-02.parent"
        addSection("02 Segmented control (hidden by parent)", filterHolder)

        // 03 — ❌ FAIL: the tab bar hides all its tabs.
        let mainTabs = makeTabBar([("Home", "house"), ("Orders", "bag"), ("Profile", "person")], id: "HT-FAIL-03")
        mainTabs.accessibilityElementsHidden = true
        addSection("03 Tab bar (hidden itself)", mainTabs)

        // 04 — ❌ FAIL: the card around the tab bar is one element, so the
        //      tabs inside it can never be reached.
        let chatTabs = makeTabBar([("Chats", "message"), ("Calls", "phone")], id: "HT-FAIL-04")
        let card = UIView()
        card.backgroundColor = .secondarySystemBackground
        card.layer.cornerRadius = 10
        pin(chatTabs, in: card, inset: 4)
        card.isAccessibilityElement = true
        card.accessibilityLabel = "Messages"
        card.accessibilityIdentifier = "HT-FAIL-04.card"
        addSection("04 Tab bar inside a card that swallows it", card)

        // 05 — ❌ FAIL: custom tabs; the strip's accessibilityElements lists
        //      only the first two tabs, so "Reviews" and "Q&A" are unreachable.
        let (productStrip, productTabs) = makeCustomTabs(["Details", "Specs", "Reviews", "Q&A"], id: "HT-FAIL-05")
        productStrip.accessibilityElements = Array(productTabs.prefix(2))
        addSection("05 Custom tabs (only 2 of 4 reachable)", productStrip)

        // 06 — ❌ FAIL: custom tabs; each tab is hidden and the strip is one
        //      element, so VoiceOver only hears "Tabs".
        let (accountStrip, accountTabs) = makeCustomTabs(["Overview", "Activity", "Settings"], id: "HT-FAIL-06")
        accountTabs.forEach { $0.isAccessibilityElement = false }
        accountStrip.isAccessibilityElement = true
        accountStrip.accessibilityLabel = "Tabs"
        addSection("06 Custom tabs (strip is one element)", accountStrip)

        // 07 — ❌ FAIL: a sibling banner is modal, which hides the segmented control.
        addSection("07 Segmented control next to a modal banner", makeModalBannerArea())

        // 08 — Control: a normal segmented control VoiceOver can reach.
        addSection("08 Segmented control (control)", makeSegmented(["Light", "Dark"], id: "HT-CTRL-08"))
    }

    // MARK: - 07 Modal sibling banner

    private func makeModalBannerArea() -> UIView {
        let area = UIView()

        let banner = UILabel()
        banner.text = "  Showing stores near you  "
        banner.font = .preferredFont(forTextStyle: .footnote)
        banner.adjustsFontForContentSizeCategory = true
        banner.backgroundColor = .systemYellow.withAlphaComponent(0.3)
        banner.layer.cornerRadius = 6
        banner.layer.masksToBounds = true
        banner.accessibilityIdentifier = "HT-FAIL-07.banner"
        // ❌ FAIL: a non-blocking banner is marked modal, hiding its siblings.
        banner.accessibilityViewIsModal = true

        let mapList = makeSegmented(["Map", "List"], id: "HT-FAIL-07")

        [banner, mapList].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            area.addSubview($0) // banner and segmented control are siblings
        }
        NSLayoutConstraint.activate([
            banner.topAnchor.constraint(equalTo: area.topAnchor),
            banner.leadingAnchor.constraint(equalTo: area.leadingAnchor),
            banner.trailingAnchor.constraint(lessThanOrEqualTo: area.trailingAnchor),

            mapList.topAnchor.constraint(equalTo: banner.bottomAnchor, constant: 6),
            mapList.leadingAnchor.constraint(equalTo: area.leadingAnchor),
            mapList.trailingAnchor.constraint(equalTo: area.trailingAnchor),
            mapList.bottomAnchor.constraint(equalTo: area.bottomAnchor)
        ])
        return area
    }

    // MARK: - Builders

    private func makeSegmented(_ titles: [String], id: String) -> UISegmentedControl {
        let segmented = UISegmentedControl(items: titles)
        segmented.selectedSegmentIndex = 0
        segmented.accessibilityIdentifier = id
        segmented.addAction(UIAction { [weak self, weak segmented] _ in
            guard let segmented, let title = segmented.titleForSegment(at: segmented.selectedSegmentIndex) else { return }
            self?.showToast("\(title) selected")
        }, for: .valueChanged)
        return segmented
    }

    private func makeTabBar(_ items: [(String, String)], id: String) -> UITabBar {
        let tabBar = UITabBar()
        tabBar.items = items.enumerated().map { index, item in
            UITabBarItem(title: item.0, image: UIImage(systemName: item.1), tag: index)
        }
        tabBar.selectedItem = tabBar.items?.first
        tabBar.delegate = self
        tabBar.accessibilityIdentifier = id
        return tabBar
    }

    /// A row of buttons that act as tabs. Returns the strip and its tab buttons.
    private func makeCustomTabs(_ titles: [String], id: String) -> (UIStackView, [UIButton]) {
        let groupIndex = customTabGroups.count
        var buttons: [UIButton] = []
        for (index, title) in titles.enumerated() {
            var config = UIButton.Configuration.plain()
            config.title = title
            let button = UIButton(configuration: config, primaryAction: UIAction { [weak self] _ in
                self?.selectCustomTab(group: groupIndex, index: index)
            })
            button.accessibilityIdentifier = "\(id).tab\(index + 1)"
            buttons.append(button)
        }
        customTabGroups.append(buttons)

        let strip = UIStackView(arrangedSubviews: buttons)
        strip.axis = .horizontal
        strip.distribution = .fillEqually
        strip.backgroundColor = .secondarySystemBackground
        strip.layer.cornerRadius = 8
        strip.accessibilityIdentifier = id
        strip.heightAnchor.constraint(equalToConstant: 40).isActive = true
        updateCustomTabs(group: groupIndex, selected: 0)
        return (strip, buttons)
    }

    private func selectCustomTab(group: Int, index: Int) {
        updateCustomTabs(group: group, selected: index)
        let title = customTabGroups[group][index].configuration?.title ?? ""
        showToast("\(title) selected")
    }

    private func updateCustomTabs(group: Int, selected: Int) {
        for (index, button) in customTabGroups[group].enumerated() {
            let isSelected = index == selected
            button.configuration?.baseForegroundColor = isSelected ? .tintColor : .secondaryLabel
            button.configuration?.background.backgroundColor = isSelected ? .systemBackground : .clear
            if isSelected {
                button.accessibilityTraits.insert(.selected)
            } else {
                button.accessibilityTraits.remove(.selected)
            }
        }
    }

    // MARK: - UITabBarDelegate

    func tabBar(_ tabBar: UITabBar, didSelect item: UITabBarItem) {
        showToast("\(item.title ?? "Tab") selected")
    }

    // MARK: - Layout helpers

    private func addSection(_ caption: String, _ content: UIView) {
        let label = UILabel()
        label.text = caption
        label.font = .preferredFont(forTextStyle: .caption1)
        label.adjustsFontForContentSizeCategory = true
        label.textColor = .secondaryLabel
        label.isAccessibilityElement = false // captions are for humans only
        stack.addArrangedSubview(label)
        stack.addArrangedSubview(content)
        stack.setCustomSpacing(14, after: content)
    }

    private func pin(_ child: UIView, in parent: UIView, inset: CGFloat = 0) {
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
