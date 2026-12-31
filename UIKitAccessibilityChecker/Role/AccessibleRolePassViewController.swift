import UIKit

/// UIKit equivalent of AccessibleRolePass: every custom control gets the
/// correct `accessibilityTraits` for how it behaves — .button, .link,
/// .header, .selected, .adjustable — instead of relying on whatever
/// UIKit assumes by default.
final class AccessibleRolePassViewController: UIViewController {

    private let refreshLabel = UILabel()
    private let headerLabel = UILabel()
    private let linkLabel = UILabel()
    private let filterChipView = UIView()
    private let filterCheckImageView = UIImageView()
    private let filterTextLabel = UILabel()
    private var shippingRowViews: [UIView] = []
    private let dialView = DialControl()
    private let sparkleImageView = UIImageView(image: UIImage(systemName: "sparkle"))

    private var isWifiOnlyFilterOn = false
    private var selectedShippingOption = 0
    private let shippingOptions = ["Standard (5-7 days)", "Express (2-3 days)", "Overnight"]

    // MARK: - BB40042 and BB40043
    //
    // BB40042 and BB40043: text that works as a link or a button, with its role.
    //
    // Rows 1 to 12 open a web page, Mail, or Phone, and have the link role.
    // Rows 13 to 27 do something on this screen, and have the button role.
    // Rows 28 to 34 are correct code that only looks like the problem.
    // No row must get BB40042 or BB40043.

    private let actionStatus = UILabel()
    private var actionCount = 0
    private let linkColor = UIColor { $0.userInterfaceStyle == .dark
        ? UIColor(red: 0.55, green: 0.75, blue: 1, alpha: 1)
        : UIColor(red: 0, green: 0.28, blue: 0.7, alpha: 1)
    }
    private let receiptSwitch = UISwitch()
    private let copyMenu = CopyMenu()

