//import UIKit
//
///// NON-TEXT CONTRAST — Pass tier.
/////
///// Five parts of the interface drawn in a dark navy on a white screen, about 14:1 — far above
///// the 3:1 that WCAG 1.4.11 asks of a control's border, a loading indicator and a control's
///// visible state. Only failures are reported, so nothing is.
/////
///// Elements covered (5) — none is a defect:
/////   1. Email field        — 1.5pt border, dark                → no row
/////   2. Activity indicator — dark                              → no row
/////   3. Progress bar       — dark fill                         → no row
/////   4. Notifications      — switch with a dark on-colour      → no row
/////   5. Volume             — slider with a dark track          → no row
//final class AccessibleNonTextContrastPassViewController: NewRuleScreen {
//
//    override var screenTitle: String { "Non Text Contrast (Pass)" }
//
//
//    private let dark = UIColor(red: 0x1F/255, green: 0x2A/255, blue: 0x44/255, alpha: 1)   // about 14:1 on white
//    private let light = UIColor(red: 0xC8/255, green: 0xC8/255, blue: 0xCC/255, alpha: 1)  // about 1.6:1 on white
//
//    private func field(strong: Bool, tag: Int) -> UITextField {
//        let field = UITextField().srcLine()
//        field.tag = tag
//        field.placeholder = "Email"
//        field.accessibilityLabel = "Email"
//        field.borderStyle = .none
//        field.layer.borderWidth = 1.5
//        field.layer.cornerRadius = 8
//        field.layer.borderColor = (strong ? dark : light).cgColor
//        return field
//    }
//
//    private func spinner(strong: Bool, tag: Int) -> UIActivityIndicatorView {
//        let spinner = UIActivityIndicatorView(style: .medium).srcLine()
//        spinner.tag = tag
//        spinner.color = strong ? dark : light
//        spinner.startAnimating()
//        return spinner
//    }
//
//    private func progress(strong: Bool, tag: Int) -> UIProgressView {
//        let bar = UIProgressView(progressViewStyle: .default).srcLine()
//        bar.tag = tag
//        bar.progress = 0.6
//        bar.progressTintColor = strong ? dark : light
//        bar.trackTintColor = .clear
//        return bar
//    }
//
//    private func toggle(strong: Bool, tag: Int) -> UISwitch {
//        let toggle = UISwitch().srcLine()
//        toggle.tag = tag
//        toggle.isOn = true
//        toggle.onTintColor = strong ? dark : light
//        toggle.accessibilityLabel = "Notifications"
//        return toggle
//    }
//
//    private func slider(strong: Bool, tag: Int) -> UISlider {
//        let slider = UISlider().srcLine()
//        slider.tag = tag
//        slider.value = 0.5
//        slider.minimumTrackTintColor = strong ? dark : light
//        slider.accessibilityLabel = "Volume"
//        return slider
//    }
//
//    private func lay(_ strong: [Bool]) {
//        view.backgroundColor = .white
//        place(field(strong: strong[0], tag: 0))
//        place(spinner(strong: strong[1], tag: 1), height: 30, width: 30)
//        place(progress(strong: strong[2], tag: 2), height: 8)
//        place(toggle(strong: strong[3], tag: 3), height: 31, width: 51)
//        place(slider(strong: strong[4], tag: 4))
//    }
//
//    override func build() { lay([true, true, true, true, true]) }
//}
//

import UIKit

/// NON-TEXT CONTRAST — Pass tier (WCAG 2.1 SC 1.4.11 Non-text Contrast, AA).
///
/// Scope: interactive controls whose visible glyph is an ICON (SF Symbol).
/// Every control has an accessibility label and no visible text. Every icon
/// colour is above 4:1 against the colour next to it (needs only 3:1).
///
/// Elements covered (8) — none are defects:
///   1. Icon-only Button (favourite)            #595959 on #FFFFFF  7.0 : 1
///   2. Icon-only Button (share)                #666666 on #FFFFFF  5.74 : 1
///   3. Icon-only Button (delete)               #B00020 on #FFFFFF  7.3 : 1
///   4. Icon Button on filled background        #FFFFFF on #1F4E9E  7.9 : 1
///   5. Icon Toggle (selection button)          #333333 on #FFFFFF  12.6 : 1
///   6. Icon-only Menu (more options)           #1F4E9E on #FFFFFF  7.9 : 1
///   7. Icon-only navigation push (settings)    #444444 on #FFFFFF  9.7 : 1
///   8. Icon Button on grey chip                #333333 on #F0F0F0  11.1 : 1
///
/// UIKit port of the SwiftUI view `AccessibleNonTextContrastPass`.
/// Use `AccessibleNonTextContrastPassViewController.makeInNavigationController()`
/// to get the equivalent of the SwiftUI NavigationStack + light colour scheme.
final class AccessibleNonTextContrastPassViewController: UIViewController {

