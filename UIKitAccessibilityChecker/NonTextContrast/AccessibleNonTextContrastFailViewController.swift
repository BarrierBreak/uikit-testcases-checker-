import UIKit

//
//  AccessibleNonTextContrastFailViewController.swift
//  A11yInspect – UIKit fixtures
//
//  FAIL fixtures for WCAG 2.1 SC 1.4.11 Non-text Contrast (Level AA)
//  — interactive controls with icons.
//
//  Rule: the icon that identifies an interactive control must have a contrast
//  ratio of at least 3:1 against the colour right behind it.
//
//  All controls are on THIS screen and visible at launch (no menu, no
//  navigation), so one scan of the screen finds all of them.
//  Every control has an accessibility label, so only contrast fails.
//  Colours are fixed and Light Mode is forced so ratios are the same everywhere.
//
//  Elements covered (9):
//    NTC-FAIL-01  Icon-only UIButton (heart)                  #C0C0C0 on #FFFFFF       1.82 : 1  → Fail
//    NTC-FAIL-02  Floating action button (plus)               #FFFFFF on #9DB8E8       2.01 : 1  → Fail
//    NTC-FAIL-03  Close button (xmark) on a card              #CCCCCC on #F2F2F2       1.43 : 1  → Fail
//    NTC-FAIL-04  Search button inside a UITextField          #C8C8C8 on #FFFFFF       1.67 : 1  → Fail
//    NTC-FAIL-05  Checkbox (square / checkmark.square)        #D0D0D0 on #FFFFFF       1.54 : 1  → Fail
//    NTC-FAIL-06  UISegmentedControl with icons (list/grid)   #C0C0C0 on #FFFFFF       1.82 : 1  → Fail
//    NTC-FAIL-07  UIToolbar icon items (share, trash)         #BDBDBD on #FFFFFF       1.88 : 1  → Fail
//    NTC-FAIL-08  UITabBar icons (home, search, profile)      #D3D3D3 / #B0B0B0 on #FFFFFF
//                                                             1.5 : 1 (unselected) / 2.17 : 1 (selected) → Fail
//    NTC-CTRL-09  Icon-only UIButton (gear)                   #333333 on #FFFFFF      12.63 : 1  → no row
//
 
import UIKit
 
final class AccessibleNonTextContrastFailViewController: UIViewController {
 
    // MARK: - Colours
 
    private enum Palette {
        static let background = UIColor(hex: 0xFFFFFF)
        static let text       = UIColor(hex: 0x333333)  // captions / control icon
        static let heart      = UIColor(hex: 0xC0C0C0)  // ❌ 1.82 : 1 on white
        static let fabFill    = UIColor(hex: 0x9DB8E8)  // ❌ white icon on this = 2.01 : 1
        static let fabIcon    = UIColor(hex: 0xFFFFFF)
        static let card       = UIColor(hex: 0xF2F2F2)
        static let closeIcon  = UIColor(hex: 0xCCCCCC)  // ❌ 1.43 : 1 on #F2F2F2
        static let searchIcon = UIColor(hex: 0xC8C8C8)  // ❌ 1.67 : 1 on white
        static let checkbox   = UIColor(hex: 0xD0D0D0)  // ❌ 1.54 : 1 on white
        static let segment    = UIColor(hex: 0xC0C0C0)  // ❌ 1.82 : 1 on white
        static let toolbar    = UIColor(hex: 0xBDBDBD)  // ❌ 1.88 : 1 on white
        static let tabNormal  = UIColor(hex: 0xD3D3D3)  // ❌ 1.5 : 1 on white
        static let tabActive  = UIColor(hex: 0xB0B0B0)  // ❌ 2.17 : 1 on white
    }
 
    private let idPrefix = "NTC-FAIL"
 
    private let stack = UIStackView()
    private let tabBar = UITabBar()
    private var isChecked = false
    private let checkbox = UIButton(type: .system)
 
    // MARK: - Lifecycle
 
