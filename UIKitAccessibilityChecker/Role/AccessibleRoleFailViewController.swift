import UIKit

/// Worst-case tier: several controls are given the WRONG accessibilityTraits
/// outright, actively misleading VoiceOver users about how something
/// behaves, instead of merely omitting a trait. Deliberately broken;
/// reference only.
final class AccessibleRoleFailViewController: UIViewController {

    private let refreshLabel = UILabel()
    private let headerLabel = UILabel()
    private let linkLabel = UILabel()
    private let filterChipView = UIView()
    private let filterCheckImageView = UIImageView()
    private let filterTextLabel = UILabel()
    private var shippingRowViews: [UIView] = []
    private let dialView = PlainDialControl()
    private let sparkleImageView = UIImageView(image: UIImage(systemName: "sparkle"))

    private var isWifiOnlyFilterOn = false
    private var selectedShippingOption = 0
    private let shippingOptions = ["Standard (5-7 days)", "Express (2-3 days)", "Overnight"]

    // MARK: - BB40042 and BB40043
    //
    // BB40042: text works as a link, but has no link role.
    // BB40043: text works as a button, but has no button role.
    //
    // Rows 1 to 12 open a web page, Mail, or Phone, so each one is a link.
    // Rows 13 to 27 do something on this screen, so each one is a button.
    // Each one tells VoiceOver that it is plain text or has no role.
    //
    // iOS 26 and later add the button role to a tappable UILabel when the app
    // sets no traits. Rows 13 to 27 set the traits of such a label themselves,
    // so they are wrong on every iOS version.

    private let actionStatus = UILabel()
    private var actionCount = 0
    private let linkColor = UIColor { $0.userInterfaceStyle == .dark
        ? UIColor(red: 0.55, green: 0.75, blue: 1, alpha: 1)
        : UIColor(red: 0, green: 0.28, blue: 0.7, alpha: 1)
    }

