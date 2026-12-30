import UIKit

/// TEXT CONTRAST — Pass tier, solid backgrounds.
///
/// WCAG 1.4.3 (AA) requires a contrast ratio of at least 4.5:1 for normal
/// text and 3:1 for large text. WCAG 1.4.6 (AAA) raises those to 7:1 and
/// 4.5:1. "Large" means 18pt or larger, or 14pt or larger when bold —
/// measured at the size the text is actually RENDERED, not the size in the
/// source, which matters once Dynamic Type is involved.
///
/// Every colour below is a hardcoded hex with its computed ratio in the
/// comment, so the ruleset has ground truth to assert against rather than a
/// value that has to be eyeballed. Ratios were computed with the WCAG
/// relative-luminance formula against the stated background.
///
/// Rows 11 to 14 test the two rules by ID: BB40018 (standard text, 4.5:1)
/// and BB40020 (large text, 3:1). Neither ID may be reported on this screen.
///
/// Rows 15 to 41 do the same for the other components that show text.
///
/// In rows 11 to 41, "expect" says what these two rules must do. "No result" means
/// that neither may report the row. The colors, ratios, and sizes were measured on the
/// screen that iOS draws, in light and dark mode, at the default text size.
///
/// iOS changes the colors of its own picker wheel, tab bar, toolbar, and scope buttons
/// (rows 29, 30, 32, and 39). For these rows, the list shows the colors on the screen, not
/// the ones in the code.
///
/// Scenarios covered (41), all passing AA; those marked AAA pass 1.4.6 too:
///   1.  Body text, 17pt regular        #595959 on #FFFFFF — 7.00:1  (AAA)
///   2.  Large text, 18pt regular       #767676 on #FFFFFF — 4.54:1  (AAA)
///   3.  Bold text, 14pt bold           #767676 on #FFFFFF — 4.54:1  (AAA)
///   4.  Button title, white on tint    #FFFFFF on #0B5FA5 — 6.57:1
///   5.  Caption, 13pt regular          #595959 on #FFFFFF — 7.00:1  (AAA)
///   6.  Cell subtitle, 15pt regular    #666666 on #FFFFFF — 5.74:1
///   7.  Section header, 13pt semibold  #595959 on #FFFFFF — 7.00:1  (AAA)
///   8.  Badge text, 11pt on green      #FFFFFF on #1E6B36 — 6.54:1
///   9.  Error text, 13pt regular       #B3261E on #FFFFFF — 6.54:1
///   10. Disabled button title          #767676 on #FFFFFF — 4.54:1
///   11. Typed text, 17pt regular       #3D3D3D on #FFFFFF — 10.86:1 expect no result
///   12. Light on dark, 15pt regular    #D1D1D6 on #1C1C1E — 11.18:1 expect no result
///   13. Large text, 24pt regular       #8A8A8E on #FFFFFF — 3.44:1  expect no result
///   14. Button title, 20pt bold        #FFFFFF on #2F80ED — 3.87:1  expect no result
///   15. Text box 17pt           #595959 on #FFFFFF — 7.00:1  expect no result
///   16. Text box 24pt           #8A8A8E on #FFFFFF — 3.44:1  expect no result
///   17. Text field 24pt         #8A8A8E on #FFFFFF — 3.44:1  expect no result
///   18. Placeholder 17pt        #595959 on #FFFFFF — 7.00:1  expect no result
///   19. Password hint 17pt      #595959 on #FFFFFF — 7.00:1  expect no result
///   20. Search text 17pt        #595959 on #FFFFFF — 7.00:1  expect no result
///   21. Link in text 17pt       #595959 on #FFFFFF — 7.00:1  expect no result
///   22. Link 20pt bold          #8A8A8E on #FFFFFF — 3.44:1  expect no result
///   23. Colored word 17pt       #595959 on #FFFFFF — 7.00:1  expect no result
///   24. Colored word 24pt       #8A8A8E on #FFFFFF — 3.44:1  expect no result
///   25. Filled button 17pt      #FFFFFF on #0B5FA5 — 6.57:1  expect no result
///   26. Filled button 20pt bold #FFFFFF on #2F80ED — 3.87:1  expect no result
///   27. Menu button 17pt        #595959 on #FFFFFF — 7.00:1  expect no result
///   28. Segments 13pt           #595959 on #FFFFFF — 7.00:1  expect no result
///   29. Picker wheel 23pt       #707076 on #F4F4F5 — 4.48:1  expect no result
///   30. Tab bar item            #1E1E20 on #EBEBEB — 13.96:1  expect no result
///   31. Bar title 17pt          #595959 on #FFFFFF — 7.00:1  expect no result
///   32. Toolbar button 17pt     #1D1D1F on #FDFDFD — 16.55:1  expect no result
///   33. List row 17pt           #595959 on #FFFFFF — 7.00:1  expect no result
///   34. List header 20pt bold   #8A8A8E on #FFFFFF — 3.44:1  expect no result
///   35. Large bar title 34pt bold #8A8A8E on #FFFFFF — 3.44:1  expect no result
///   36. Button subtitle 15pt    #595959 on #FFFFFF — 7.00:1  expect no result
///   37. Tab badge 13pt          #FFFFFF on #0B5FA5 — 6.57:1  expect no result
///   38. Search hint 17pt        #595959 on #FFFFFF — 7.00:1  expect no result
///   39. Search scopes 13pt      #5B5B5B on #E6E6E6 — 5.44:1  expect no result
///   40. Collection cell 17pt    #595959 on #FFFFFF — 7.00:1  expect no result
///   41. Empty state 15pt        #595959 on #FFFFFF — 7.00:1  expect no result
///
/// Scenario 10 is the exemption case. WCAG 1.4.3 exempts text that is part
/// of an inactive control, so a disabled title has no minimum ratio at all.
/// It is legible here anyway, which is good practice — but a rule that
/// FLAGS a low-contrast disabled control is producing a false positive, and
/// this row exists to prove the rule knows the difference.
final class AccessibleTextContrastPassViewController: UIViewController {