    private func linkTextRows() -> [UIView] {
        var rows = [sectionTitle("Text that works as a link")]

        // 1. Expect no result. Web address.
        let returnsAddress = UILabel().srcLine()
        returnsAddress.text = "www.example.com/returns"
        returnsAddress.font = .preferredFont(forTextStyle: .body)
        returnsAddress.adjustsFontForContentSizeCategory = true
        setUp(returnsAddress)
        returnsAddress.accessibilityTraits = .link
        returnsAddress.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(openReturns)))
        rows.append(textRow("1. Web address: expect no result", returnsAddress))

        // 2. Expect no result. Underlined text.
        let termsText = UILabel().srcLine()
        termsText.attributedText = underlined("Terms of use")
        termsText.font = .preferredFont(forTextStyle: .body)
        termsText.adjustsFontForContentSizeCategory = true
        setUp(termsText)
        termsText.accessibilityTraits.insert(.link)
        termsText.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(openTerms)))
        rows.append(textRow("2. Underlined text: expect no result", termsText))

        // 3. Expect no result. Plain text.
        let helpText = UILabel().srcLine()
        helpText.text = "Visit the help center"
        helpText.font = .preferredFont(forTextStyle: .body)
        helpText.adjustsFontForContentSizeCategory = true
        setUp(helpText)
        helpText.accessibilityTraits = [.staticText, .link]
        let helpTap = UITapGestureRecognizer(target: self, action: #selector(openHelp))
        helpText.addGestureRecognizer(helpTap)
        rows.append(textRow("3. Plain text: expect no result", helpText))

        // 4. Expect no result. Heading that opens a page.
        let storeHeading = UILabel().srcLine()
        storeHeading.text = "Visit our new store"
        storeHeading.font = .preferredFont(forTextStyle: .headline)
        storeHeading.adjustsFontForContentSizeCategory = true
        setUp(storeHeading)
        storeHeading.accessibilityTraits = [.header, .link]
        storeHeading.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(openStore)))
        rows.append(textRow("4. Heading that opens a page: expect no result", storeHeading))

        // 5. Expect no result. Email link.
        let emailText = UILabel().srcLine()
        emailText.attributedText = underlined("Email the support team")
        emailText.font = .preferredFont(forTextStyle: .body)
        emailText.adjustsFontForContentSizeCategory = true
        setUp(emailText)
        emailText.accessibilityTraits = .link
        emailText.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(writeToSupport)))
        rows.append(textRow("5. Email link: expect no result", emailText))

        // 6. Expect no result. Phone link.
        let callText = UILabel().srcLine()
        callText.attributedText = underlined("Call the support team")
        callText.font = .preferredFont(forTextStyle: .body)
        callText.adjustsFontForContentSizeCategory = true
        setUp(callText)
        callText.accessibilityTraits = .link
        callText.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(callSupport)))
        rows.append(textRow("6. Phone link: expect no result", callText))

        // 7. Expect no result. Text in a tappable view.
        let privacyText = UILabel()
        privacyText.text = "Privacy policy"
        privacyText.font = .preferredFont(forTextStyle: .body)
        privacyText.adjustsFontForContentSizeCategory = true
        setUp(privacyText)
        let privacyRow = UIView().srcLine()
        fill(privacyRow, with: privacyText)
        privacyRow.isAccessibilityElement = true
        privacyRow.accessibilityLabel = privacyText.text
        privacyRow.accessibilityTraits = .link
        privacyRow.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(openPrivacy)))
        rows.append(textRow("7. Text in a tappable view: expect no result", privacyRow))

        // 8. Expect no result. Text and icon in a tappable stack.
        let shippingText = UILabel()
        shippingText.text = "Shipping policy"
        shippingText.font = .preferredFont(forTextStyle: .body)
        shippingText.adjustsFontForContentSizeCategory = true
        setUp(shippingText)
        let shippingIcon = UIImageView(image: UIImage(systemName: "arrow.up.right"))
        shippingIcon.setContentHuggingPriority(.required, for: .horizontal)
        let shippingRow = UIStackView(arrangedSubviews: [shippingText, shippingIcon]).srcLine()
        shippingRow.alignment = .center
        shippingRow.isAccessibilityElement = true
        shippingRow.accessibilityLabel = shippingText.text
        shippingRow.accessibilityTraits = .link
        shippingRow.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(openShipping)))
        rows.append(textRow("8. Text and icon in a tappable stack: expect no result", shippingRow))

        // 9. Expect no result. Own label class.
        let careersText = ActionLabel().srcLine()
        careersText.text = "Visit the careers page"
        careersText.font = .preferredFont(forTextStyle: .body)
        careersText.adjustsFontForContentSizeCategory = true
        setUp(careersText)
        careersText.onActivate = { [weak self] in self?.openCareers() }
        careersText.accessibilityTraits = .link
        rows.append(textRow("9. Own label class: expect no result", careersText))

        // 10. Expect no result. Own control.
        let sizeGuide = TextControl("Size guide on our website").srcLine()
        sizeGuide.isAccessibilityElement = true
        sizeGuide.accessibilityLabel = "Size guide on our website"
        sizeGuide.addTarget(self, action: #selector(openSizeGuide), for: .touchUpInside)
        sizeGuide.accessibilityTraits = .link
        rows.append(textRow("10. Own control: expect no result", sizeGuide))

        // 11. Expect no result. Table footer.
        let returnPolicyText = UILabel().srcLine()
        returnPolicyText.text = "Return policy on our website"
        returnPolicyText.font = .preferredFont(forTextStyle: .body)
        returnPolicyText.adjustsFontForContentSizeCategory = true
        setUp(returnPolicyText)
        returnPolicyText.accessibilityTraits = .link
        returnPolicyText.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(openReturnPolicy)))
        rows.append(textRow("11. Table footer: expect no result", SmallTable(row: "Gray T-shirt", footer: returnPolicyText)))

        // 12. Expect no result. Toolbar text.
        let cookieText = UILabel().srcLine()
        cookieText.text = "Cookie policy"
        cookieText.font = .preferredFont(forTextStyle: .body)
        cookieText.adjustsFontForContentSizeCategory = true
        setUp(cookieText)
        cookieText.accessibilityTraits = .link
        cookieText.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(openCookies)))
        let cookieBar = UIToolbar()
        cookieBar.items = [UIBarButtonItem(customView: cookieText)]
        rows.append(textRow("12. Toolbar text: expect no result", cookieBar))

        return rows
    }

    private func lookalikeAddressRows() -> [UIView] {
        var rows = [sectionTitle("Correct code that looks like the problem")]

        // 28. Expect no result. Text view with a real link.
        let policyText = NSMutableAttributedString(string: "Read the privacy policy", attributes: [.font: UIFont.preferredFont(forTextStyle: .body), .foregroundColor: UIColor.label])
        policyText.addAttribute(.link, value: "https://www.example.com/privacy", range: NSRange(location: 9, length: 14))
        let policyView = UITextView().srcLine()
        policyView.attributedText = policyText
        policyView.linkTextAttributes = [.foregroundColor: linkColor, .underlineStyle: NSUnderlineStyle.single.rawValue]
        policyView.isEditable = false
        policyView.isScrollEnabled = false
        rows.append(textRow("28. Text view with a real link: expect no result", policyView))

        // 29. Expect no result. Web address without an action.
        let receiptText = UILabel().srcLine()
        receiptText.text = "Receipts come from www.example.com."
        receiptText.font = .preferredFont(forTextStyle: .body)
        receiptText.adjustsFontForContentSizeCategory = true
        setUp(receiptText)
        rows.append(textRow("29. Web address without an action: expect no result", receiptText))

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

        // 13. Expect no result. Text with a tap.
        let addText = UILabel().srcLine()
        addText.text = "Add to cart"
        addText.font = .preferredFont(forTextStyle: .body)
        addText.adjustsFontForContentSizeCategory = true
        setUp(addText)
        addText.accessibilityTraits = .button
        addText.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        rows.append(textRow("13. Text with a tap: expect no result", addText))

        // 14. Expect no result. Text that looks like a button.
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
        subscribeText.accessibilityTraits.insert(.button)
        subscribeText.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        rows.append(textRow("14. Text that looks like a button: expect no result", subscribeText))

        // 15. Expect no result. Blue text.
        let editText = UILabel().srcLine()
        editText.text = "Edit"
        editText.font = .preferredFont(forTextStyle: .body)
        editText.adjustsFontForContentSizeCategory = true
        setUp(editText)
        editText.font = UIFontMetrics(forTextStyle: .title3).scaledFont(for: .boldSystemFont(ofSize: 20))
        editText.textColor = .systemBlue
        editText.accessibilityTraits = [.staticText, .button]
        editText.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        rows.append(textRow("15. Blue text: expect no result", editText))

        // 16. Expect no result. Text that opens a panel on this screen.
        let filtersText = UILabel().srcLine()
        filtersText.text = "Open filters"
        filtersText.font = .preferredFont(forTextStyle: .body)
        filtersText.adjustsFontForContentSizeCategory = true
        setUp(filtersText)
        filtersText.accessibilityTraits = .button
        filtersText.accessibilityValue = "Closed"
        let filtersTap = UITapGestureRecognizer(target: self, action: #selector(actOnScreen))
        filtersText.addGestureRecognizer(filtersTap)
        rows.append(textRow("16. Text that opens a panel on this screen: expect no result", filtersText))

        // 17. Expect no result. Text with a long press.
        let recordText = UILabel().srcLine()
        recordText.text = "Hold to record"
        recordText.font = .preferredFont(forTextStyle: .body)
        recordText.adjustsFontForContentSizeCategory = true
        setUp(recordText)
        recordText.accessibilityTraits = .button
        recordText.addGestureRecognizer(UILongPressGestureRecognizer(target: self, action: #selector(recordOnScreen(_:))))
        rows.append(textRow("17. Text with a long press: expect no result", recordText))

        // 18. Expect no result. Text in a tappable view.
        let giftText = UILabel()
        giftText.text = "Gift wrap"
        giftText.font = .preferredFont(forTextStyle: .body)
        giftText.adjustsFontForContentSizeCategory = true
        setUp(giftText)
        let giftRow = UIView().srcLine()
        fill(giftRow, with: giftText)
        giftRow.isAccessibilityElement = true
        giftRow.accessibilityLabel = giftText.text
        giftRow.accessibilityTraits = .button
        giftRow.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        rows.append(textRow("18. Text in a tappable view: expect no result", giftRow))

        // 19. Expect no result. Text and icon in a tappable stack.
        let sizesText = UILabel()
        sizesText.text = "Show all sizes"
        sizesText.font = .preferredFont(forTextStyle: .body)
        sizesText.adjustsFontForContentSizeCategory = true
        setUp(sizesText)
        let sizesIcon = UIImageView(image: UIImage(systemName: "chevron.down"))
        sizesIcon.setContentHuggingPriority(.required, for: .horizontal)
        let sizesRow = UIStackView(arrangedSubviews: [sizesText, sizesIcon]).srcLine()
        sizesRow.alignment = .center
        sizesRow.isAccessibilityElement = true
        sizesRow.accessibilityLabel = sizesText.text
        sizesRow.accessibilityTraits = .button
        sizesRow.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        rows.append(textRow("19. Text and icon in a tappable stack: expect no result", sizesRow))

        // 20. Expect no result. Own label class.
        let planText = ActionLabel().srcLine()
        planText.text = "Monthly plan"
        planText.font = .preferredFont(forTextStyle: .body)
        planText.adjustsFontForContentSizeCategory = true
        setUp(planText)
        planText.onActivate = { [weak self, weak planText] in
            planText?.accessibilityTraits.formSymmetricDifference(.selected)
            self?.actOnScreen()
        }
        planText.accessibilityTraits = [.button, .selected]
        rows.append(textRow("20. Own label class: expect no result", planText))

        // 21. Expect no result. Own control.
        let saveControl = TextControl("Save for later").srcLine()
        saveControl.isAccessibilityElement = true
        saveControl.accessibilityLabel = "Save for later"
        saveControl.addTarget(self, action: #selector(actOnScreen), for: .touchUpInside)
        saveControl.accessibilityTraits = .button
        rows.append(textRow("21. Own control: expect no result", saveControl))

        // 22. Expect no result. Name and value.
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
        quantityRow.isAccessibilityElement = true
        quantityRow.accessibilityLabel = quantityName.text
        quantityRow.accessibilityValue = quantityValue.text
        quantityRow.accessibilityTraits = .button
        quantityRow.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        rows.append(textRow("22. Name and value: expect no result", quantityRow))

        // 23. Expect no result. Text on a picture.
        let photoText = UILabel().srcLine()
        photoText.text = "Change photo"
        photoText.font = .preferredFont(forTextStyle: .body)
        photoText.adjustsFontForContentSizeCategory = true
        setUp(photoText)
        photoText.textColor = .white
        photoText.textAlignment = .center
        photoText.accessibilityTraits = .button
        photoText.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        let photoView = UIView()
        photoView.backgroundColor = UIColor(red: 0.16, green: 0.2, blue: 0.3, alpha: 1)
        fill(photoView, with: photoText)
        rows.append(textRow("23. Text on a picture: expect no result", photoView))

        // 24. Expect no result. Table header.
        let clearText = UILabel().srcLine()
        clearText.text = "Clear history"
        clearText.font = .preferredFont(forTextStyle: .body)
        clearText.adjustsFontForContentSizeCategory = true
        setUp(clearText)
        clearText.accessibilityTraits = [.header, .button]
        clearText.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        rows.append(textRow("24. Table header: expect no result", SmallTable(row: "Blue T-shirt", header: clearText)))

        // 25. Expect no result. Text in a table row.
        let removeText = UILabel().srcLine()
        removeText.text = "Remove from list"
        removeText.font = .preferredFont(forTextStyle: .body)
        removeText.adjustsFontForContentSizeCategory = true
        setUp(removeText)
        removeText.accessibilityTraits = .button
        removeText.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        rows.append(textRow("25. Text in a table row: expect no result", SmallTable(row: removeText)))

        // 26. Expect no result. Text in a collection cell.
        let smallText = UILabel().srcLine()
        smallText.text = "Small"
        smallText.font = .preferredFont(forTextStyle: .body)
        smallText.adjustsFontForContentSizeCategory = true
        setUp(smallText)
        smallText.accessibilityTraits = [.button, .selected]
        smallText.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(chooseSize(_:))))
        rows.append(textRow("26. Text in a collection cell: expect no result", SmallCollection(cell: smallText)))

        // 27. Expect no result. Navigation bar text.
        let accountText = UILabel().srcLine()
        accountText.text = "Choose account"
        accountText.font = .preferredFont(forTextStyle: .body)
        accountText.adjustsFontForContentSizeCategory = true
        setUp(accountText)
        accountText.accessibilityTraits = .button
        accountText.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        let accountItem = UINavigationItem()
        accountItem.rightBarButtonItem = UIBarButtonItem(customView: accountText)
        let accountBar = UINavigationBar()
        accountBar.items = [accountItem]
        rows.append(textRow("27. Navigation bar text: expect no result", accountBar))

        return rows
    }

    private func lookalikeRows() -> [UIView] {
        var rows: [UIView] = []

        // 30. Expect no result. Real button.
        let wishButton = UIButton(type: .system).srcLine()
        wishButton.setTitle("Add to wish list", for: .normal)
        wishButton.setTitleColor(linkColor, for: .normal)
        wishButton.titleLabel?.font = .preferredFont(forTextStyle: .body)
        wishButton.titleLabel?.adjustsFontForContentSizeCategory = true
        wishButton.addTarget(self, action: #selector(actOnScreen), for: .touchUpInside)
        rows.append(textRow("30. Real button: expect no result", wishButton))

        // 31. Expect no result. Message with a swipe and a VoiceOver action.
        let messageText = UILabel().srcLine()
        messageText.text = "Message from Mia"
        messageText.font = .preferredFont(forTextStyle: .body)
        messageText.adjustsFontForContentSizeCategory = true
        setUp(messageText)
        let messageSwipe = UISwipeGestureRecognizer(target: self, action: #selector(actOnScreen))
        messageSwipe.direction = .left
        messageText.addGestureRecognizer(messageSwipe)
        messageText.accessibilityCustomActions = [UIAccessibilityCustomAction(name: "Delete") { [weak self] _ in
            self?.actOnScreen()
            return true
        }]
        rows.append(textRow("31. Message with a swipe and a VoiceOver action: expect no result", messageText))

        // 32. Expect no result. Form where a tap closes the keyboard.
        let noteText = UILabel()
        noteText.text = "Delivery note"
        noteText.font = .preferredFont(forTextStyle: .body)
        noteText.adjustsFontForContentSizeCategory = true
        setUp(noteText)
        let noteField = UITextField()
        noteField.borderStyle = .roundedRect
        noteField.font = .preferredFont(forTextStyle: .body)
        noteField.adjustsFontForContentSizeCategory = true
        noteField.accessibilityLabel = "Delivery note"
        let noteForm = UIStackView(arrangedSubviews: [noteText, noteField]).srcLine()
        noteForm.axis = .vertical
        noteForm.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(closeKeyboard)))
        rows.append(textRow("32. Form where a tap closes the keyboard: expect no result", noteForm))

        // 33. Expect no result. Hidden text next to a real switch.
        // A tap on the text also turns the switch on. VoiceOver reads only the switch.
        let receiptLabel = UILabel()
        receiptLabel.text = "Gift receipt"
        receiptLabel.font = .preferredFont(forTextStyle: .body)
        receiptLabel.adjustsFontForContentSizeCategory = true
        setUp(receiptLabel)
        receiptLabel.isAccessibilityElement = false
        receiptLabel.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(flipReceiptSwitch)))
        receiptSwitch.accessibilityLabel = "Gift receipt"
        receiptSwitch.srcLine()
        let receiptRow = UIStackView(arrangedSubviews: [receiptLabel, receiptSwitch])
        receiptRow.alignment = .center
        receiptRow.spacing = 8
        rows.append(textRow("33. Hidden text next to a real switch: expect no result", receiptRow))

        // 34. Expect no result. Text with a context menu.
        let orderText = UILabel().srcLine()
        orderText.text = "Order number 4821"
        orderText.font = .preferredFont(forTextStyle: .body)
        orderText.adjustsFontForContentSizeCategory = true
        setUp(orderText)
        orderText.addInteraction(UIContextMenuInteraction(delegate: copyMenu))
        rows.append(textRow("34. Text with a context menu: expect no result", orderText))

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

    @objc private func closeKeyboard() { view.endEditing(true) }

    @objc private func flipReceiptSwitch() { receiptSwitch.setOn(!receiptSwitch.isOn, animated: true) }

    /// The new rows scroll below the older ones, which stay as they were.
    private func addTextRoleRows(below olderRows: UIView) {
        let rows = UIStackView(arrangedSubviews: linkTextRows() + buttonTextRows() + lookalikeAddressRows() + lookalikeRows())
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
        title = "Accessible Roles (Pass)"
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

        // MARK: Custom button
        refreshLabel.text = "Refresh"
        refreshLabel.textColor = .white
        refreshLabel.textAlignment = .center
        refreshLabel.backgroundColor = .systemBlue
        refreshLabel.layer.cornerRadius = 8
        refreshLabel.layer.masksToBounds = true
        refreshLabel.isUserInteractionEnabled = true
        refreshLabel.isAccessibilityElement = true
        // Correct role: VoiceOver announces "Refresh, button".
        refreshLabel.accessibilityTraits = .button
        refreshLabel.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(refreshTapped)))
        refreshLabel.srcLine()

        // MARK: Section header
        headerLabel.text = "Connectivity"
        headerLabel.font = .preferredFont(forTextStyle: .headline)
        // Correct role: rotor-navigable as a heading.
        headerLabel.accessibilityTraits = .header
        headerLabel.srcLine()

        // MARK: Custom link
        let linkAttributes: [NSAttributedString.Key: Any] = [
            .foregroundColor: UIColor.systemBlue,
            .underlineStyle: NSUnderlineStyle.single.rawValue
        ]
        linkLabel.attributedText = NSAttributedString(string: "View documentation", attributes: linkAttributes)
        linkLabel.isUserInteractionEnabled = true
        linkLabel.isAccessibilityElement = true
        // Correct role: VoiceOver announces "View documentation, link".
        linkLabel.accessibilityTraits = .link
        linkLabel.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(linkTapped)))
        linkLabel.srcLine()

        // MARK: Custom filter chip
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
        filterChipView.isAccessibilityElement = true // combines children into one element
        updateFilterChipAccessibility()
        filterChipView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(filterChipTapped)))
        filterChipView.srcLine()

        // MARK: Custom radio-style rows
        let radioStack = UIStackView()
        radioStack.axis = .vertical
        radioStack.spacing = 12
        for (index, option) in shippingOptions.enumerated() {
            let row = makeShippingRow(title: option, index: index)
            shippingRowViews.append(row)
            radioStack.addArrangedSubview(row)
        }
        updateShippingRowsAccessibility()

        // MARK: Custom adjustable dial
        dialView.onValueChanged = { [weak self] _ in self?.updateDialAccessibility() }
        dialView.isAccessibilityElement = true
        dialView.accessibilityLabel = "Brightness"
        // Correct role: adjustable, with increment/decrement handled by
        // DialControl's overrides below.
        dialView.accessibilityTraits = .adjustable
        dialView.srcLine()
        updateDialAccessibility()

        // MARK: Decorative icon — correctly excluded from accessibility
        sparkleImageView.isUserInteractionEnabled = true
        sparkleImageView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(sparkleTapped)))
        // Correct role: nothing essential here, so it's removed from the
        // accessibility tree entirely (UIImageView defaults to NOT being
        // an accessibility element, so leaving isAccessibilityElement
        // false here is the deliberate, correct choice).
        sparkleImageView.isAccessibilityElement = false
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
        checkmark.tag = 100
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
        container.isAccessibilityElement = true // combines label + checkmark into one element
        container.tag = index
        container.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(shippingRowTapped(_:))))
        container.srcLine()
        return container
    }

    private func updateFilterChipAccessibility() {
        filterCheckImageView.image = UIImage(systemName: isWifiOnlyFilterOn ? "checkmark.square.fill" : "square")
        // Correct role: button trait so VoiceOver knows it's actionable,
        // PLUS .selected reflecting current state.
        filterChipView.accessibilityTraits = isWifiOnlyFilterOn ? [.button, .selected] : .button
        filterChipView.accessibilityLabel = "Wi-Fi Only"
        filterChipView.accessibilityValue = isWifiOnlyFilterOn ? "On" : "Off"
    }

    private func updateShippingRowsAccessibility() {
        for (index, row) in shippingRowViews.enumerated() {
            let isSelected = index == selectedShippingOption
            row.accessibilityLabel = shippingOptions[index]
            // Correct role: every row is a button, and .selected marks
            // exactly one as the current choice.
            row.accessibilityTraits = isSelected ? [.button, .selected] : .button
            if let checkmark = row.viewWithTag(100) {
                checkmark.isHidden = !isSelected
            }
        }
    }

    private func updateDialAccessibility() {
        dialView.accessibilityValue = "\(Int(dialView.value * 100)) percent"
    }

    @objc private func refreshTapped() { /* refresh action */ }
    @objc private func linkTapped() { /* open URL */ }

    @objc private func filterChipTapped() {
        isWifiOnlyFilterOn.toggle()
        updateFilterChipAccessibility()
    }

    @objc private func shippingRowTapped(_ gesture: UITapGestureRecognizer) {
        guard let row = gesture.view else { return }
        selectedShippingOption = row.tag
        updateShippingRowsAccessibility()
    }

    @objc private func sparkleTapped() { /* hidden easter egg, not core functionality */ }
}