    private func linkTextRows() -> [UIView] {
        var rows = [sectionTitle("Text that works as a link")]

        // 1. Expect BB40042. Web address.
        let returnsAddress = UILabel().srcLine()
        returnsAddress.text = "www.example.com/returns"
        returnsAddress.font = .preferredFont(forTextStyle: .body)
        returnsAddress.adjustsFontForContentSizeCategory = true
        setUp(returnsAddress)
        returnsAddress.accessibilityTraits = .staticText
        returnsAddress.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(openReturns)))
        rows.append(textRow("1. Web address: expect BB40042", returnsAddress))

        // 2. Expect BB40042. Underlined text.
        let termsText = UILabel().srcLine()
        termsText.attributedText = underlined("Terms of use")
        termsText.font = .preferredFont(forTextStyle: .body)
        termsText.adjustsFontForContentSizeCategory = true
        setUp(termsText)
        termsText.accessibilityTraits = .staticText
        termsText.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(openTerms)))
        rows.append(textRow("2. Underlined text: expect BB40042", termsText))

        // 3. Expect BB40042. Plain text.
        let helpText = UILabel().srcLine()
        helpText.text = "Visit the help center"
        helpText.font = .preferredFont(forTextStyle: .body)
        helpText.adjustsFontForContentSizeCategory = true
        setUp(helpText)
        helpText.accessibilityTraits = .staticText
        let helpTap = UITapGestureRecognizer(target: self, action: #selector(openHelp))
        helpText.addGestureRecognizer(helpTap)
        rows.append(textRow("3. Plain text: expect BB40042", helpText))

        // 4. Expect BB40042. Heading that opens a page.
        let storeHeading = UILabel().srcLine()
        storeHeading.text = "Visit our new store"
        storeHeading.font = .preferredFont(forTextStyle: .headline)
        storeHeading.adjustsFontForContentSizeCategory = true
        setUp(storeHeading)
        storeHeading.accessibilityTraits = .staticText
        storeHeading.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(openStore)))
        rows.append(textRow("4. Heading that opens a page: expect BB40042", storeHeading))

        // 5. Expect BB40042. Email link.
        let emailText = UILabel().srcLine()
        emailText.attributedText = underlined("Email the support team")
        emailText.font = .preferredFont(forTextStyle: .body)
        emailText.adjustsFontForContentSizeCategory = true
        setUp(emailText)
        emailText.accessibilityTraits = .none
        emailText.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(writeToSupport)))
        rows.append(textRow("5. Email link: expect BB40042", emailText))

        // 6. Expect BB40042. Phone link.
        let callText = UILabel().srcLine()
        callText.attributedText = underlined("Call the support team")
        callText.font = .preferredFont(forTextStyle: .body)
        callText.adjustsFontForContentSizeCategory = true
        setUp(callText)
        callText.accessibilityTraits = .staticText
        callText.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(callSupport)))
        rows.append(textRow("6. Phone link: expect BB40042", callText))

        // 7. Expect BB40042. Text in a tappable view.
        let privacyText = UILabel()
        privacyText.text = "Privacy policy"
        privacyText.font = .preferredFont(forTextStyle: .body)
        privacyText.adjustsFontForContentSizeCategory = true
        setUp(privacyText)
        let privacyRow = UIView().srcLine()
        fill(privacyRow, with: privacyText)
        privacyText.accessibilityTraits = .staticText
        privacyRow.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(openPrivacy)))
        rows.append(textRow("7. Text in a tappable view: expect BB40042", privacyRow))

        // 8. Expect BB40042. Text and icon in a tappable stack.
        let shippingText = UILabel()
        shippingText.text = "Shipping policy"
        shippingText.font = .preferredFont(forTextStyle: .body)
        shippingText.adjustsFontForContentSizeCategory = true
        setUp(shippingText)
        let shippingIcon = UIImageView(image: UIImage(systemName: "arrow.up.right"))
        shippingIcon.setContentHuggingPriority(.required, for: .horizontal)
        let shippingRow = UIStackView(arrangedSubviews: [shippingText, shippingIcon]).srcLine()
        shippingRow.alignment = .center
        shippingText.accessibilityTraits = .staticText
        shippingRow.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(openShipping)))
        rows.append(textRow("8. Text and icon in a tappable stack: expect BB40042", shippingRow))

        // 9. Expect BB40042. Own label class.
        let careersText = ActionLabel().srcLine()
        careersText.text = "Visit the careers page"
        careersText.font = .preferredFont(forTextStyle: .body)
        careersText.adjustsFontForContentSizeCategory = true
        setUp(careersText)
        careersText.onActivate = { [weak self] in self?.openCareers() }
        careersText.accessibilityTraits = .staticText
        rows.append(textRow("9. Own label class: expect BB40042", careersText))

        // 10. Expect BB40042. Own control.
        let sizeGuide = TextControl("Size guide on our website").srcLine()
        sizeGuide.isAccessibilityElement = true
        sizeGuide.accessibilityLabel = "Size guide on our website"
        sizeGuide.addTarget(self, action: #selector(openSizeGuide), for: .touchUpInside)
        sizeGuide.accessibilityTraits = .staticText
        rows.append(textRow("10. Own control: expect BB40042", sizeGuide))

        // 11. Expect BB40042. Table footer.
        let returnPolicyText = UILabel().srcLine()
        returnPolicyText.text = "Return policy on our website"
        returnPolicyText.font = .preferredFont(forTextStyle: .body)
        returnPolicyText.adjustsFontForContentSizeCategory = true
        setUp(returnPolicyText)
        returnPolicyText.accessibilityTraits = .staticText
        returnPolicyText.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(openReturnPolicy)))
        rows.append(textRow("11. Table footer: expect BB40042", SmallTable(row: "Gray T-shirt", footer: returnPolicyText)))

        // 12. Expect BB40042. Toolbar text.
        let cookieText = UILabel().srcLine()
        cookieText.text = "Cookie policy"
        cookieText.font = .preferredFont(forTextStyle: .body)
        cookieText.adjustsFontForContentSizeCategory = true
        setUp(cookieText)
        cookieText.accessibilityTraits = .staticText
        cookieText.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(openCookies)))
        let cookieBar = UIToolbar()
        cookieBar.items = [UIBarButtonItem(customView: cookieText)]
        rows.append(textRow("12. Toolbar text: expect BB40042", cookieBar))

        return rows
    }

    @objc private func openReturns() { openAddress("https://www.example.com/returns") }
    @objc private func openTerms() { openAddress("https://www.example.com/terms") }
    @objc private func openHelp() { openAddress("https://www.example.com/help") }
    @objc private func openStore() { openAddress("https://www.example.com/store") }
    @objc private func writeToSupport() { openAddress("mailto:support@example.com") }
    @objc private func callSupport() { openAddress("tel:5550100") }
    @objc private func openPrivacy() { openAddress("https://www.example.com/privacy") }
    @objc private func openShipping() { openAddress("https://www.example.com/shipping") }
    @objc private func openCareers() { openAddress("https://www.example.com/careers") }
    @objc private func openSizeGuide() { openAddress("https://www.example.com/sizes") }
    @objc private func openReturnPolicy() { openAddress("https://www.example.com/return-policy") }
    @objc private func openCookies() { openAddress("https://www.example.com/cookies") }

    private func openAddress(_ address: String) {
        guard let url = URL(string: address) else { return }
        UIApplication.shared.open(url)
    }

    private func buttonTextRows() -> [UIView] {
        var rows = [sectionTitle("Text that works as a button")]
        actionStatus.text = "Actions done here: 0"
        actionStatus.font = .preferredFont(forTextStyle: .body)
        actionStatus.adjustsFontForContentSizeCategory = true
        setUp(actionStatus)
        rows.append(actionStatus)

        // 13. Expect BB40043. Text with a tap.
        let addText = UILabel().srcLine()
        addText.text = "Add to cart"
        addText.font = .preferredFont(forTextStyle: .body)
        addText.adjustsFontForContentSizeCategory = true
        setUp(addText)
        addText.accessibilityTraits = .staticText
        addText.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        rows.append(textRow("13. Text with a tap: expect BB40043", addText))

        // 14. Expect BB40043. Text that looks like a button.
        let subscribeText = UILabel().srcLine()
        subscribeText.text = "Subscribe"
        subscribeText.font = .preferredFont(forTextStyle: .body)
        subscribeText.adjustsFontForContentSizeCategory = true
        setUp(subscribeText)
        subscribeText.textAlignment = .center
        subscribeText.textColor = .white
        subscribeText.backgroundColor = UIColor(red: 0, green: 0.28, blue: 0.7, alpha: 1)
        subscribeText.layer.cornerRadius = 8
        subscribeText.layer.masksToBounds = true
        subscribeText.accessibilityTraits = .staticText
        subscribeText.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        rows.append(textRow("14. Text that looks like a button: expect BB40043", subscribeText))

        // 15. Expect BB40043. Blue text.
        let editText = UILabel().srcLine()
        editText.text = "Edit"
        editText.font = .preferredFont(forTextStyle: .body)
        editText.adjustsFontForContentSizeCategory = true
        setUp(editText)
        editText.font = UIFontMetrics(forTextStyle: .title3).scaledFont(for: .boldSystemFont(ofSize: 20))
        editText.textColor = .systemBlue
        editText.accessibilityTraits = .none
        editText.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        rows.append(textRow("15. Blue text: expect BB40043", editText))

        // 16. Expect BB40043. Text that opens a panel on this screen.
        let filtersText = UILabel().srcLine()
        filtersText.text = "Open filters"
        filtersText.font = .preferredFont(forTextStyle: .body)
        filtersText.adjustsFontForContentSizeCategory = true
        setUp(filtersText)
        filtersText.accessibilityTraits = .staticText
        let filtersTap = UITapGestureRecognizer(target: self, action: #selector(actOnScreen))
        filtersText.addGestureRecognizer(filtersTap)
        rows.append(textRow("16. Text that opens a panel on this screen: expect BB40043", filtersText))

        // 17. Expect BB40043. Text with a long press.
        let recordText = UILabel().srcLine()
        recordText.text = "Hold to record"
        recordText.font = .preferredFont(forTextStyle: .body)
        recordText.adjustsFontForContentSizeCategory = true
        setUp(recordText)
        recordText.accessibilityTraits = .staticText
        recordText.addGestureRecognizer(UILongPressGestureRecognizer(target: self, action: #selector(recordOnScreen(_:))))
        rows.append(textRow("17. Text with a long press: expect BB40043", recordText))

        // 18. Expect BB40043. Text in a tappable view.
        let giftText = UILabel()
        giftText.text = "Gift wrap"
        giftText.font = .preferredFont(forTextStyle: .body)
        giftText.adjustsFontForContentSizeCategory = true
        setUp(giftText)
        let giftRow = UIView().srcLine()
        fill(giftRow, with: giftText)
        giftText.accessibilityTraits = .staticText
        giftRow.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        rows.append(textRow("18. Text in a tappable view: expect BB40043", giftRow))

        // 19. Expect BB40043. Text and icon in a tappable stack.
        let sizesText = UILabel()
        sizesText.text = "Show all sizes"
        sizesText.font = .preferredFont(forTextStyle: .body)
        sizesText.adjustsFontForContentSizeCategory = true
        setUp(sizesText)
        let sizesIcon = UIImageView(image: UIImage(systemName: "chevron.down"))
        sizesIcon.setContentHuggingPriority(.required, for: .horizontal)
        let sizesRow = UIStackView(arrangedSubviews: [sizesText, sizesIcon]).srcLine()
        sizesRow.alignment = .center
        sizesText.accessibilityTraits = .staticText
        sizesRow.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        rows.append(textRow("19. Text and icon in a tappable stack: expect BB40043", sizesRow))

        // 20. Expect BB40043. Own label class.
        let planText = ActionLabel().srcLine()
        planText.text = "Monthly plan"
        planText.font = .preferredFont(forTextStyle: .body)
        planText.adjustsFontForContentSizeCategory = true
        setUp(planText)
        planText.onActivate = { [weak self, weak planText] in
            planText?.accessibilityTraits.formSymmetricDifference(.selected)
            self?.actOnScreen()
        }
        planText.accessibilityTraits = .staticText
        rows.append(textRow("20. Own label class: expect BB40043", planText))

        // 21. Expect BB40043. Own control.
        let saveControl = TextControl("Save for later").srcLine()
        saveControl.isAccessibilityElement = true
        saveControl.accessibilityLabel = "Save for later"
        saveControl.addTarget(self, action: #selector(actOnScreen), for: .touchUpInside)
        saveControl.accessibilityTraits = .staticText
        rows.append(textRow("21. Own control: expect BB40043", saveControl))

        // 22. Expect BB40043. Name and value.
        let quantityName = UILabel()
        quantityName.text = "Quantity"
        quantityName.font = .preferredFont(forTextStyle: .body)
        quantityName.adjustsFontForContentSizeCategory = true
        setUp(quantityName)
        let quantityValue = UILabel()
        quantityValue.text = "2"
        quantityValue.font = .preferredFont(forTextStyle: .body)
        quantityValue.adjustsFontForContentSizeCategory = true
        quantityValue.setContentHuggingPriority(.required, for: .horizontal)
        let quantityRow = UIStackView(arrangedSubviews: [quantityName, quantityValue]).srcLine()
        quantityName.accessibilityTraits = .staticText
        quantityRow.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        rows.append(textRow("22. Name and value: expect BB40043", quantityRow))

        // 23. Expect BB40043. Text on a picture.
        let photoText = UILabel().srcLine()
        photoText.text = "Change photo"
        photoText.font = .preferredFont(forTextStyle: .body)
        photoText.adjustsFontForContentSizeCategory = true
        setUp(photoText)
        photoText.textColor = .white
        photoText.textAlignment = .center
        photoText.accessibilityTraits = .staticText
        photoText.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        let photoView = UIView()
        photoView.backgroundColor = UIColor(red: 0.16, green: 0.2, blue: 0.3, alpha: 1)
        fill(photoView, with: photoText)
        rows.append(textRow("23. Text on a picture: expect BB40043", photoView))

        // 24. Expect BB40043. Table header.
        let clearText = UILabel().srcLine()
        clearText.text = "Clear history"
        clearText.font = .preferredFont(forTextStyle: .body)
        clearText.adjustsFontForContentSizeCategory = true
        setUp(clearText)
        clearText.accessibilityTraits = .staticText
        clearText.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        rows.append(textRow("24. Table header: expect BB40043", SmallTable(row: "Blue T-shirt", header: clearText)))

        // 25. Expect BB40043. Text in a table row.
        let removeText = UILabel().srcLine()
        removeText.text = "Remove from list"
        removeText.font = .preferredFont(forTextStyle: .body)
        removeText.adjustsFontForContentSizeCategory = true
        setUp(removeText)
        removeText.accessibilityTraits = .staticText
        removeText.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        rows.append(textRow("25. Text in a table row: expect BB40043", SmallTable(row: removeText)))

        // 26. Expect BB40043. Text in a collection cell.
        let smallText = UILabel().srcLine()
        smallText.text = "Small"
        smallText.font = .preferredFont(forTextStyle: .body)
        smallText.adjustsFontForContentSizeCategory = true
        setUp(smallText)
        smallText.accessibilityTraits = .staticText
        smallText.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(chooseSize(_:))))
        rows.append(textRow("26. Text in a collection cell: expect BB40043", SmallCollection(cell: smallText)))

        // 27. Expect BB40043. Navigation bar text.
        let accountText = UILabel().srcLine()
        accountText.text = "Choose account"
        accountText.font = .preferredFont(forTextStyle: .body)
        accountText.adjustsFontForContentSizeCategory = true
        setUp(accountText)
        accountText.accessibilityTraits = .staticText
        accountText.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        let accountItem = UINavigationItem()
        accountItem.rightBarButtonItem = UIBarButtonItem(customView: accountText)
        let accountBar = UINavigationBar()
        accountBar.items = [accountItem]
        rows.append(textRow("27. Navigation bar text: expect BB40043", accountBar))

        return rows
    }

    @objc private func actOnScreen() {
        actionCount += 1
        let status = "Actions done here: \(actionCount)"
        actionStatus.text = status
        UIAccessibility.post(notification: .announcement, argument: status)
    }

    @objc private func chooseSize(_ tap: UITapGestureRecognizer) {
        tap.view?.accessibilityTraits.formSymmetricDifference(.selected)
        actOnScreen()
    }

    @objc private func recordOnScreen(_ press: UILongPressGestureRecognizer) {
        if press.state == .began { actOnScreen() }
    }

    /// The new rows scroll below the older ones, which stay as they were.
    private func addTextRoleRows(below olderRows: UIView) {
        let rows = UIStackView(arrangedSubviews: linkTextRows() + buttonTextRows())
        rows.axis = .vertical
        rows.spacing = 16
        rows.translatesAutoresizingMaskIntoConstraints = false
        let scrollView = UIScrollView()
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(rows)
        view.addSubview(scrollView)
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: olderRows.bottomAnchor, constant: 16),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            rows.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            rows.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor, constant: -16),
            rows.leadingAnchor.constraint(equalTo: scrollView.frameLayoutGuide.leadingAnchor, constant: 16),
            rows.trailingAnchor.constraint(equalTo: scrollView.frameLayoutGuide.trailingAnchor, constant: -16)
        ])
    }

    private func sectionTitle(_ title: String) -> UIView {
        let titleLabel = UILabel()
        titleLabel.text = title
        titleLabel.font = .preferredFont(forTextStyle: .title2)
        titleLabel.adjustsFontForContentSizeCategory = true
        titleLabel.numberOfLines = 0
        titleLabel.accessibilityTraits = .header
        return titleLabel
    }

    /// A row with a caption that says what to expect, and the sample below it.
    private func textRow(_ caption: String, _ sample: UIView) -> UIView {
        let captionLabel = UILabel()
        captionLabel.text = caption
        captionLabel.font = .preferredFont(forTextStyle: .footnote)
        captionLabel.adjustsFontForContentSizeCategory = true
        captionLabel.numberOfLines = 0
        let row = UIStackView(arrangedSubviews: [captionLabel, sample])
        row.axis = .vertical
        row.spacing = 4
        return row
    }

    private func setUp(_ label: UILabel) {
        label.numberOfLines = 0
        label.isUserInteractionEnabled = true
        label.heightAnchor.constraint(greaterThanOrEqualToConstant: 44).isActive = true
    }

    private func underlined(_ text: String) -> NSAttributedString {
        NSAttributedString(string: text, attributes: [
            .foregroundColor: linkColor,
            .underlineStyle: NSUnderlineStyle.single.rawValue
        ])
    }

    private func fill(_ container: UIView, with label: UILabel) {
        label.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(label)
        NSLayoutConstraint.activate([
            label.topAnchor.constraint(equalTo: container.topAnchor),
            label.bottomAnchor.constraint(equalTo: container.bottomAnchor),
            label.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            label.trailingAnchor.constraint(equalTo: container.trailingAnchor)
        ])
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        buildLayout()
    }

    private func buildLayout() {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 24
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16)
        ])

        // MARK: Custom button — WRONG role
        refreshLabel.text = "Refresh"
        refreshLabel.textColor = .white
        refreshLabel.textAlignment = .center
        refreshLabel.backgroundColor = .systemBlue
        refreshLabel.layer.cornerRadius = 8
        refreshLabel.layer.masksToBounds = true
        refreshLabel.isUserInteractionEnabled = true
        refreshLabel.isAccessibilityElement = true
        // Actively wrong: tells VoiceOver this is definitely NOT
        // interactive, despite the tap gesture right above it.
        refreshLabel.accessibilityTraits = .staticText
        refreshLabel.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(refreshTapped)))
        refreshLabel.srcLine()

        // MARK: Section header — no header, no context at all
        headerLabel.text = nil
        headerLabel.font = .preferredFont(forTextStyle: .headline)
        headerLabel.srcLine()

        // MARK: Custom link — WRONG role
        let linkAttributes: [NSAttributedString.Key: Any] = [
            .foregroundColor: UIColor.systemBlue,
            .underlineStyle: NSUnderlineStyle.single.rawValue
        ]
        linkLabel.attributedText = NSAttributedString(string: "View documentation", attributes: linkAttributes)
        linkLabel.isUserInteractionEnabled = true
        linkLabel.isAccessibilityElement = true
        // Actively wrong: announced as "button" when it's really a link.
        linkLabel.accessibilityTraits = .button
        linkLabel.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(linkTapped)))
        linkLabel.srcLine()

        // MARK: Custom filter chip — no grouping, no role at all
        filterCheckImageView.image = UIImage(systemName: "square")
        filterTextLabel.text = "Wi-Fi Only"
        let filterStack = UIStackView(arrangedSubviews: [filterCheckImageView, filterTextLabel])
        filterStack.axis = .horizontal
        filterStack.spacing = 8
        filterChipView.addSubview(filterStack)
        filterStack.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            filterStack.topAnchor.constraint(equalTo: filterChipView.topAnchor),
            filterStack.bottomAnchor.constraint(equalTo: filterChipView.bottomAnchor),
            filterStack.leadingAnchor.constraint(equalTo: filterChipView.leadingAnchor),
            filterStack.trailingAnchor.constraint(equalTo: filterChipView.trailingAnchor)
        ])
        filterChipView.isUserInteractionEnabled = true
        // isAccessibilityElement left false, no traits — VoiceOver swipes
        // through the checkbox image and text as two separate, unrelated,
        // non-interactive elements. Nothing indicates this can be tapped.
        filterChipView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(filterChipTapped)))
        filterChipView.srcLine()

        // MARK: Custom radio rows — no grouping, no role, no state
        let radioStack = UIStackView()
        radioStack.axis = .vertical
        radioStack.spacing = 12
        for (index, option) in shippingOptions.enumerated() {
            let row = makeShippingRow(title: option, index: index)
            shippingRowViews.append(row)
            radioStack.addArrangedSubview(row)
        }

        // MARK: Custom adjustable dial — WRONG role
        dialView.onValueChanged = { _ in }
        dialView.isAccessibilityElement = true
        dialView.accessibilityLabel = "Brightness"
        // Actively wrong: marked as a simple button, implying one
        // double-tap does something discrete, instead of a continuous
        // control adjusted by swiping up/down. Double-tapping does
        // nothing, which reads as a broken button, not a working dial.
        dialView.accessibilityTraits = .button
        dialView.srcLine()

        // MARK: Decorative icon — WRONG role
        sparkleImageView.isUserInteractionEnabled = true
        sparkleImageView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(sparkleTapped)))
        // Actively wrong: explicitly opted into the accessibility tree
        // AND marked as a button, implying a real discoverable control
        // exists here when there's nothing meaningful behind it.
        sparkleImageView.isAccessibilityElement = true
        sparkleImageView.accessibilityTraits = .button
        sparkleImageView.srcLine()

        [
            refreshLabel,
            headerLabel,
            linkLabel,
            filterChipView,
            radioStack,
            dialView,
            sparkleImageView
        ].forEach { stack.addArrangedSubview($0) }

        refreshLabel.heightAnchor.constraint(equalToConstant: 44).isActive = true
        dialView.widthAnchor.constraint(equalToConstant: 60).isActive = true
        dialView.heightAnchor.constraint(equalToConstant: 60).isActive = true

        addTextRoleRows(below: stack)
    }

    private func makeShippingRow(title: String, index: Int) -> UIView {
        let container = UIView()
        let label = UILabel()
        label.text = title
        let checkmark = UIImageView(image: UIImage(systemName: "checkmark"))
        checkmark.isHidden = index != selectedShippingOption
        let rowStack = UIStackView(arrangedSubviews: [label, UIView(), checkmark])
        rowStack.axis = .horizontal
        container.addSubview(rowStack)
        rowStack.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            rowStack.topAnchor.constraint(equalTo: container.topAnchor),
            rowStack.bottomAnchor.constraint(equalTo: container.bottomAnchor),
            rowStack.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            rowStack.trailingAnchor.constraint(equalTo: container.trailingAnchor)
        ])
        container.isUserInteractionEnabled = true
        container.tag = index
        // Not grouped, no traits — reads as two disconnected, non-
        // interactive elements (label, then an unlabeled checkmark image
        // when present) instead of one selectable row.
        container.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(shippingRowTapped(_:))))
        container.srcLine()
        return container
    }

    @objc private func refreshTapped() { /* refresh action */ }
    @objc private func linkTapped() { /* open URL */ }

    @objc private func filterChipTapped() {
        isWifiOnlyFilterOn.toggle()
        filterCheckImageView.image = UIImage(systemName: isWifiOnlyFilterOn ? "checkmark.square.fill" : "square")
    }

    @objc private func shippingRowTapped(_ gesture: UITapGestureRecognizer) {
        guard let row = gesture.view else { return }
        selectedShippingOption = row.tag
    }

    @objc private func sparkleTapped() { /* hidden easter egg */ }
}