    private let contentStack = UIStackView()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Text Contrast (Pass)"
        // Fixed white background so every ratio in this file is computable
        // from two known colours. Nothing is translucent or layered — the
        // composited cases live in the Composited files.
        view.backgroundColor = UIColor(hex: "#FFFFFF")
        buildLayout()
    }

    private func buildLayout() {
        // 1. Body text. 17pt regular is normal text, so the AA threshold is
        // 4.5:1. #595959 clears AAA as well at 7.00:1.
        let body = label(
            "The quick brown fox jumps over the lazy dog.",
            font: .systemFont(ofSize: 17, weight: .regular),
            color: "#595959"
        ).srcLine()

        // 2. Large text. At 18pt the threshold drops to 3:1, so #767676
        // has considerable headroom at 4.54:1 — it also clears the 4.5:1
        // AAA requirement for large text.
        let large = label(
            "Large headline text",
            font: .systemFont(ofSize: 18, weight: .regular),
            color: "#767676"
        ).srcLine()

        // 3. Bold boundary. 14pt bold is the smallest size that counts as
        // large text under WCAG. One point smaller, or one weight lighter,
        // and this same colour would fail — see the Partial file.
        let boldBoundary = label(
            "Bold 14pt counts as large text",
            font: .systemFont(ofSize: 14, weight: .bold),
            color: "#767676"
        ).srcLine()

        // 4. White on a tinted button. The ratio is between the title
        // colour and the button's fill, not the screen background.
        let button = UIButton(type: .custom).srcLine()
        button.setTitle("Continue", for: .normal)
        button.setTitleColor(UIColor(hex: "#FFFFFF"), for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 17, weight: .semibold)
        button.backgroundColor = UIColor(hex: "#0B5FA5")
        button.layer.cornerRadius = 10
        button.contentEdgeInsets = UIEdgeInsets(top: 12, left: 20, bottom: 12, right: 20)

        // 5. Caption. Small text gets no relaxation — 13pt is normal text
        // and still needs 4.5:1. Secondary text is where most real
        // failures live, because designers treat "secondary" as licence to
        // lighten.
        let caption = label(
            "Last updated 3 minutes ago",
            font: .systemFont(ofSize: 13, weight: .regular),
            color: "#595959"
        ).srcLine()

        // 6. Cell subtitle. 5.74:1 passes AA comfortably but falls short
        // of the 7:1 AAA bar — deliberate, so the ruleset has a case that
        // is correct at AA and reportable at AAA.
        let subtitle = label(
            "Arriving Thursday, 14 March",
            font: .systemFont(ofSize: 15, weight: .regular),
            color: "#666666"
        ).srcLine()

        // 7. Section header. Uppercase 13pt semibold is still normal text:
        // semibold is not bold, and 13pt is below 14 regardless.
        let header = label(
            "CONNECTIVITY",
            font: .systemFont(ofSize: 13, weight: .semibold),
            color: "#595959"
        ).srcLine()

        // 8. Badge. 11pt white on a dark green fill. The bright system
        // green most apps reach for gives 2.22:1 with white — see Fail.
        let badge = paddedLabel(
            "3 NEW",
            font: .systemFont(ofSize: 11, weight: .bold),
            color: "#FFFFFF",
            background: "#1E6B36"
        )

        // 9. Error text. A darkened red rather than the system red, which
        // only reaches 3.55:1 against white.
        let error = label(
            "Enter a valid email address",
            font: .systemFont(ofSize: 13, weight: .regular),
            color: "#B3261E"
        ).srcLine()

        // 10. Disabled control — EXEMPT under 1.4.3. Legible anyway, but
        // the point of this row is that flagging it would be wrong.
        let disabledButton = UIButton(type: .custom).srcLine()
        disabledButton.setTitle("Save Draft", for: .normal)
        disabledButton.setTitleColor(UIColor(hex: "#767676"), for: .disabled)
        disabledButton.titleLabel?.font = .systemFont(ofSize: 17, weight: .regular)
        disabledButton.isEnabled = false

        // 11. Expect no result. Text that the user typed, dark enough to pass.
        let nameLabel = label(
            "Full name",
            font: .systemFont(ofSize: 13, weight: .regular),
            color: "#3D3D3D"
        )
        let nameField = UITextField().srcLine()
        nameField.borderStyle = .roundedRect
        nameField.font = .systemFont(ofSize: 17, weight: .regular)
        nameField.textColor = UIColor(hex: "#3D3D3D")
        nameField.backgroundColor = UIColor(hex: "#FFFFFF")
        nameField.text = "Jane Cooper"
        nameField.textContentType = .name
        nameField.accessibilityLabel = "Full name"
        nameField.widthAnchor.constraint(equalToConstant: 260).isActive = true
        let labeledField = UIStackView(arrangedSubviews: [nameLabel, nameField])
        labeledField.axis = .vertical
        labeledField.spacing = 4
        labeledField.alignment = .leading

        // 12. Expect no result. Light text on a dark panel. A checker that assumes a
        // light background would report it.
        let lightOnDark = paddedLabel(
            "Playing on Living Room TV",
            font: .systemFont(ofSize: 15, weight: .regular),
            color: "#D1D1D6",
            background: "#1C1C1E"
        )

        // 13. Expect no result. 3.44:1 passes ONLY because 24pt is large text. In the
        // Partial file the same gray fails at 13pt.
        let largeOnly = label(
            "Order history",
            font: .systemFont(ofSize: 24, weight: .regular),
            color: "#8A8A8E"
        ).srcLine()
        largeOnly.accessibilityTraits.insert(.header)

        // 14. Expect no result. 3.87:1 passes ONLY because 20pt bold is large text. In
        // the Partial file the same colors fail on a 17pt title.
        let largeButton = UIButton(type: .custom).srcLine()
        largeButton.setTitle("Get started", for: .normal)
        largeButton.setTitleColor(UIColor(hex: "#FFFFFF"), for: .normal)
        largeButton.titleLabel?.font = .systemFont(ofSize: 20, weight: .bold)
        largeButton.backgroundColor = UIColor(hex: "#2F80ED")
        largeButton.layer.cornerRadius = 10
        largeButton.contentEdgeInsets = UIEdgeInsets(top: 12, left: 20, bottom: 12, right: 20)

        contentStack.axis = .vertical
        contentStack.spacing = 24
        contentStack.alignment = .leading
        contentStack.translatesAutoresizingMaskIntoConstraints = false

        [
            row("1. Body 17pt — 7.00:1", body),
            row("2. Large 18pt — 4.54:1", large),
            row("3. Bold 14pt — 4.54:1", boldBoundary),
            row("4. Button title — 6.57:1", button),
            row("5. Caption 13pt — 7.00:1", caption),
            row("6. Cell subtitle 15pt — 5.74:1", subtitle),
            row("7. Section header 13pt — 7.00:1", header),
            row("8. Badge 11pt — 6.54:1", badge),
            row("9. Error 13pt — 6.54:1", error),
            row("10. Disabled title — exempt", disabledButton),
            row("11. Typed text 17pt, 10.86:1. Expect no result", labeledField),
            row("12. Light on dark 15pt, 11.18:1. Expect no result", lightOnDark),
            row("13. Large 24pt, 3.44:1. Expect no result", largeOnly),
            row("14. Button 20pt bold, 3.87:1. Expect no result", largeButton)
        ].forEach { contentStack.addArrangedSubview($0) }
        componentRows().forEach { row in
            // In dark mode iOS draws its own bars and wheels darker, which would change the ratios.
            row.overrideUserInterfaceStyle = .light
            contentStack.addArrangedSubview(row)
        }

        let scrollView = UIScrollView()
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)
        scrollView.addSubview(contentStack)
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            contentStack.topAnchor.constraint(equalTo: scrollView.topAnchor, constant: 20),
            contentStack.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor, constant: 20),
            contentStack.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor, constant: -20),
            contentStack.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor, constant: -20),
            contentStack.widthAnchor.constraint(equalTo: scrollView.widthAnchor, constant: -40)
        ])
    }

    // MARK: - The other components that show text

    /// Rows 15 to 41. Each component draws its text with different code, so each one gets its
    /// own row. The two rules must treat them all alike.
    ///
    /// Not here, because UIKit has no setting for the color: the text of a date picker, an
    /// alert, and a context menu. Not here either: the text beside a switch, a stepper, or a
    /// progress bar, because it is a `UILabel`, which rows 1 to 14 cover.
    private func componentRows() -> [UIView] {
        // 15. Expect no result. A text box with several lines.
        let notesLabel = label(
            "Delivery notes",
            font: .systemFont(ofSize: 13, weight: .regular),
            color: "#3D3D3D"
        )
        let notes = UITextView().srcLine()
        notes.isScrollEnabled = false
        notes.font = .systemFont(ofSize: 17, weight: .regular)
        notes.textColor = UIColor(hex: "#595959")
        notes.backgroundColor = UIColor(hex: "#FFFFFF")
        notes.text = "Leave the parcel with a neighbor"
        notes.accessibilityLabel = "Delivery notes"
        notes.layer.borderColor = UIColor(hex: "#767676").cgColor
        notes.layer.borderWidth = 1
        notes.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 16. Expect no result. The same text box with large text.
        let largeNotesLabel = label(
            "Message to driver",
            font: .systemFont(ofSize: 13, weight: .regular),
            color: "#3D3D3D"
        )
        let largeNotes = UITextView().srcLine()
        largeNotes.isScrollEnabled = false
        largeNotes.font = .systemFont(ofSize: 24, weight: .regular)
        largeNotes.textColor = UIColor(hex: "#8A8A8E")
        largeNotes.backgroundColor = UIColor(hex: "#FFFFFF")
        largeNotes.text = "Call me on arrival"
        largeNotes.accessibilityLabel = "Message to driver"
        largeNotes.layer.borderColor = UIColor(hex: "#767676").cgColor
        largeNotes.layer.borderWidth = 1
        largeNotes.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 17. Expect no result. Large text that the user typed.
        let postalCodeLabel = label(
            "Postal code",
            font: .systemFont(ofSize: 13, weight: .regular),
            color: "#3D3D3D"
        )
        let postalCode = UITextField().srcLine()
        postalCode.borderStyle = .roundedRect
        postalCode.font = .systemFont(ofSize: 24, weight: .regular)
        postalCode.textColor = UIColor(hex: "#8A8A8E")
        postalCode.backgroundColor = UIColor(hex: "#FFFFFF")
        postalCode.text = "90210"
        postalCode.textContentType = .postalCode
        postalCode.accessibilityLabel = "Postal code"
        postalCode.widthAnchor.constraint(equalToConstant: 260).isActive = true

        // 18. Expect no result. A placeholder is real text and is not exempt.
        let cityLabel = label(
            "City",
            font: .systemFont(ofSize: 13, weight: .regular),
            color: "#3D3D3D"
        )
        let city = UITextField().srcLine()
        city.borderStyle = .roundedRect
        city.font = .systemFont(ofSize: 17, weight: .regular)
        city.textColor = UIColor(hex: "#3D3D3D")
        city.backgroundColor = UIColor(hex: "#FFFFFF")
        city.attributedPlaceholder = NSAttributedString(
            string: "City or town",
            attributes: [.foregroundColor: UIColor(hex: "#595959")]
        )
        city.textContentType = .addressCity
        city.accessibilityLabel = "City"
        city.widthAnchor.constraint(equalToConstant: 260).isActive = true

        // 19. Expect no result. The hint of a password field.
        let passwordLabel = label(
            "New password",
            font: .systemFont(ofSize: 13, weight: .regular),
            color: "#3D3D3D"
        )
        let password = UITextField().srcLine()
        password.borderStyle = .roundedRect
        password.isSecureTextEntry = true
        password.font = .systemFont(ofSize: 17, weight: .regular)
        password.textColor = UIColor(hex: "#3D3D3D")
        password.backgroundColor = UIColor(hex: "#FFFFFF")
        password.attributedPlaceholder = NSAttributedString(
            string: "At least 12 characters",
            attributes: [.foregroundColor: UIColor(hex: "#595959")]
        )
        password.textContentType = .newPassword
        password.accessibilityLabel = "New password"
        password.widthAnchor.constraint(equalToConstant: 260).isActive = true

        // 20. Expect no result. The search text. The bar's own field draws it.
        let search = UISearchBar().srcLine()
        search.searchBarStyle = .minimal
        search.searchTextField.font = .systemFont(ofSize: 17, weight: .regular)
        search.searchTextField.textColor = UIColor(hex: "#595959")
        search.searchTextField.backgroundColor = UIColor(hex: "#FFFFFF")
        search.text = "Running shoes"
        search.searchTextField.accessibilityLabel = "Search products"
        search.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 21. Expect no result. Only the link has this color. The rest of the sentence is dark.
        let sentence = NSMutableAttributedString(
            string: "Read our privacy policy first.",
            attributes: [.font: UIFont.systemFont(ofSize: 17, weight: .regular), .foregroundColor: UIColor(hex: "#3D3D3D")]
        )
        sentence.addAttribute(.link, value: "https://example.com/privacy", range: NSRange(location: 9, length: 14))
        let policy = UITextView().srcLine()
        policy.isScrollEnabled = false
        policy.isEditable = false
        policy.backgroundColor = UIColor(hex: "#FFFFFF")
        policy.attributedText = sentence
        policy.linkTextAttributes = [
            .foregroundColor: UIColor(hex: "#595959"),
            .underlineStyle: NSUnderlineStyle.single.rawValue
        ]
        policy.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 22. Expect no result. A link on its own, in large text.
        let trackOrder = UIButton(type: .custom).srcLine()
        trackOrder.setTitle("Track your order", for: .normal)
        trackOrder.setTitleColor(UIColor(hex: "#8A8A8E"), for: .normal)
        trackOrder.titleLabel?.font = .systemFont(ofSize: 20, weight: .bold)
        trackOrder.backgroundColor = UIColor(hex: "#FFFFFF")
        trackOrder.accessibilityTraits = .link

        // 23. Expect no result. Only the last word has this color. A checker that reads the
        // color of the first letter judges the wrong one.
        let trialText = NSMutableAttributedString(
            string: "Your trial ends tomorrow",
            attributes: [.font: UIFont.systemFont(ofSize: 17, weight: .regular), .foregroundColor: UIColor(hex: "#3D3D3D")]
        )
        trialText.addAttribute(.foregroundColor, value: UIColor(hex: "#595959"), range: NSRange(location: 16, length: 8))
        let trial = UILabel().srcLine()
        trial.attributedText = trialText

        // 24. Expect no result. The same in large text.
        let totalText = NSMutableAttributedString(
            string: "Total 42 dollars",
            attributes: [.font: UIFont.systemFont(ofSize: 24, weight: .regular), .foregroundColor: UIColor(hex: "#3D3D3D")]
        )
        totalText.addAttribute(.foregroundColor, value: UIColor(hex: "#8A8A8E"), range: NSRange(location: 6, length: 10))
        let total = UILabel().srcLine()
        total.attributedText = totalText

        // 25. Expect no result. The newer way to make a button. The colors are in its configuration.
        var payStyle = UIButton.Configuration.filled()
        payStyle.attributedTitle = AttributedString(
            "Pay now",
            attributes: AttributeContainer([.font: UIFont.systemFont(ofSize: 17, weight: .regular)])
        )
        payStyle.baseForegroundColor = UIColor(hex: "#FFFFFF")
        payStyle.baseBackgroundColor = UIColor(hex: "#0B5FA5")
        let pay = UIButton(configuration: payStyle).srcLine()

        // 26. Expect no result. The same button with a large title.
        var checkoutStyle = UIButton.Configuration.filled()
        checkoutStyle.attributedTitle = AttributedString(
            "Check out",
            attributes: AttributeContainer([.font: UIFont.systemFont(ofSize: 20, weight: .bold)])
        )
        checkoutStyle.baseForegroundColor = UIColor(hex: "#FFFFFF")
        checkoutStyle.baseBackgroundColor = UIColor(hex: "#2F80ED")
        let checkout = UIButton(configuration: checkoutStyle).srcLine()

        // 27. Expect no result. A button that opens a menu.
        let sort = UIButton(type: .custom).srcLine()
        sort.setTitle("Sort by date", for: .normal)
        sort.setTitleColor(UIColor(hex: "#595959"), for: .normal)
        sort.titleLabel?.font = .systemFont(ofSize: 17, weight: .regular)
        sort.backgroundColor = UIColor(hex: "#FFFFFF")
        sort.menu = UIMenu(children: [
            UIAction(title: "Newest first") { _ in },
            UIAction(title: "Oldest first") { _ in }
        ])
        sort.showsMenuAsPrimaryAction = true

        // 28. Expect no result. The titles of a segmented control, on a white track.
        let period = UISegmentedControl(items: ["Day", "Week"]).srcLine()
        let periodText: [NSAttributedString.Key: Any] = [
            .foregroundColor: UIColor(hex: "#595959"),
            .font: UIFont.systemFont(ofSize: 13, weight: .regular)
        ]
        period.setTitleTextAttributes(periodText, for: .normal)
        period.setTitleTextAttributes(periodText, for: .selected)
        period.setBackgroundImage(UIImage(), for: .normal, barMetrics: .default)
        period.backgroundColor = UIColor(hex: "#FFFFFF")
        period.selectedSegmentIndex = 0
        period.heightAnchor.constraint(equalToConstant: 36).isActive = true
        period.widthAnchor.constraint(equalToConstant: 200).isActive = true

        // 29. Expect no result. The rows of a picker wheel. iOS draws them at about 23pt, with a
        // gray band behind the chosen one.
        let countryLabel = label(
            "Country",
            font: .systemFont(ofSize: 13, weight: .regular),
            color: "#3D3D3D"
        )
        let country = UIPickerView().srcLine()
        country.dataSource = self
        country.delegate = self
        country.accessibilityLabel = "Country"
        country.backgroundColor = UIColor(hex: "#FFFFFF")
        country.heightAnchor.constraint(equalToConstant: 120).isActive = true
        country.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 30. Expect no result. The titles of a tab bar.
        let tabStyle = UITabBarAppearance()
        tabStyle.configureWithOpaqueBackground()
        tabStyle.backgroundColor = UIColor(hex: "#FFFFFF")
        for item in [tabStyle.stackedLayoutAppearance, tabStyle.inlineLayoutAppearance, tabStyle.compactInlineLayoutAppearance] {
            item.normal.titleTextAttributes = [.foregroundColor: UIColor(hex: "#1C1C1E")]
            item.selected.titleTextAttributes = [.foregroundColor: UIColor(hex: "#1C1C1E")]
        }
        let tabs = UITabBar().srcLine()
        tabs.items = [
            UITabBarItem(title: "Home", image: UIImage(systemName: "house"), tag: 0),
            UITabBarItem(title: "Orders", image: UIImage(systemName: "bag"), tag: 1)
        ]
        tabs.selectedItem = tabs.items?.first
        tabs.standardAppearance = tabStyle
        tabs.scrollEdgeAppearance = tabStyle
        tabs.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 31. Expect no result. The title of a navigation bar.
        let barStyle = UINavigationBarAppearance()
        barStyle.configureWithOpaqueBackground()
        barStyle.backgroundColor = UIColor(hex: "#FFFFFF")
        barStyle.titleTextAttributes = [
            .foregroundColor: UIColor(hex: "#595959"),
            .font: UIFont.systemFont(ofSize: 17, weight: .regular)
        ]
        let bar = UINavigationBar().srcLine()
        bar.standardAppearance = barStyle
        bar.scrollEdgeAppearance = barStyle
        bar.items = [UINavigationItem(title: "Account")]
        bar.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 32. Expect no result. A text button in a toolbar.
        let archive = UIBarButtonItem(title: "Archive", style: .plain, target: nil, action: nil)
        for state in [UIControl.State.normal, .highlighted] {
            archive.setTitleTextAttributes([
                .foregroundColor: UIColor(hex: "#1C1C1E"),
                .font: UIFont.systemFont(ofSize: 17, weight: .regular)
            ], for: state)
        }
        let toolbarStyle = UIToolbarAppearance()
        toolbarStyle.configureWithOpaqueBackground()
        toolbarStyle.backgroundColor = UIColor(hex: "#FFFFFF")
        let toolbar = UIToolbar(frame: CGRect(x: 0, y: 0, width: 300, height: 44)).srcLine()
        toolbar.standardAppearance = toolbarStyle
        toolbar.scrollEdgeAppearance = toolbarStyle
        toolbar.items = [archive]
        toolbar.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 33 and 34. A row of a table and the header above it. Their colors are in the
        // table's methods below.
        let table = UITableView(frame: .zero, style: .plain).srcLine()
        table.dataSource = self
        table.delegate = self
        table.isScrollEnabled = false
        table.backgroundColor = UIColor(hex: "#FFFFFF")
        table.heightAnchor.constraint(equalToConstant: 110).isActive = true
        table.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 35. Expect no result. The large title of a navigation bar.
        let largeBarStyle = UINavigationBarAppearance()
        largeBarStyle.configureWithOpaqueBackground()
        largeBarStyle.backgroundColor = UIColor(hex: "#FFFFFF")
        largeBarStyle.largeTitleTextAttributes = [
            .foregroundColor: UIColor(hex: "#8A8A8E"),
            .font: UIFont.systemFont(ofSize: 34, weight: .bold)
        ]
        let largeBar = UINavigationBar().srcLine()
        largeBar.prefersLargeTitles = true
        largeBar.standardAppearance = largeBarStyle
        largeBar.scrollEdgeAppearance = largeBarStyle
        let largeItem = UINavigationItem(title: "Wish list")
        largeItem.largeTitleDisplayMode = .always
        largeBar.items = [largeItem]
        largeBar.heightAnchor.constraint(equalToConstant: 110).isActive = true
        largeBar.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 36. Expect no result. The second line of a button. Its title is dark.
        var expressStyle = UIButton.Configuration.plain()
        expressStyle.attributedTitle = AttributedString(
            "Express delivery",
            attributes: AttributeContainer([
                .font: UIFont.systemFont(ofSize: 17, weight: .regular),
                .foregroundColor: UIColor(hex: "#3D3D3D")
            ])
        )
        expressStyle.attributedSubtitle = AttributedString(
            "Arrives tomorrow",
            attributes: AttributeContainer([
                .font: UIFont.systemFont(ofSize: 15, weight: .regular),
                .foregroundColor: UIColor(hex: "#595959")
            ])
        )
        expressStyle.background.backgroundColor = UIColor(hex: "#FFFFFF")
        let express = UIButton(configuration: expressStyle).srcLine()

        // 37. Expect no result. The badge on a tab.
        let badgeStyle = UITabBarAppearance()
        badgeStyle.configureWithOpaqueBackground()
        badgeStyle.backgroundColor = UIColor(hex: "#FFFFFF")
        for item in [badgeStyle.stackedLayoutAppearance, badgeStyle.inlineLayoutAppearance, badgeStyle.compactInlineLayoutAppearance] {
            item.normal.badgeBackgroundColor = UIColor(hex: "#0B5FA5")
            item.selected.badgeBackgroundColor = UIColor(hex: "#0B5FA5")
            for state in [item.normal, item.selected] {
                state.badgeTextAttributes = [
                    .foregroundColor: UIColor(hex: "#FFFFFF"),
                    .font: UIFont.systemFont(ofSize: 13, weight: .regular)
                ]
            }
            item.normal.titleTextAttributes = [.foregroundColor: UIColor(hex: "#1C1C1E")]
            item.selected.titleTextAttributes = [.foregroundColor: UIColor(hex: "#1C1C1E")]
        }
        let badgeTabs = UITabBar().srcLine()
        badgeTabs.items = [
            UITabBarItem(title: "Offers", image: UIImage(systemName: "tag"), tag: 0),
            UITabBarItem(title: "Profile", image: UIImage(systemName: "person"), tag: 1)
        ]
        badgeTabs.items?.first?.badgeValue = "New"
        badgeTabs.selectedItem = badgeTabs.items?.last
        badgeTabs.standardAppearance = badgeStyle
        badgeTabs.scrollEdgeAppearance = badgeStyle
        badgeTabs.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 38. Expect no result. The hint of an empty search bar.
        let emptySearch = UISearchBar().srcLine()
        emptySearch.searchBarStyle = .minimal
        emptySearch.searchTextField.font = .systemFont(ofSize: 17, weight: .regular)
        emptySearch.searchTextField.backgroundColor = UIColor(hex: "#FFFFFF")
        emptySearch.searchTextField.attributedPlaceholder = NSAttributedString(
            string: "Search orders",
            attributes: [.foregroundColor: UIColor(hex: "#595959")]
        )
        emptySearch.searchTextField.accessibilityLabel = "Search orders"
        emptySearch.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 39. Expect no result. The scope buttons below a search bar.
        let scopedSearch = UISearchBar().srcLine()
        scopedSearch.searchBarStyle = .minimal
        scopedSearch.searchTextField.textColor = UIColor(hex: "#3D3D3D")
        scopedSearch.searchTextField.backgroundColor = UIColor(hex: "#FFFFFF")
        scopedSearch.text = "Tea"
        scopedSearch.searchTextField.accessibilityLabel = "Search by group"
        scopedSearch.scopeButtonTitles = ["Products", "Stores"]
        scopedSearch.showsScopeBar = true
        for state in [UIControl.State.normal, .selected] {
            scopedSearch.setScopeBarButtonTitleTextAttributes([
                .foregroundColor: UIColor(hex: "#595959"),
                .font: UIFont.systemFont(ofSize: 13, weight: .regular)
            ], for: state)
        }
        scopedSearch.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // The collection for row 40. The color of its cell is in the collection's methods below.
        var listStyle = UICollectionLayoutListConfiguration(appearance: .plain)
        listStyle.backgroundColor = UIColor(hex: "#FFFFFF")
        let collection = UICollectionView(
            frame: .zero,
            collectionViewLayout: UICollectionViewCompositionalLayout.list(using: listStyle)
        ).srcLine()
        collection.register(UICollectionViewListCell.self, forCellWithReuseIdentifier: "cell")
        collection.dataSource = self
        collection.isScrollEnabled = false
        collection.backgroundColor = UIColor(hex: "#FFFFFF")
        collection.heightAnchor.constraint(equalToConstant: 60).isActive = true
        collection.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 41. Expect no result. The message of an empty screen. Its title is dark.
        var emptyStyle = UIContentUnavailableConfiguration.empty()
        emptyStyle.text = "No reviews yet"
        emptyStyle.textProperties.font = .systemFont(ofSize: 20, weight: .bold)
        emptyStyle.textProperties.color = UIColor(hex: "#3D3D3D")
        emptyStyle.secondaryText = "Your reviews appear here"
        emptyStyle.secondaryTextProperties.font = .systemFont(ofSize: 15, weight: .regular)
        emptyStyle.secondaryTextProperties.color = UIColor(hex: "#595959")
        emptyStyle.background.backgroundColor = UIColor(hex: "#FFFFFF")
        let emptyState = UIContentUnavailableView(configuration: emptyStyle).srcLine()
        emptyState.heightAnchor.constraint(equalToConstant: 110).isActive = true
        emptyState.widthAnchor.constraint(equalToConstant: 300).isActive = true

        return [
            row("15. Text box 17pt, 7.00:1. Expect no result", labeled(notesLabel, notes)),
            row("16. Text box 24pt, 3.44:1. Expect no result", labeled(largeNotesLabel, largeNotes)),
            row("17. Text field 24pt, 3.44:1. Expect no result", labeled(postalCodeLabel, postalCode)),
            row("18. Placeholder 17pt, 7.00:1. Expect no result", labeled(cityLabel, city)),
            row("19. Password hint 17pt, 7.00:1. Expect no result", labeled(passwordLabel, password)),
            row("20. Search text 17pt, 7.00:1. Expect no result", search),
            row("21. Link in text 17pt, 7.00:1. Expect no result", policy),
            row("22. Link 20pt bold, 3.44:1. Expect no result", trackOrder),
            row("23. Colored word 17pt, 7.00:1. Expect no result", trial),
            row("24. Colored word 24pt, 3.44:1. Expect no result", total),
            row("25. Filled button 17pt, 6.57:1. Expect no result", pay),
            row("26. Filled button 20pt bold, 3.87:1. Expect no result", checkout),
            row("27. Menu button 17pt, 7.00:1. Expect no result", sort),
            row("28. Segments 13pt, 7.00:1. Expect no result", period),
            row("29. Picker wheel 23pt, 4.48:1. Expect no result", labeled(countryLabel, country)),
            row("30. Tab bar item, 13.96:1. Expect no result", tabs),
            row("31. Bar title 17pt, 7.00:1. Expect no result", bar),
            row("32. Toolbar button 17pt, 16.55:1. Expect no result", toolbar),
            row("33. List row 17pt, 7.00:1. Expect no result. 34. List header 20pt bold, 3.44:1. Expect no result", table),
            row("35. Large bar title 34pt bold, 3.44:1. Expect no result", largeBar),
            row("36. Button subtitle 15pt, 7.00:1. Expect no result", express),
            row("37. Tab badge 13pt, 6.57:1. Expect no result", badgeTabs),
            row("38. Search hint 17pt, 7.00:1. Expect no result", emptySearch),
            row("39. Search scopes 13pt, 5.44:1. Expect no result", scopedSearch),
            row("40. Collection cell 17pt, 7.00:1. Expect no result", collection),
            row("41. Empty state 15pt, 7.00:1. Expect no result", emptyState)
        ]
    }

    /// A visible label above its field.
    private func labeled(_ label: UILabel, _ field: UIView) -> UIStackView {
        let stack = UIStackView(arrangedSubviews: [label, field])
        stack.axis = .vertical
        stack.spacing = 4
        stack.alignment = .leading
        return stack
    }

    // MARK: - Helpers

    private func label(_ text: String, font: UIFont, color: String) -> UILabel {
        let l = UILabel()
        l.text = text
        l.font = font
        l.textColor = UIColor(hex: color)
        l.numberOfLines = 0
        return l
    }

    /// A label inside a coloured container. The contrast question belongs to the LABEL —
    /// that is the view the scan measures — but the container is what the caller holds, so
    /// `line`/`file` are forwarded down to it. `#line` as a default argument expands at the
    /// CALL SITE, so each badge is tagged with the line that built it rather than with a
    /// single line inside this helper, which would collapse them all into one finding.
    private func paddedLabel(_ text: String, font: UIFont, color: String, background: String,
                             line: Int = #line, file: String = #fileID) -> UIView {
        let l = label(text, font: font, color: color).srcLine(line, file: file)
        let container = UIView()
        container.backgroundColor = UIColor(hex: background)
        container.layer.cornerRadius = 6
        l.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(l)
        NSLayoutConstraint.activate([
            l.topAnchor.constraint(equalTo: container.topAnchor, constant: 4),
            l.bottomAnchor.constraint(equalTo: container.bottomAnchor, constant: -4),
            l.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 8),
            l.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -8)
        ])
        return container
    }

    /// The caption above each sample is itself high-contrast, so the
    /// scaffolding of the fixture never becomes a finding.
    private func row(_ caption: String, _ sample: UIView) -> UIView {
        let c = UILabel()
        c.text = caption
        c.font = .systemFont(ofSize: 11, weight: .medium)
        c.textColor = UIColor(hex: "#3D3D3D")
        let stack = UIStackView(arrangedSubviews: [c, sample])
        stack.axis = .vertical
        stack.spacing = 6
        stack.alignment = .leading
        return stack
    }
}

