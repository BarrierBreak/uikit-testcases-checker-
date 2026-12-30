import UIKit

/// TEXT CONTRAST — Fail tier, solid backgrounds.
///
/// Every ratio here is below 3:1, which is the floor for large text, so
/// nothing on this screen passes at any size or weight and no exemption
/// applies. There is no threshold subtlety to get right — if a checker
/// misses these it is broken, not merely imprecise.
///
/// Two rows are worth separate attention because they fail in a way that
/// looks like the opposite of a contrast bug:
///
///   • Row 7 is dark-on-dark rather than light-on-light. Tools that sample
///     text colour and assume a light background, or that hardcode white
///     as the comparison, will pass it.
///   • Row 10 is white text on white background — a real regression shape,
///     usually from a theme change that updated one colour and not the
///     other. The text is invisible, the ratio is 1.00:1, and the label is
///     still in the accessibility tree announcing content nobody can see.
///
/// Rows 11 to 14 test the two rules by ID: BB40018 (standard text, 4.5:1)
/// and BB40020 (large text, 3:1). Each row must be reported under its own ID.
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
/// Scenarios covered (41):
///   1.  Body 17pt regular      #B4B4B4 on #FFFFFF — 2.07:1
///   2.  Large 18pt regular     #B4B4B4 on #FFFFFF — 2.07:1
///   3.  Bold 14pt              #B4B4B4 on #FFFFFF — 2.07:1
///   4.  Button title on tint   #FFFFFF on #34C759 — 2.22:1
///   5.  Caption 13pt           #A6A6A6 on #FFFFFF — 2.43:1
///   6.  Link text 15pt         #7EB8F0 on #FFFFFF — 2.10:1
///   7.  Dark on dark 15pt      #5A5A5E on #1C1C1E — 2.48:1
///   8.  Badge 11pt on tint     #FFFFFF on #7FC4F0 — 1.90:1
///   9.  Error 13pt             #FF9A94 on #FFFFFF — 1.85:1
///   10. Invisible text 17pt    #FFFFFF on #FFFFFF — 1.00:1
///   11. Typed text 17pt        #B4B4B4 on #FFFFFF — 2.07:1  expect BB40018
///   12. Banner text 15pt       #FFFFFF on #FFCC00 — 1.51:1  expect BB40018
///   13. Screen title 28pt bold #C7C7CC on #FFFFFF — 1.68:1  expect BB40020
///   14. Button title 20pt bold #FFFFFF on #FF9500 — 2.20:1  expect BB40020
///   15. Text box 17pt           #B4B4B4 on #FFFFFF — 2.07:1  expect BB40018
///   16. Text box 24pt           #B4B4B4 on #FFFFFF — 2.07:1  expect BB40020
///   17. Text field 24pt         #B4B4B4 on #FFFFFF — 2.07:1  expect BB40020
///   18. Placeholder 17pt        #B4B4B4 on #FFFFFF — 2.07:1  expect BB40018
///   19. Password hint 17pt      #B4B4B4 on #FFFFFF — 2.07:1  expect BB40018
///   20. Search text 17pt        #B4B4B4 on #FFFFFF — 2.07:1  expect BB40018
///   21. Link in text 17pt       #B4B4B4 on #FFFFFF — 2.07:1  expect BB40018
///   22. Link 20pt bold          #B4B4B4 on #FFFFFF — 2.07:1  expect BB40020
///   23. Colored word 17pt       #B4B4B4 on #FFFFFF — 2.07:1  expect BB40018
///   24. Colored word 24pt       #B4B4B4 on #FFFFFF — 2.07:1  expect BB40020
///   25. Filled button 17pt      #FFFFFF on #FF9500 — 2.20:1  expect BB40018
///   26. Filled button 20pt bold #FFFFFF on #FF9500 — 2.20:1  expect BB40020
///   27. Menu button 17pt        #B4B4B4 on #FFFFFF — 2.07:1  expect BB40018
///   28. Segments 13pt           #B4B4B4 on #FFFFFF — 2.07:1  expect BB40018
///   29. Picker wheel 23pt       #B1B1B2 on #F4F4F5 — 1.95:1  expect BB40020
///   30. Tab bar item            #B6B6B6 on #EBEBEB — 1.70:1  expect BB40018
///   31. Bar title 17pt          #B4B4B4 on #FFFFFF — 2.07:1  expect BB40018
///   32. Toolbar button 17pt     #E4E4E4 on #FDFDFD — 1.25:1  expect BB40018
///   33. List row 17pt           #B4B4B4 on #FFFFFF — 2.07:1  expect BB40018
///   34. List header 20pt bold   #B4B4B4 on #FFFFFF — 2.07:1  expect BB40020
///   35. Large bar title 34pt bold #B4B4B4 on #FFFFFF — 2.07:1  expect BB40020
///   36. Button subtitle 15pt    #B4B4B4 on #FFFFFF — 2.07:1  expect BB40018
///   37. Tab badge 13pt          #FFFFFF on #FF9500 — 2.20:1  expect BB40018
///   38. Search hint 17pt        #B4B4B4 on #FFFFFF — 2.07:1  expect BB40018
///   39. Search scopes 13pt      #B6B6B6 on #E6E6E6 — 1.62:1  expect BB40018
///   40. Collection cell 17pt    #B4B4B4 on #FFFFFF — 2.07:1  expect BB40018
///   41. Empty state 15pt        #B4B4B4 on #FFFFFF — 2.07:1  expect BB40018
///
/// Deliberately broken; reference only.
final class AccessibleTextContrastFailViewController: UIViewController {