// MARK: - Views for the BB40042 and BB40043 rows

/// A label that runs its own action after a tap or a VoiceOver double tap.
private final class ActionLabel: UILabel {
    var onActivate: (() -> Void)?

    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        onActivate?()
    }

    override func accessibilityActivate() -> Bool {
        onActivate?()
        return true
    }
}

/// A control that an app draws itself, with one text in it.
private final class TextControl: UIControl {
    init(_ text: String) {
        super.init(frame: .zero)
        let textLabel = UILabel()
        textLabel.text = text
        textLabel.font = .preferredFont(forTextStyle: .body)
        textLabel.adjustsFontForContentSizeCategory = true
        textLabel.numberOfLines = 0
        textLabel.translatesAutoresizingMaskIntoConstraints = false
        addSubview(textLabel)
        NSLayoutConstraint.activate([
            heightAnchor.constraint(greaterThanOrEqualToConstant: 44),
            textLabel.topAnchor.constraint(equalTo: topAnchor),
            textLabel.bottomAnchor.constraint(equalTo: bottomAnchor),
            textLabel.leadingAnchor.constraint(equalTo: leadingAnchor),
            textLabel.trailingAnchor.constraint(equalTo: trailingAnchor)
        ])
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
}

/// A table with one row, and a header or footer if it gets one.
private final class SmallTable: UITableView, UITableViewDataSource, UITableViewDelegate {
    private let rowView: UIView
    private let headerView: UIView?
    private let footerView: UIView?