/// A hand-built adjustable dial. Overriding accessibilityIncrement/
/// accessibilityDecrement is what makes the `.adjustable` trait actually
/// functional under VoiceOver — without these overrides, the trait alone
/// does nothing.
final class DialControl: UIView {

    private(set) var value: Double = 0.5
    var onValueChanged: ((Double) -> Void)?

    override init(frame: CGRect) {
        super.init(frame: frame)
        let pan = UIPanGestureRecognizer(target: self, action: #selector(handlePan(_:)))
        addGestureRecognizer(pan)
        backgroundColor = .clear
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    @objc private func handlePan(_ gesture: UIPanGestureRecognizer) {
        let location = gesture.location(in: self)
        value = min(max(location.x / bounds.width, 0), 1)
        onValueChanged?(value)
        setNeedsDisplay()
    }

    override func accessibilityIncrement() {
        value = min(value + 0.1, 1)
        onValueChanged?(value)
    }

    override func accessibilityDecrement() {
        value = max(value - 0.1, 0)
        onValueChanged?(value)
    }

    override func draw(_ rect: CGRect) {
        let path = UIBezierPath(ovalIn: rect.insetBy(dx: 3, dy: 3))
        UIColor.systemGray4.setStroke()
        path.lineWidth = 6
        path.stroke()
    }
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

/// Offers "Copy" after a long press.
private final class CopyMenu: NSObject, UIContextMenuInteractionDelegate {
    func contextMenuInteraction(_ interaction: UIContextMenuInteraction, configurationForMenuAtLocation location: CGPoint) -> UIContextMenuConfiguration? {
        UIContextMenuConfiguration(actionProvider: { _ in
            UIMenu(children: [UIAction(title: "Copy") { _ in UIPasteboard.general.string = "4821" }])
        })
    }
}