    private let contentStack = UIStackView()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(hex: "#FFFFFF")
        buildLayout()
    }

    private func buildLayout() {
        // 1. Light grey body text at 2.07:1. Below the large-text floor,
        // so increasing the font size does not rescue it.
        let body = label(
            "The quick brown fox jumps over the lazy dog.",
            font: .systemFont(ofSize: 17, weight: .regular),
            color: "#B4B4B4"
        ).srcLine()

        // 2. The same colour at 18pt, to make the point that the size
        // relaxation is a floor of 3:1 and not an exemption.
        let large = label(
            "Large headline text",
            font: .systemFont(ofSize: 18, weight: .regular),
            color: "#B4B4B4"
        ).srcLine()

        // 3. And at 14pt bold, which does qualify as large text and still
        // falls short.
        let bold = label(
            "Bold 14pt is large text and still fails",
            font: .systemFont(ofSize: 14, weight: .bold),
            color: "#B4B4B4"
        ).srcLine()

        // 4. White on the bright system green — 2.22:1. This pairing is
        // everywhere in shipping apps because it looks correct on a
        // designer's calibrated display at full brightness.
        let button = UIButton(type: .custom).srcLine()
        button.setTitle("Continue", for: .normal)
        button.setTitleColor(UIColor(hex: "#FFFFFF"), for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 17, weight: .semibold)
        button.backgroundColor = UIColor(hex: "#34C759")
        button.layer.cornerRadius = 10
        button.contentEdgeInsets = UIEdgeInsets(top: 12, left: 20, bottom: 12, right: 20)

        // 5. Caption at 2.43:1.
        let caption = label(
            "Last updated 3 minutes ago",
            font: .systemFont(ofSize: 13, weight: .regular),
            color: "#A6A6A6"
        ).srcLine()

        // 6. A pale link colour at 2.10:1. Links carry a second obligation
        // under 1.4.1 — they must not rely on colour alone to be
        // identifiable — but this row fails 1.4.3 on its own terms first.
        let link = label(
            "View documentation",
            font: .systemFont(ofSize: 15, weight: .regular),
            color: "#7EB8F0"
        ).srcLine()

        // 7. Dark on dark. Same failure, inverted polarity — the text is
        // darker than a light background would be but sits on a near-black
        // panel at 2.48:1.
        let darkPanel = UIView()
        darkPanel.backgroundColor = UIColor(hex: "#1C1C1E")
        darkPanel.layer.cornerRadius = 8
        let darkText = label(
            "Dark text on a dark panel",
            font: .systemFont(ofSize: 15, weight: .regular),
            color: "#5A5A5E"
        ).srcLine()
        darkText.translatesAutoresizingMaskIntoConstraints = false
        darkPanel.addSubview(darkText)
        NSLayoutConstraint.activate([
            darkText.topAnchor.constraint(equalTo: darkPanel.topAnchor, constant: 12),
            darkText.bottomAnchor.constraint(equalTo: darkPanel.bottomAnchor, constant: -12),
            darkText.leadingAnchor.constraint(equalTo: darkPanel.leadingAnchor, constant: 12),
            darkText.trailingAnchor.constraint(equalTo: darkPanel.trailingAnchor, constant: -12)
        ])

        // 8. Badge at 1.90:1 — small text on a pale tint, the worst
        // combination on the screen.
        let badge = paddedLabel(
            "3 NEW",
            font: .systemFont(ofSize: 11, weight: .bold),
            color: "#FFFFFF",
            background: "#7FC4F0"
        )

        // 9. Error text at 1.85:1. A washed-out red that reads as pink and
        // does not register as an error to anyone.
        let error = label(
            "Enter a valid email address",
            font: .systemFont(ofSize: 13, weight: .regular),
            color: "#FF9A94"
        ).srcLine()

        // 10. White on white — 1.00:1. Invisible, still present in the
        // accessibility tree, still announced by VoiceOver. The mismatch
        // between what is announced and what is visible is the tell.
        let invisible = label(
            "This paragraph is invisible on this background.",
            font: .systemFont(ofSize: 17, weight: .regular),
            color: "#FFFFFF"
        ).srcLine()

        // 11. Expect BB40018. Text that the user typed. It is standard text, not a placeholder.
        let nameLabel = label(
            "Full name",
            font: .systemFont(ofSize: 13, weight: .regular),
            color: "#3D3D3D"
        )
        let nameField = UITextField().srcLine()
        nameField.borderStyle = .roundedRect
        nameField.font = .systemFont(ofSize: 17, weight: .regular)
        nameField.textColor = UIColor(hex: "#B4B4B4")
        nameField.backgroundColor = UIColor(hex: "#FFFFFF")
        nameField.text = "Jane Cooper"
        nameField.textContentType = .name
        nameField.accessibilityLabel = "Full name"
        nameField.widthAnchor.constraint(equalToConstant: 260).isActive = true
        let labeledField = UIStackView(arrangedSubviews: [nameLabel, nameField])
        labeledField.axis = .vertical
        labeledField.spacing = 4
        labeledField.alignment = .leading

        // 12. Expect BB40018. White on yellow: a warning banner in the stock colors.
        let banner = paddedLabel(
            "Your trial ends tomorrow",
            font: .systemFont(ofSize: 15, weight: .regular),
            color: "#FFFFFF",
            background: "#FFCC00"
        )

        // 13. Expect BB40020. A screen title. At 28pt bold it needs only 3:1, and
        // it doesn't reach that either.
        let screenTitle = label(
            "Order history",
            font: .systemFont(ofSize: 28, weight: .bold),
            color: "#C7C7CC"
        ).srcLine()
        screenTitle.accessibilityTraits.insert(.header)

        // 14. Expect BB40020. A 20pt bold title is large text, so this belongs to
        // the large text rule. The 17pt title in row 4 does not.
        let largeButton = UIButton(type: .custom).srcLine()
        largeButton.setTitle("Get started", for: .normal)
        largeButton.setTitleColor(UIColor(hex: "#FFFFFF"), for: .normal)
        largeButton.titleLabel?.font = .systemFont(ofSize: 20, weight: .bold)
        largeButton.backgroundColor = UIColor(hex: "#FF9500")
        largeButton.layer.cornerRadius = 10
        largeButton.contentEdgeInsets = UIEdgeInsets(top: 12, left: 20, bottom: 12, right: 20)

        contentStack.axis = .vertical
        contentStack.spacing = 24
        contentStack.alignment = .leading
        contentStack.translatesAutoresizingMaskIntoConstraints = false

        [
            row("1. Body 17pt — 2.07:1", body),
            row("2. Large 18pt — 2.07:1", large),
            row("3. Bold 14pt — 2.07:1", bold),
            row("4. Button title — 2.22:1", button),
            row("5. Caption 13pt — 2.43:1", caption),
            row("6. Link 15pt — 2.10:1", link),
            row("7. Dark on dark 15pt — 2.48:1", darkPanel),
            row("8. Badge 11pt — 1.90:1", badge),
            row("9. Error 13pt — 1.85:1", error),
            row("10. Invisible text — 1.00:1", invisible),
            row("11. Typed text 17pt, 2.07:1. Expect BB40018", labeledField),
            row("12. Banner 15pt, 1.51:1. Expect BB40018", banner),
            row("13. Title 28pt bold, 1.68:1. Expect BB40020", screenTitle),
            row("14. Button 20pt bold, 2.20:1. Expect BB40020", largeButton)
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
        // 15. Expect BB40018. A text box with several lines.
        let notesLabel = label(
            "Delivery notes",
            font: .systemFont(ofSize: 13, weight: .regular),
            color: "#3D3D3D"
        )
        let notes = UITextView().srcLine()
        notes.isScrollEnabled = false
        notes.font = .systemFont(ofSize: 17, weight: .regular)
        notes.textColor = UIColor(hex: "#B4B4B4")
        notes.backgroundColor = UIColor(hex: "#FFFFFF")
        notes.text = "Leave the parcel with a neighbor"
        notes.accessibilityLabel = "Delivery notes"
        notes.layer.borderColor = UIColor(hex: "#767676").cgColor
        notes.layer.borderWidth = 1
        notes.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 16. Expect BB40020. The same text box with large text.
        let largeNotesLabel = label(
            "Message to driver",
            font: .systemFont(ofSize: 13, weight: .regular),
            color: "#3D3D3D"
        )
        let largeNotes = UITextView().srcLine()
        largeNotes.isScrollEnabled = false
        largeNotes.font = .systemFont(ofSize: 24, weight: .regular)
        largeNotes.textColor = UIColor(hex: "#B4B4B4")
        largeNotes.backgroundColor = UIColor(hex: "#FFFFFF")
        largeNotes.text = "Call me on arrival"
        largeNotes.accessibilityLabel = "Message to driver"
        largeNotes.layer.borderColor = UIColor(hex: "#767676").cgColor
        largeNotes.layer.borderWidth = 1
        largeNotes.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 17. Expect BB40020. Large text that the user typed.
        let postalCodeLabel = label(
            "Postal code",
            font: .systemFont(ofSize: 13, weight: .regular),
            color: "#3D3D3D"
        )
        let postalCode = UITextField().srcLine()
        postalCode.borderStyle = .roundedRect
        postalCode.font = .systemFont(ofSize: 24, weight: .regular)
        postalCode.textColor = UIColor(hex: "#B4B4B4")
        postalCode.backgroundColor = UIColor(hex: "#FFFFFF")
        postalCode.text = "90210"
        postalCode.textContentType = .postalCode
        postalCode.accessibilityLabel = "Postal code"
        postalCode.widthAnchor.constraint(equalToConstant: 260).isActive = true

        // 18. Expect BB40018. A placeholder is real text and is not exempt.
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
            attributes: [.foregroundColor: UIColor(hex: "#B4B4B4")]
        )
        city.textContentType = .addressCity
        city.accessibilityLabel = "City"
        city.widthAnchor.constraint(equalToConstant: 260).isActive = true

        // 19. Expect BB40018. The hint of a password field.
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
            attributes: [.foregroundColor: UIColor(hex: "#B4B4B4")]
        )
        password.textContentType = .newPassword
        password.accessibilityLabel = "New password"
        password.widthAnchor.constraint(equalToConstant: 260).isActive = true

        // 20. Expect BB40018. The search text. The bar's own field draws it.
        let search = UISearchBar().srcLine()
        search.searchBarStyle = .minimal
        search.searchTextField.font = .systemFont(ofSize: 17, weight: .regular)
        search.searchTextField.textColor = UIColor(hex: "#B4B4B4")
        search.searchTextField.backgroundColor = UIColor(hex: "#FFFFFF")
        search.text = "Running shoes"
        search.searchTextField.accessibilityLabel = "Search products"
        search.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 21. Expect BB40018. Only the link has this color. The rest of the sentence is dark.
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
            .foregroundColor: UIColor(hex: "#B4B4B4"),
            .underlineStyle: NSUnderlineStyle.single.rawValue
        ]
        policy.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 22. Expect BB40020. A link on its own, in large text.
        let trackOrder = UIButton(type: .custom).srcLine()
        trackOrder.setTitle("Track your order", for: .normal)
        trackOrder.setTitleColor(UIColor(hex: "#B4B4B4"), for: .normal)
        trackOrder.titleLabel?.font = .systemFont(ofSize: 20, weight: .bold)
        trackOrder.backgroundColor = UIColor(hex: "#FFFFFF")
        trackOrder.accessibilityTraits = .link

        // 23. Expect BB40018. Only the last word has this color. A checker that reads the
        // color of the first letter judges the wrong one.
        let trialText = NSMutableAttributedString(
            string: "Your trial ends tomorrow",
            attributes: [.font: UIFont.systemFont(ofSize: 17, weight: .regular), .foregroundColor: UIColor(hex: "#3D3D3D")]
        )
        trialText.addAttribute(.foregroundColor, value: UIColor(hex: "#B4B4B4"), range: NSRange(location: 16, length: 8))
        let trial = UILabel().srcLine()
        trial.attributedText = trialText

        // 24. Expect BB40020. The same in large text.
        let totalText = NSMutableAttributedString(
            string: "Total 42 dollars",
            attributes: [.font: UIFont.systemFont(ofSize: 24, weight: .regular), .foregroundColor: UIColor(hex: "#3D3D3D")]
        )
        totalText.addAttribute(.foregroundColor, value: UIColor(hex: "#B4B4B4"), range: NSRange(location: 6, length: 10))
        let total = UILabel().srcLine()
        total.attributedText = totalText

        // 25. Expect BB40018. The newer way to make a button. The colors are in its configuration.
        var payStyle = UIButton.Configuration.filled()
        payStyle.attributedTitle = AttributedString(
            "Pay now",
            attributes: AttributeContainer([.font: UIFont.systemFont(ofSize: 17, weight: .regular)])
        )
        payStyle.baseForegroundColor = UIColor(hex: "#FFFFFF")
        payStyle.baseBackgroundColor = UIColor(hex: "#FF9500")
        let pay = UIButton(configuration: payStyle).srcLine()

        // 26. Expect BB40020. The same button with a large title.
        var checkoutStyle = UIButton.Configuration.filled()
        checkoutStyle.attributedTitle = AttributedString(
            "Check out",
            attributes: AttributeContainer([.font: UIFont.systemFont(ofSize: 20, weight: .bold)])
        )
        checkoutStyle.baseForegroundColor = UIColor(hex: "#FFFFFF")
        checkoutStyle.baseBackgroundColor = UIColor(hex: "#FF9500")
        let checkout = UIButton(configuration: checkoutStyle).srcLine()

        // 27. Expect BB40018. A button that opens a menu.
        let sort = UIButton(type: .custom).srcLine()
        sort.setTitle("Sort by date", for: .normal)
        sort.setTitleColor(UIColor(hex: "#B4B4B4"), for: .normal)
        sort.titleLabel?.font = .systemFont(ofSize: 17, weight: .regular)
        sort.backgroundColor = UIColor(hex: "#FFFFFF")
        sort.menu = UIMenu(children: [
            UIAction(title: "Newest first") { _ in },
            UIAction(title: "Oldest first") { _ in }
        ])
        sort.showsMenuAsPrimaryAction = true

        // 28. Expect BB40018. The titles of a segmented control, on a white track.
        let period = UISegmentedControl(items: ["Day", "Week"]).srcLine()
        let periodText: [NSAttributedString.Key: Any] = [
            .foregroundColor: UIColor(hex: "#B4B4B4"),
            .font: UIFont.systemFont(ofSize: 13, weight: .regular)
        ]
        period.setTitleTextAttributes(periodText, for: .normal)
        period.setTitleTextAttributes(periodText, for: .selected)
        period.setBackgroundImage(UIImage(), for: .normal, barMetrics: .default)
        period.backgroundColor = UIColor(hex: "#FFFFFF")
        period.selectedSegmentIndex = 0
        period.heightAnchor.constraint(equalToConstant: 36).isActive = true
        period.widthAnchor.constraint(equalToConstant: 200).isActive = true

        // 29. Expect BB40020. The rows of a picker wheel. iOS draws them at about 23pt, with a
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

        // 30. Expect BB40018. The titles of a tab bar.
        let tabStyle = UITabBarAppearance()
        tabStyle.configureWithOpaqueBackground()
        tabStyle.backgroundColor = UIColor(hex: "#FFFFFF")
        for item in [tabStyle.stackedLayoutAppearance, tabStyle.inlineLayoutAppearance, tabStyle.compactInlineLayoutAppearance] {
            item.normal.titleTextAttributes = [.foregroundColor: UIColor(hex: "#B4B4B4")]
            item.selected.titleTextAttributes = [.foregroundColor: UIColor(hex: "#B4B4B4")]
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

        // 31. Expect BB40018. The title of a navigation bar.
        let barStyle = UINavigationBarAppearance()
        barStyle.configureWithOpaqueBackground()
        barStyle.backgroundColor = UIColor(hex: "#FFFFFF")
        barStyle.titleTextAttributes = [
            .foregroundColor: UIColor(hex: "#B4B4B4"),
            .font: UIFont.systemFont(ofSize: 17, weight: .regular)
        ]
        let bar = UINavigationBar().srcLine()
        bar.standardAppearance = barStyle
        bar.scrollEdgeAppearance = barStyle
        bar.items = [UINavigationItem(title: "Account")]
        bar.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 32. Expect BB40018. A text button in a toolbar.
        let archive = UIBarButtonItem(title: "Archive", style: .plain, target: nil, action: nil)
        for state in [UIControl.State.normal, .highlighted] {
            archive.setTitleTextAttributes([
                .foregroundColor: UIColor(hex: "#B4B4B4"),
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

        // 35. Expect BB40020. The large title of a navigation bar.
        let largeBarStyle = UINavigationBarAppearance()
        largeBarStyle.configureWithOpaqueBackground()
        largeBarStyle.backgroundColor = UIColor(hex: "#FFFFFF")
        largeBarStyle.largeTitleTextAttributes = [
            .foregroundColor: UIColor(hex: "#B4B4B4"),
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

        // 36. Expect BB40018. The second line of a button. Its title is dark.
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
                .foregroundColor: UIColor(hex: "#B4B4B4")
            ])
        )
        expressStyle.background.backgroundColor = UIColor(hex: "#FFFFFF")
        let express = UIButton(configuration: expressStyle).srcLine()

        // 37. Expect BB40018. The badge on a tab.
        let badgeStyle = UITabBarAppearance()
        badgeStyle.configureWithOpaqueBackground()
        badgeStyle.backgroundColor = UIColor(hex: "#FFFFFF")
        for item in [badgeStyle.stackedLayoutAppearance, badgeStyle.inlineLayoutAppearance, badgeStyle.compactInlineLayoutAppearance] {
            item.normal.badgeBackgroundColor = UIColor(hex: "#FF9500")
            item.selected.badgeBackgroundColor = UIColor(hex: "#FF9500")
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

        // 38. Expect BB40018. The hint of an empty search bar.
        let emptySearch = UISearchBar().srcLine()
        emptySearch.searchBarStyle = .minimal
        emptySearch.searchTextField.font = .systemFont(ofSize: 17, weight: .regular)
        emptySearch.searchTextField.backgroundColor = UIColor(hex: "#FFFFFF")
        emptySearch.searchTextField.attributedPlaceholder = NSAttributedString(
            string: "Search orders",
            attributes: [.foregroundColor: UIColor(hex: "#B4B4B4")]
        )
        emptySearch.searchTextField.accessibilityLabel = "Search orders"
        emptySearch.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 39. Expect BB40018. The scope buttons below a search bar.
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
                .foregroundColor: UIColor(hex: "#B4B4B4"),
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

        // 41. Expect BB40018. The message of an empty screen. Its title is dark.
        var emptyStyle = UIContentUnavailableConfiguration.empty()
        emptyStyle.text = "No reviews yet"
        emptyStyle.textProperties.font = .systemFont(ofSize: 20, weight: .bold)
        emptyStyle.textProperties.color = UIColor(hex: "#3D3D3D")
        emptyStyle.secondaryText = "Your reviews appear here"
        emptyStyle.secondaryTextProperties.font = .systemFont(ofSize: 15, weight: .regular)
        emptyStyle.secondaryTextProperties.color = UIColor(hex: "#B4B4B4")
        emptyStyle.background.backgroundColor = UIColor(hex: "#FFFFFF")
        let emptyState = UIContentUnavailableView(configuration: emptyStyle).srcLine()
        emptyState.heightAnchor.constraint(equalToConstant: 110).isActive = true
        emptyState.widthAnchor.constraint(equalToConstant: 300).isActive = true

        return [
            row("15. Text box 17pt, 2.07:1. Expect BB40018", labeled(notesLabel, notes)),
            row("16. Text box 24pt, 2.07:1. Expect BB40020", labeled(largeNotesLabel, largeNotes)),
            row("17. Text field 24pt, 2.07:1. Expect BB40020", labeled(postalCodeLabel, postalCode)),
            row("18. Placeholder 17pt, 2.07:1. Expect BB40018", labeled(cityLabel, city)),
            row("19. Password hint 17pt, 2.07:1. Expect BB40018", labeled(passwordLabel, password)),
            row("20. Search text 17pt, 2.07:1. Expect BB40018", search),
            row("21. Link in text 17pt, 2.07:1. Expect BB40018", policy),
            row("22. Link 20pt bold, 2.07:1. Expect BB40020", trackOrder),
            row("23. Colored word 17pt, 2.07:1. Expect BB40018", trial),
            row("24. Colored word 24pt, 2.07:1. Expect BB40020", total),
            row("25. Filled button 17pt, 2.20:1. Expect BB40018", pay),
            row("26. Filled button 20pt bold, 2.20:1. Expect BB40020", checkout),
            row("27. Menu button 17pt, 2.07:1. Expect BB40018", sort),
            row("28. Segments 13pt, 2.07:1. Expect BB40018", period),
            row("29. Picker wheel 23pt, 1.95:1. Expect BB40020", labeled(countryLabel, country)),
            row("30. Tab bar item, 1.70:1. Expect BB40018", tabs),
            row("31. Bar title 17pt, 2.07:1. Expect BB40018", bar),
            row("32. Toolbar button 17pt, 1.25:1. Expect BB40018", toolbar),
            row("33. List row 17pt, 2.07:1. Expect BB40018. 34. List header 20pt bold, 2.07:1. Expect BB40020", table),
            row("35. Large bar title 34pt bold, 2.07:1. Expect BB40020", largeBar),
            row("36. Button subtitle 15pt, 2.07:1. Expect BB40018", express),
            row("37. Tab badge 13pt, 2.20:1. Expect BB40018", badgeTabs),
            row("38. Search hint 17pt, 2.07:1. Expect BB40018", emptySearch),
            row("39. Search scopes 13pt, 1.62:1. Expect BB40018", scopedSearch),
            row("40. Collection cell 17pt, 2.07:1. Expect BB40018", collection),
            row("41. Empty state 15pt, 2.07:1. Expect BB40018", emptyState)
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

extension AccessibleTextContrastFailViewController: UIPickerViewDataSource, UIPickerViewDelegate {
    func numberOfComponents(in pickerView: UIPickerView) -> Int { 1 }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int { 1 }

    func pickerView(_ pickerView: UIPickerView, attributedTitleForRow row: Int, forComponent component: Int) -> NSAttributedString? {
        NSAttributedString(string: "Canada", attributes: [.foregroundColor: UIColor(hex: "#B4B4B4")])
    }
}

// MARK: - The table (rows 33 and 34)

extension AccessibleTextContrastFailViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { 1 }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        // 33. Expect BB40018. A row of a table.
        let cell = UITableViewCell(style: .default, reuseIdentifier: nil).srcLine()
        var content = cell.defaultContentConfiguration()
        content.text = "Home address"
        content.textProperties.font = .systemFont(ofSize: 17, weight: .regular)
        content.textProperties.color = UIColor(hex: "#B4B4B4")
        cell.contentConfiguration = content
        cell.backgroundColor = UIColor(hex: "#FFFFFF")
        return cell
    }

    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        // 34. Expect BB40020. The header above the rows.
        let header = UITableViewHeaderFooterView(reuseIdentifier: nil).srcLine()
        var content = header.defaultContentConfiguration()
        content.text = "Saved places"
        content.textProperties.font = .systemFont(ofSize: 20, weight: .bold)
        content.textProperties.color = UIColor(hex: "#B4B4B4")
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

extension AccessibleTextContrastFailViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int { 1 }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        // 40. Expect BB40018. A cell of a collection view.
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath).srcLine()
        var content = UIListContentConfiguration.cell()
        content.text = "Gift cards"
        content.textProperties.font = .systemFont(ofSize: 17, weight: .regular)
        content.textProperties.color = UIColor(hex: "#B4B4B4")
        cell.contentConfiguration = content
        cell.backgroundColor = UIColor(hex: "#FFFFFF")
        return cell
    }
}