    init(row: UIView, header: UIView? = nil, footer: UIView? = nil) {
        rowView = row
        headerView = header
        footerView = footer
        super.init(frame: .zero, style: .plain)
        dataSource = self
        delegate = self
        isScrollEnabled = false
        sectionHeaderTopPadding = 0
    }

    convenience init(row: String, header: UIView? = nil, footer: UIView? = nil) {
        let plainLabel = UILabel()
        plainLabel.text = row
        plainLabel.font = .preferredFont(forTextStyle: .body)
        plainLabel.adjustsFontForContentSizeCategory = true
        plainLabel.numberOfLines = 0
        plainLabel.heightAnchor.constraint(greaterThanOrEqualToConstant: 44).isActive = true
        self.init(row: plainLabel, header: header, footer: footer)
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    override var contentSize: CGSize { didSet { invalidateIntrinsicContentSize() } }
    override var intrinsicContentSize: CGSize { CGSize(width: UIView.noIntrinsicMetric, height: max(contentSize.height, 44)) }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { 1 }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell()
        cell.selectionStyle = .none
        place(rowView, in: cell.contentView)
        return cell
    }

    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? { wrap(headerView) }
    func tableView(_ tableView: UITableView, viewForFooterInSection section: Int) -> UIView? { wrap(footerView) }
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat { headerView == nil ? 0 : UITableView.automaticDimension }
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat { footerView == nil ? 0 : UITableView.automaticDimension }

    private func wrap(_ content: UIView?) -> UIView? {
        guard let content else { return nil }
        let container = UIView()
        place(content, in: container)
        return container
    }

    private func place(_ content: UIView, in container: UIView) {
        content.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(content)
        NSLayoutConstraint.activate([
            content.topAnchor.constraint(equalTo: container.topAnchor),
            content.bottomAnchor.constraint(equalTo: container.bottomAnchor),
            content.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            content.trailingAnchor.constraint(equalTo: container.trailingAnchor)
        ])
    }
}

/// A collection with one cell.
private final class SmallCollection: UICollectionView, UICollectionViewDataSource {
    private let cellContent: UIView

    init(cell: UIView) {
        cellContent = cell
        let layout = UICollectionViewFlowLayout()
        layout.itemSize = CGSize(width: 160, height: 60)
        super.init(frame: .zero, collectionViewLayout: layout)
        register(UICollectionViewCell.self, forCellWithReuseIdentifier: "size")
        dataSource = self
        isScrollEnabled = false
        heightAnchor.constraint(equalToConstant: 60).isActive = true
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int { 1 }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "size", for: indexPath)
        cellContent.frame = cell.contentView.bounds
        cellContent.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        cell.contentView.addSubview(cellContent)
        return cell
    }
}