// MARK: - The picker wheel (row 29)

extension AccessibleTextContrastPassViewController: UIPickerViewDataSource, UIPickerViewDelegate {
    func numberOfComponents(in pickerView: UIPickerView) -> Int { 1 }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int { 1 }

    func pickerView(_ pickerView: UIPickerView, attributedTitleForRow row: Int, forComponent component: Int) -> NSAttributedString? {
        NSAttributedString(string: "Canada", attributes: [.foregroundColor: UIColor(hex: "#6E6E73")])
    }
}

// MARK: - The table (rows 33 and 34)

extension AccessibleTextContrastPassViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { 1 }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        // 33. Expect no result. A row of a table.
        let cell = UITableViewCell(style: .default, reuseIdentifier: nil).srcLine()
        var content = cell.defaultContentConfiguration()
        content.text = "Home address"
        content.textProperties.font = .systemFont(ofSize: 17, weight: .regular)
        content.textProperties.color = UIColor(hex: "#595959")
        cell.contentConfiguration = content
        cell.backgroundColor = UIColor(hex: "#FFFFFF")
        return cell
    }

    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        // 34. Expect no result. The header above the rows.
        let header = UITableViewHeaderFooterView(reuseIdentifier: nil).srcLine()
        var content = header.defaultContentConfiguration()
        content.text = "Saved places"
        content.textProperties.font = .systemFont(ofSize: 20, weight: .bold)
        content.textProperties.color = UIColor(hex: "#8A8A8E")
        header.contentConfiguration = content
        var background = UIBackgroundConfiguration.clear()
        background.backgroundColor = UIColor(hex: "#FFFFFF")
        header.backgroundConfiguration = background
        header.accessibilityTraits.insert(.header)
        return header
    }

    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat { 50 }
}

// MARK: - The collection (row 40)

extension AccessibleTextContrastPassViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int { 1 }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        // 40. Expect no result. A cell of a collection view.
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath).srcLine()
        var content = UIListContentConfiguration.cell()
        content.text = "Gift cards"
        content.textProperties.font = .systemFont(ofSize: 17, weight: .regular)
        content.textProperties.color = UIColor(hex: "#595959")
        cell.contentConfiguration = content
        cell.backgroundColor = UIColor(hex: "#FFFFFF")
        return cell
    }
}

extension UIColor {
    /// Fixed sRGB from a hex string. Deliberately NOT a dynamic or system
    /// colour, so every ratio in these fixtures is deterministic and does
    /// not shift with appearance or accessibility settings.
    convenience init(hex: String) {
        var s = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        if s.hasPrefix("#") { s.removeFirst() }
        var value: UInt64 = 0
        Scanner(string: s).scanHexInt64(&value)
        let r = CGFloat((value & 0xFF0000) >> 16) / 255
        let g = CGFloat((value & 0x00FF00) >> 8) / 255
        let b = CGFloat(value & 0x0000FF) / 255
        self.init(red: r, green: g, blue: b, alpha: 1)
    }
}