    private var isNotificationsOn = true

    private let scrollView = UIScrollView()
    private let stackView = UIStackView()

    // MARK: - Factory (NavigationStack + .preferredColorScheme(.light))

    static func makeInNavigationController() -> UINavigationController {
        let navigationController = UINavigationController(
            rootViewController: AccessibleNonTextContrastPassViewController()
        )
        navigationController.navigationBar.prefersLargeTitles = true
        navigationController.overrideUserInterfaceStyle = .light
        return navigationController
    }

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "NonTextContrastPass"
        view.backgroundColor = .white
        overrideUserInterfaceStyle = .light

        setUpLayout()
        addControls()
    }

    // MARK: - Layout (ScrollView > VStack(alignment: .leading, spacing: 24) + padding 24)

    private func setUpLayout() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.backgroundColor = .white
        view.addSubview(scrollView)

        stackView.axis = .vertical
        stackView.alignment = .leading
        stackView.spacing = 24
        stackView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(stackView)

        let content = scrollView.contentLayoutGuide
        let frame = scrollView.frameLayoutGuide

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            stackView.topAnchor.constraint(equalTo: content.topAnchor, constant: 24),
            stackView.leadingAnchor.constraint(equalTo: content.leadingAnchor, constant: 24),
            stackView.trailingAnchor.constraint(equalTo: content.trailingAnchor, constant: -24),
            stackView.bottomAnchor.constraint(equalTo: content.bottomAnchor, constant: -24),
            stackView.widthAnchor.constraint(equalTo: frame.widthAnchor, constant: -48)
        ])
    }

    // MARK: - Controls

    private func addControls() {
        // 1. Icon-only Button — #595959 on white = 7.0:1
        let favouriteButton = makeIconButton(
            symbol: "heart.fill",
            pointSize: 28,
            color: Self.color(hex: "#595959"),
            accessibilityLabel: "Favourite"
        )
        stackView.addArrangedSubview(favouriteButton)

        // 2. Icon-only Button — #666666 on white = 5.74:1
        let shareButton = makeIconButton(
            symbol: "square.and.arrow.up",
            pointSize: 28,
            color: Self.color(hex: "#666666"),
            accessibilityLabel: "Share"
        )
        stackView.addArrangedSubview(shareButton)

        // 3. Icon-only Button — #B00020 on white = 7.3:1
        let deleteButton = makeIconButton(
            symbol: "trash",
            pointSize: 28,
            color: Self.color(hex: "#B00020"),
            accessibilityLabel: "Delete"
        )
        stackView.addArrangedSubview(deleteButton)

        // 4. Icon on filled background — white on #1F4E9E = 7.9:1
        let addButton = makeFilledIconButton(
            symbol: "plus",
            pointSize: 24,
            weight: .bold,
            foreground: Self.color(hex: "#FFFFFF"),
            background: Self.color(hex: "#1F4E9E"),
            cornerRadius: 28, // circle: half of 56
            accessibilityLabel: "Add"
        )
        stackView.addArrangedSubview(addButton)

        // 5. Icon Toggle — #333333 on white = 12.6:1
        let notificationsToggle = makeNotificationsToggle()
        stackView.addArrangedSubview(notificationsToggle)

        // 6. Icon-only Menu — #1F4E9E on white = 7.9:1
        let moreButton = makeIconButton(
            symbol: "ellipsis.circle",
            pointSize: 28,
            color: Self.color(hex: "#1F4E9E"),
            accessibilityLabel: "More options"
        )
        moreButton.menu = UIMenu(children: [
            UIAction(title: "Edit") { _ in },
            UIAction(title: "Duplicate") { _ in }
        ])
        moreButton.showsMenuAsPrimaryAction = true
        stackView.addArrangedSubview(moreButton)

        // 7. Icon-only navigation push — #444444 on white = 9.7:1
        let settingsButton = makeIconButton(
            symbol: "gearshape",
            pointSize: 28,
            color: Self.color(hex: "#444444"),
            accessibilityLabel: "Settings"
        )
        settingsButton.addAction(UIAction { [weak self] _ in
            self?.showSettings()
        }, for: .primaryActionTriggered)
        stackView.addArrangedSubview(settingsButton)

        // 8. Icon on grey chip — #333333 on #F0F0F0 = 11.1:1
        let searchButton = makeFilledIconButton(
            symbol: "magnifyingglass",
            pointSize: 24,
            weight: .regular,
            foreground: Self.color(hex: "#333333"),
            background: Self.color(hex: "#F0F0F0"),
            cornerRadius: 12,
            accessibilityLabel: "Search"
        )
        stackView.addArrangedSubview(searchButton)
    }

    /// Equivalent of `Toggle { Image } .toggleStyle(.button).tint(.clear)`.
    private func makeNotificationsToggle() -> UIButton {
        let iconColor = Self.color(hex: "#333333")
        let toggle = makeIconButton(
            symbol: "bell.fill",
            pointSize: 28,
            color: iconColor,
            accessibilityLabel: "Notifications"
        )
        toggle.changesSelectionAsPrimaryAction = true
        toggle.isSelected = isNotificationsOn

        // .tint(.clear): no fill behind the icon in either state; icon colour stays #333333.
        toggle.configurationUpdateHandler = { button in
            guard var config = button.configuration else { return }
            config.background.backgroundColor = .clear
            config.baseForegroundColor = iconColor
            button.configuration = config
        }

        toggle.addAction(UIAction { [weak self] action in
            guard let button = action.sender as? UIButton else { return }
            self?.isNotificationsOn = button.isSelected
        }, for: .primaryActionTriggered)

        // VoiceOver announces it as a toggle with on/off state (like SwiftUI Toggle).
        if #available(iOS 17.0, *) {
            toggle.accessibilityTraits.insert(.toggleButton)
        }
        return toggle
    }

    private func showSettings() {
        let settingsViewController = UIViewController()
        settingsViewController.view.backgroundColor = .white

        let label = UILabel()
        label.text = "Settings"
        label.font = .preferredFont(forTextStyle: .body)
        label.adjustsFontForContentSizeCategory = true
        label.translatesAutoresizingMaskIntoConstraints = false
        settingsViewController.view.addSubview(label)

        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: settingsViewController.view.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: settingsViewController.view.centerYAnchor)
        ])

        navigationController?.pushViewController(settingsViewController, animated: true)
    }

    // MARK: - Button factories

    /// Icon-only button on the page background (elements 1, 2, 3, 5, 6, 7).
    private func makeIconButton(
        symbol: String,
        pointSize: CGFloat,
        weight: UIImage.SymbolWeight = .regular,
        color: UIColor,
        accessibilityLabel: String
    ) -> UIButton {
        var config = UIButton.Configuration.plain()
        config.image = UIImage(
            systemName: symbol,
            withConfiguration: UIImage.SymbolConfiguration(pointSize: pointSize, weight: weight)
        )
        config.baseForegroundColor = color

        let button = UIButton(configuration: config)
        button.accessibilityLabel = accessibilityLabel
        return button
    }

    /// 56 × 56 icon button with its own fill (elements 4 and 8).
    private func makeFilledIconButton(
        symbol: String,
        pointSize: CGFloat,
        weight: UIImage.SymbolWeight,
        foreground: UIColor,
        background: UIColor,
        cornerRadius: CGFloat,
        accessibilityLabel: String
    ) -> UIButton {
        var config = UIButton.Configuration.filled()
        config.image = UIImage(
            systemName: symbol,
            withConfiguration: UIImage.SymbolConfiguration(pointSize: pointSize, weight: weight)
        )
        config.baseForegroundColor = foreground
        config.baseBackgroundColor = background
        config.cornerStyle = .fixed
        config.background.cornerRadius = cornerRadius
        config.contentInsets = .zero

        let button = UIButton(configuration: config)
        button.accessibilityLabel = accessibilityLabel
        button.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            button.widthAnchor.constraint(equalToConstant: 56),
            button.heightAnchor.constraint(equalToConstant: 56)
        ])
        return button
    }

    // MARK: - Hex colour helper

    /// Self-contained so this file doesn't clash with any UIColor(hex:) the project already has.
    private static func color(hex: String) -> UIColor {
        let cleaned = hex.trimmingCharacters(in: .whitespacesAndNewlines)
            .replacingOccurrences(of: "#", with: "")
        var value: UInt64 = 0
        Scanner(string: cleaned).scanHexInt64(&value)
        return UIColor(
            red: CGFloat((value & 0xFF0000) >> 16) / 255,
            green: CGFloat((value & 0x00FF00) >> 8) / 255,
            blue: CGFloat(value & 0x0000FF) / 255,
            alpha: 1
        )
    }
}