    override func viewDidLoad() {
        super.viewDidLoad()
        overrideUserInterfaceStyle = .light
        title = "NonTextContrastFail"
        view.backgroundColor = Palette.background
        view.accessibilityIdentifier = "AccessibleNonTextContrastFail.root"
 
        stack.axis = .vertical
        stack.spacing = 14
        stack.alignment = .fill
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
 
        buildTabBar()
 
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            stack.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20),
            stack.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20),
            stack.bottomAnchor.constraint(lessThanOrEqualTo: tabBar.topAnchor, constant: -12)
        ])
 
        // Row: 01 heart, 02 FAB, 09 control gear
        let iconRow = UIStackView(arrangedSubviews: [buildHeartButton(), buildFab(), buildControlGear(), UIView()])
        iconRow.axis = .horizontal
        iconRow.spacing = 24
        iconRow.alignment = .center
        stack.addArrangedSubview(caption("01 Heart · 02 Add · 09 Settings (control)"))
        stack.addArrangedSubview(iconRow)
 
        stack.addArrangedSubview(caption("03 Close button on a card"))
        stack.addArrangedSubview(buildCloseCard())
 
        stack.addArrangedSubview(caption("04 Search button in a text field"))
        stack.addArrangedSubview(buildSearchField())
 
        stack.addArrangedSubview(caption("05 Checkbox"))
        stack.addArrangedSubview(buildCheckboxRow())
 
        stack.addArrangedSubview(caption("06 Segmented control with icons"))
        stack.addArrangedSubview(buildSegmentedControl())
 
        stack.addArrangedSubview(caption("07 Toolbar"))
        stack.addArrangedSubview(buildToolbar())
    }
 
    // MARK: - 01 Icon-only button
 
    private func buildHeartButton() -> UIView {
        var config = UIButton.Configuration.plain()
        config.image = UIImage(systemName: "heart.fill",
                               withConfiguration: UIImage.SymbolConfiguration(pointSize: 26, weight: .regular))
        // ❌ FAIL: #C0C0C0 on #FFFFFF = 1.82:1
        config.baseForegroundColor = Palette.heart
        let button = UIButton(configuration: config)
        button.accessibilityLabel = "Add to favourites"
        button.accessibilityIdentifier = id(1)
        sized(button, 44, 44)
        return button
    }
 
    // MARK: - 02 Floating action button
 
    private func buildFab() -> UIView {
        var config = UIButton.Configuration.filled()
        config.image = UIImage(systemName: "plus",
                               withConfiguration: UIImage.SymbolConfiguration(pointSize: 22, weight: .bold))
        // ❌ FAIL: white icon on #9DB8E8 = 2.01:1
        config.baseBackgroundColor = Palette.fabFill
        config.baseForegroundColor = Palette.fabIcon
        config.cornerStyle = .capsule
        let button = UIButton(configuration: config)
        button.accessibilityLabel = "Add item"
        button.accessibilityIdentifier = id(2)
        sized(button, 56, 56)
        return button
    }
 
    // MARK: - 09 Control (high contrast, not a failure)
 
    private func buildControlGear() -> UIView {
        var config = UIButton.Configuration.plain()
        config.image = UIImage(systemName: "gearshape.fill",
                               withConfiguration: UIImage.SymbolConfiguration(pointSize: 26, weight: .regular))
        // ✅ Control: #333333 on #FFFFFF = 12.63:1
        config.baseForegroundColor = Palette.text
        let button = UIButton(configuration: config)
        button.accessibilityLabel = "Settings"
        button.accessibilityIdentifier = "NTC-CTRL-09"
        sized(button, 44, 44)
        return button
    }
 
    // MARK: - 03 Close button on a card
 
    private func buildCloseCard() -> UIView {
        let card = UIView()
        card.backgroundColor = Palette.card
        card.layer.cornerRadius = 12
 
        let message = UILabel()
        message.text = "New version available"
        message.font = .preferredFont(forTextStyle: .body)
        message.adjustsFontForContentSizeCategory = true
        message.textColor = Palette.text
        message.numberOfLines = 0
 
        var config = UIButton.Configuration.plain()
        config.image = UIImage(systemName: "xmark",
                               withConfiguration: UIImage.SymbolConfiguration(pointSize: 16, weight: .semibold))
        // ❌ FAIL: #CCCCCC on card #F2F2F2 = 1.43:1
        config.baseForegroundColor = Palette.closeIcon
        let close = UIButton(configuration: config)
        close.accessibilityLabel = "Dismiss"
        close.accessibilityIdentifier = id(3)
        sized(close, 44, 44)
 
        let row = UIStackView(arrangedSubviews: [message, close])
        row.spacing = 8
        row.alignment = .center
        row.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(row)
        NSLayoutConstraint.activate([
            row.topAnchor.constraint(equalTo: card.topAnchor, constant: 8),
            row.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -8),
            row.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 14),
            row.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -6)
        ])
        return card
    }
 
    // MARK: - 04 Search button inside a text field
 
    private func buildSearchField() -> UIView {
        let field = UITextField()
        field.placeholder = "Search products"
        field.borderStyle = .roundedRect
        field.backgroundColor = Palette.background
        field.font = .preferredFont(forTextStyle: .body)
        field.adjustsFontForContentSizeCategory = true
        field.accessibilityIdentifier = "NTC-searchField"
 
        var config = UIButton.Configuration.plain()
        config.image = UIImage(systemName: "magnifyingglass",
                               withConfiguration: UIImage.SymbolConfiguration(pointSize: 18, weight: .semibold))
        // ❌ FAIL: #C8C8C8 on #FFFFFF = 1.67:1
        config.baseForegroundColor = Palette.searchIcon
        let searchButton = UIButton(configuration: config)
        searchButton.accessibilityLabel = "Search"
        searchButton.accessibilityIdentifier = id(4)
        searchButton.frame = CGRect(x: 0, y: 0, width: 44, height: 44)
 
        field.rightView = searchButton
        field.rightViewMode = .always
        field.heightAnchor.constraint(greaterThanOrEqualToConstant: 44).isActive = true
        return field
    }
 
    // MARK: - 05 Checkbox
 
    private func buildCheckboxRow() -> UIView {
        updateCheckbox()
        checkbox.addAction(UIAction { [weak self] _ in
            self?.isChecked.toggle()
            self?.updateCheckbox()
        }, for: .primaryActionTriggered)
        checkbox.accessibilityLabel = "Remember me"
        checkbox.accessibilityIdentifier = id(5)
        sized(checkbox, 44, 44)
 
        let text = UILabel()
        text.text = "Remember me"
        text.font = .preferredFont(forTextStyle: .body)
        text.adjustsFontForContentSizeCategory = true
        text.textColor = Palette.text
        text.isAccessibilityElement = false // the checkbox carries the name
 
        let row = UIStackView(arrangedSubviews: [checkbox, text, UIView()])
        row.spacing = 4
        row.alignment = .center
        return row
    }
 
    private func updateCheckbox() {
        var config = UIButton.Configuration.plain()
        config.image = UIImage(systemName: isChecked ? "checkmark.square.fill" : "square",
                               withConfiguration: UIImage.SymbolConfiguration(pointSize: 22, weight: .regular))
        // ❌ FAIL: #D0D0D0 on #FFFFFF = 1.54:1
        config.baseForegroundColor = Palette.checkbox
        checkbox.configuration = config
        checkbox.accessibilityValue = isChecked ? "Checked" : "Not checked"
    }
 
    // MARK: - 06 Segmented control with icons
 
    private func buildSegmentedControl() -> UIView {
        let symbol = UIImage.SymbolConfiguration(pointSize: 16, weight: .semibold)
        // ❌ FAIL: icons #C0C0C0 on #FFFFFF = 1.82:1
        let list = UIImage(systemName: "list.bullet", withConfiguration: symbol)!
            .withTintColor(Palette.segment, renderingMode: .alwaysOriginal)
        let grid = UIImage(systemName: "square.grid.2x2", withConfiguration: symbol)!
            .withTintColor(Palette.segment, renderingMode: .alwaysOriginal)
        list.accessibilityLabel = "List view"
        grid.accessibilityLabel = "Grid view"
 
        let segmented = UISegmentedControl(items: [list, grid])
        segmented.selectedSegmentIndex = 0
        segmented.backgroundColor = Palette.background
        segmented.selectedSegmentTintColor = Palette.background
        segmented.accessibilityIdentifier = id(6)
        segmented.heightAnchor.constraint(equalToConstant: 36).isActive = true
        return segmented
    }
 
    // MARK: - 07 Toolbar
 
    private func buildToolbar() -> UIView {
        let toolbar = UIToolbar()
        let appearance = UIToolbarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = Palette.background
        appearance.shadowColor = .clear
        toolbar.standardAppearance = appearance
        toolbar.compactAppearance = appearance
        // ❌ FAIL: item icons #BDBDBD on #FFFFFF = 1.88:1
        toolbar.tintColor = Palette.toolbar
 
        let share = UIBarButtonItem(image: UIImage(systemName: "square.and.arrow.up"), style: .plain, target: nil, action: nil)
        share.accessibilityLabel = "Share"
        share.accessibilityIdentifier = "\(id(7)).share"
        let trash = UIBarButtonItem(image: UIImage(systemName: "trash"), style: .plain, target: nil, action: nil)
        trash.accessibilityLabel = "Delete"
        trash.accessibilityIdentifier = "\(id(7)).delete"
 
        toolbar.items = [share, .flexibleSpace(), trash]
        toolbar.accessibilityIdentifier = id(7)
        return toolbar
    }
 
    // MARK: - 08 Tab bar
 
    private func buildTabBar() {
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = Palette.background
        for layout in [appearance.stackedLayoutAppearance, appearance.inlineLayoutAppearance, appearance.compactInlineLayoutAppearance] {
            // ❌ FAIL: unselected #D3D3D3 (1.5:1), selected #B0B0B0 (2.17:1) on white
            layout.normal.iconColor = Palette.tabNormal
            layout.selected.iconColor = Palette.tabActive
            // Titles hidden so the icon is the only identifier.
            layout.normal.titleTextAttributes = [.foregroundColor: UIColor.clear]
            layout.selected.titleTextAttributes = [.foregroundColor: UIColor.clear]
        }
        tabBar.standardAppearance = appearance
        tabBar.scrollEdgeAppearance = appearance
 
        let home = UITabBarItem(title: "Home", image: UIImage(systemName: "house.fill"), tag: 0)
        let search = UITabBarItem(title: "Search", image: UIImage(systemName: "magnifyingglass"), tag: 1)
        let profile = UITabBarItem(title: "Profile", image: UIImage(systemName: "person.fill"), tag: 2)
        tabBar.items = [home, search, profile]
        tabBar.selectedItem = home
        tabBar.accessibilityIdentifier = id(8)
 
        tabBar.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(tabBar)
        NSLayoutConstraint.activate([
            tabBar.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tabBar.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tabBar.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
        ])
    }
 
    // MARK: - Helpers
 
    private func id(_ n: Int) -> String { String(format: "%@-%02d", idPrefix, n) }
 
    private func caption(_ text: String) -> UILabel {
        let label = UILabel()
        label.text = text
        label.font = .preferredFont(forTextStyle: .caption1)
        label.adjustsFontForContentSizeCategory = true
        label.textColor = Palette.text
        label.numberOfLines = 0
        label.isAccessibilityElement = false // captions are for humans only
        return label
    }
 
    private func sized(_ v: UIView, _ w: CGFloat, _ h: CGFloat) {
        v.translatesAutoresizingMaskIntoConstraints = false
        v.widthAnchor.constraint(equalToConstant: w).isActive = true
        v.heightAnchor.constraint(equalToConstant: h).isActive = true
    }
}
 
private extension UIColor {
    convenience init(hex: UInt32) {
        self.init(red: CGFloat((hex >> 16) & 0xFF) / 255,
                  green: CGFloat((hex >> 8) & 0xFF) / 255,
                  blue: CGFloat(hex & 0xFF) / 255,
                  alpha: 1)
    }
}
