import UIKit

/// Partial tier: every native control is replaced with a hand-drawn visual
/// clone. Each gets SOME accessibility wiring (a label, a button trait),
/// but the piece that required manually re-deriving what the native
/// control gave for free — a live value, a selected state, an adjustable
/// action — is missing or stale.
final class AccessibleNativeRolePartialViewController: UIViewController {

    private let switchClone = SwitchClone().srcLine()
    private let sliderClone = SliderClone().srcLine()
    private let stepperMinusButton = UIButton(type: .system).srcLine()
    private let stepperPlusButton = UIButton(type: .system).srcLine()
    private let stepperCountLabel = UILabel()
    private let segmentStack = UIStackView()
    private let checkboxClone = CheckboxClone().srcLine()

    private var quantity = 1 {
        didSet { stepperCountLabel.text = "\(quantity)" }
    }
    private var selectedColorIndex = 2
    private let colorOptions = ["Red", "Green", "Blue"]
    private var segmentButtons: [UIButton] = []

    // MARK: - BB40281 and BB40282
    //
    // BB40281: an interactive element tells VoiceOver the wrong role.
    // BB40282: an interactive element has no role.
    //
    // Rows 1 to 23 have a role that doesn't match what they do, such as a
    // slider with the button role.
    // Rows 24 to 46 have a name, but no role that says that people can use them.
    // The code also gives a hint, a state, or a part of the role, but that
    // doesn't tell VoiceOver what the element is.

    private let actionStatus = UILabel()
    private var actionCount = 0
    private let linkColor = UIColor { $0.userInterfaceStyle == .dark
        ? UIColor(red: 0.55, green: 0.75, blue: 1, alpha: 1)
        : UIColor(red: 0, green: 0.28, blue: 0.7, alpha: 1)
    }
    private var signedInName: String?

    private func wrongRoleRows() -> [UIView] {
        var rows = [roleTitle("Elements with the wrong role")]
        actionStatus.text = "Actions done here: 0"
        actionStatus.font = .preferredFont(forTextStyle: .body)
        actionStatus.adjustsFontForContentSizeCategory = true
        rows.append(actionStatus)

        // 1. Expect BB40281. Text link with the button role.
        let guideText = UILabel().srcLine()
        guideText.attributedText = underlined("Read the shipping guide")
        guideText.adjustsFontForContentSizeCategory = true
        guideText.numberOfLines = 0
        makeTappable(guideText)
        guideText.accessibilityTraits = .button
        guideText.accessibilityHint = "Opens in Safari"
        guideText.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(openGuide)))
        rows.append(roleRow("1. Text link with the button role: expect BB40281", guideText))

        // 2. Expect BB40281. Image link with the button role.
        let storeLogo = UIImageView(image: UIImage(systemName: "storefront")).srcLine()
        storeLogo.isAccessibilityElement = true
        storeLogo.accessibilityLabel = "Example Store website"
        makeTappable(storeLogo)
        storeLogo.accessibilityTraits = .link
        // This line replaces the right role.
        storeLogo.accessibilityTraits = .button
        storeLogo.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(openStore)))
        rows.append(roleRow("2. Image link with the button role: expect BB40281", storeLogo))

        // 3. Expect BB40281. Card that opens a web page, with the button role.
        let lisbonCard = card("Lisbon travel guide", "12 pages", symbol: "book").srcLine()
        lisbonCard.isAccessibilityElement = true
        lisbonCard.accessibilityLabel = "Lisbon travel guide, 12 pages"
        lisbonCard.accessibilityTraits = .button
        lisbonCard.accessibilityHint = "Opens in Safari"
        lisbonCard.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(openLisbon)))
        rows.append(roleRow("3. Card that opens a web page, with the button role: expect BB40281", lisbonCard))

        // 4. Expect BB40281. Drawn slider with the button role.
        let bassSlider = DrawnSlider("Bass level").srcLine()
        // The class can change the value, but VoiceOver offers that only for the adjustable role.
        bassSlider.accessibilityTraits = .button
        rows.append(roleRow("4. Drawn slider with the button role: expect BB40281", bassSlider))

        // 5. Expect BB40281. Star rating with the button role.
        let hotelRating = StarRating("Hotel rating").srcLine()
        hotelRating.accessibilityTraits = .adjustable
        // This line replaces the right role.
        hotelRating.accessibilityTraits = .button
        rows.append(roleRow("5. Star rating with the button role: expect BB40281", hotelRating))

        // 6. Expect BB40281. Drawn stepper with the button role.
        let guestStepper = DrawnStepper("Number of guests").srcLine()
        // Nobody is signed in, so the role is wrong.
        if signedInName != nil {
            guestStepper.accessibilityTraits = .adjustable
        } else {
            guestStepper.accessibilityTraits = .button
        }
        rows.append(roleRow("6. Drawn stepper with the button role: expect BB40281", guestStepper))

        // 7. Expect BB40281. Drawn page dots with the button role.
        let photoDots = PageDots("Photo").srcLine()
        photoDots.accessibilityTraits = .button
        photoDots.accessibilityHint = "Swipe up or down to change the photo"
        rows.append(roleRow("7. Drawn page dots with the button role: expect BB40281", photoDots))

        // 8. Expect BB40281. Drawn switch with the link role.
        let darkSwitch = DrawnSwitch("Dark mode").srcLine()
        darkSwitch.accessibilityTraits = .link
        darkSwitch.accessibilityHint = "Changes the colors of the app"
        rows.append(roleRow("8. Drawn switch with the link role: expect BB40281", darkSwitch))

        // 9. Expect BB40281. Drawn checkbox with the link role.
        let giftCheckbox = DrawnCheckbox("Gift wrap", isOn: true).srcLine()
        giftCheckbox.accessibilityTraits = [.link, .selected]
        rows.append(roleRow("9. Drawn checkbox with the link role: expect BB40281", giftCheckbox))

        // 10. Expect BB40281. Drawn radio button with the link role.
        let expressRadio = DrawnRadioButton("Express delivery").srcLine()
        expressRadio.accessibilityTraits = .button
        // This line replaces the right role.
        expressRadio.accessibilityTraits = .link
        rows.append(roleRow("10. Drawn radio button with the link role: expect BB40281", expressRadio))

        // 11. Expect BB40281. Own control with the link role.
        let favoriteControl = IconControl("Favorite", symbol: "heart").srcLine()
        favoriteControl.accessibilityTraits = .link
        favoriteControl.accessibilityHint = "Adds this item to your favorites"
        favoriteControl.addTarget(self, action: #selector(actOnScreen), for: .touchUpInside)
        rows.append(roleRow("11. Own control with the link role: expect BB40281", favoriteControl))

        // 12. Expect BB40281. Search icon with the search field role.
        let searchIcon = UIImageView(image: UIImage(systemName: "magnifyingglass")).srcLine()
        searchIcon.isAccessibilityElement = true
        searchIcon.accessibilityLabel = "Search the store"
        makeTappable(searchIcon)
        searchIcon.accessibilityTraits = .searchField
        searchIcon.accessibilityHint = "Opens the search page"
        searchIcon.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        rows.append(roleRow("12. Search icon with the search field role: expect BB40281", searchIcon))

        // 13. Expect BB40281. Search box that opens a page, with the search field role.
        let searchBox = tappableRow("Where do you want to go?", symbol: "magnifyingglass").srcLine()
        searchBox.isAccessibilityElement = true
        searchBox.accessibilityLabel = "Where do you want to go?"
        searchBox.accessibilityTraits = .searchField
        searchBox.accessibilityHint = "Opens the search page"
        searchBox.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        rows.append(roleRow("13. Search box that opens a page, with the search field role: expect BB40281", searchBox))

        // 14. Expect BB40281. Header that expands, with the link role.
        let hoursHeader = tappableRow("Opening hours", symbol: "chevron.down").srcLine()
        hoursHeader.isAccessibilityElement = true
        hoursHeader.accessibilityLabel = "Opening hours"
        hoursHeader.accessibilityValue = "Collapsed"
        hoursHeader.accessibilityTraits = .link
        hoursHeader.accessibilityHint = "Shows the opening hours on this screen"
        hoursHeader.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        rows.append(roleRow("14. Header that expands, with the link role: expect BB40281", hoursHeader))

        // 15. Expect BB40281. Drop-down box with the link role.
        let countryBox = tappableRow("Country: India", symbol: "chevron.up.chevron.down").srcLine()
        countryBox.isAccessibilityElement = true
        countryBox.accessibilityLabel = "Country"
        countryBox.accessibilityValue = "India"
        countryBox.accessibilityTraits = .link
        countryBox.accessibilityHint = "Shows a list of countries"
        countryBox.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        rows.append(roleRow("15. Drop-down box with the link role: expect BB40281", countryBox))

        // 16. Expect BB40281. Color swatch with the link role.
        let orangeSwatch = UIView().srcLine()
        orangeSwatch.backgroundColor = .systemOrange
        orangeSwatch.isAccessibilityElement = true
        orangeSwatch.accessibilityLabel = "Orange"
        makeTappable(orangeSwatch)
        orangeSwatch.accessibilityTraits = [.link, .selected]
        orangeSwatch.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        rows.append(roleRow("16. Color swatch with the link role: expect BB40281", orangeSwatch))

        // 17. Expect BB40281. Native switch with the link role.
        let updatesSwitch = UISwitch().srcLine()
        updatesSwitch.accessibilityLabel = "Automatic updates"
        // VoiceOver says that this is a switch and a link.
        updatesSwitch.accessibilityTraits.insert(.link)
        rows.append(roleRow("17. Native switch with the link role: expect BB40281", updatesSwitch))

        // 18. Expect BB40281. Native slider with the button role.
        let brightnessSlider = UISlider().srcLine()
        brightnessSlider.value = 0.5
        brightnessSlider.accessibilityLabel = "Screen brightness"
        brightnessSlider.widthAnchor.constraint(equalToConstant: 240).isActive = true
        brightnessSlider.accessibilityTraits = .button
        brightnessSlider.accessibilityHint = "Swipe up or down to change the brightness"
        rows.append(roleRow("18. Native slider with the button role: expect BB40281", brightnessSlider))

        // 19. Expect BB40281. Native text field with the button role.
        let cityField = UITextField().srcLine()
        cityField.borderStyle = .roundedRect
        cityField.font = .preferredFont(forTextStyle: .body)
        cityField.adjustsFontForContentSizeCategory = true
        cityField.accessibilityLabel = "City"
        cityField.widthAnchor.constraint(equalToConstant: 240).isActive = true
        cityField.accessibilityTraits = .button
        cityField.accessibilityHint = "Type the city of the delivery address"
        rows.append(roleRow("19. Native text field with the button role: expect BB40281", cityField))

        // 20. Expect BB40281. Native button with the adjustable role.
        let draftButton = UIButton(type: .system).srcLine()
        draftButton.setTitle("Save draft", for: .normal)
        draftButton.setTitleColor(linkColor, for: .normal)
        draftButton.titleLabel?.font = .preferredFont(forTextStyle: .body)
        draftButton.titleLabel?.adjustsFontForContentSizeCategory = true
        draftButton.addTarget(self, action: #selector(actOnScreen), for: .touchUpInside)
        draftButton.accessibilityTraits = .adjustable
        draftButton.accessibilityHint = "Keeps the message for later"
        rows.append(roleRow("20. Native button with the adjustable role: expect BB40281", draftButton))

        // 21. Expect BB40281. Table row with the link role.
        let windowTable = SmallTable("Window seat", symbol: "chair", onSelect: { [weak self] in self?.actOnScreen() }) { cell in
            cell.accessibilityTraits = .link
            cell.accessibilityHint = "Selects this seat"
        }
        rows.append(roleRow("21. Table row with the link role: expect BB40281", windowTable))

        // 22. Expect BB40281. Collection cell with the link role.
        let largeCollection = SmallCollection("Large size", symbol: "tshirt", onSelect: { [weak self] in self?.actOnScreen() }) { cell in
            cell.accessibilityTraits = [.link, .selected]
        }
        rows.append(roleRow("22. Collection cell with the link role: expect BB40281", largeCollection))

        // 23. Expect BB40281. Navigation bar button with the adjustable role.
        let sortButton = UIBarButtonItem(title: "Sort results", style: .plain, target: self, action: #selector(actOnScreen))
        sortButton.accessibilityTraits = .adjustable
        sortButton.accessibilityHint = "Puts the lowest price first"
        let sortItem = UINavigationItem()
        sortItem.rightBarButtonItem = sortButton
        let sortBar = UINavigationBar()
        sortBar.items = [sortItem]
        rows.append(roleRow("23. Navigation bar button with the adjustable role: expect BB40281", sortBar))

        return rows
    }

    private func missingRoleRows() -> [UIView] {
        var rows = [roleTitle("Elements without a role")]

        // 24. Expect BB40282. Icon with a tap.
        let shareIcon = UIImageView(image: UIImage(systemName: "square.and.arrow.up")).srcLine()
        shareIcon.isAccessibilityElement = true
        shareIcon.accessibilityLabel = "Share"
        makeTappable(shareIcon)
        shareIcon.accessibilityHint = "Sends this page to a friend"
        shareIcon.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        rows.append(roleRow("24. Icon with a tap: expect BB40282", shareIcon))

        // 25. Expect BB40282. Icon with a long press.
        let recordIcon = UIImageView(image: UIImage(systemName: "mic")).srcLine()
        recordIcon.isAccessibilityElement = true
        recordIcon.accessibilityLabel = "Record a voice note"
        makeTappable(recordIcon)
        recordIcon.accessibilityHint = "Hold to record"
        recordIcon.addGestureRecognizer(UILongPressGestureRecognizer(target: self, action: #selector(recordOnScreen(_:))))
        rows.append(roleRow("25. Icon with a long press: expect BB40282", recordIcon))

        // 26. Expect BB40282. Image that opens a web page.
        let partnerLogo = UIImageView(image: UIImage(systemName: "bag")).srcLine()
        partnerLogo.isAccessibilityElement = true
        partnerLogo.accessibilityLabel = "Partner store website"
        makeTappable(partnerLogo)
        partnerLogo.accessibilityHint = "Opens in Safari"
        partnerLogo.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(openPartner)))
        rows.append(roleRow("26. Image that opens a web page: expect BB40282", partnerLogo))

        // 27. Expect BB40282. Product card with a picture.
        let backpackCard = card("Blue backpack", "40 dollars", symbol: "backpack").srcLine()
        backpackCard.isAccessibilityElement = true
        backpackCard.accessibilityLabel = "Blue backpack, 40 dollars"
        backpackCard.accessibilityHint = "Shows the product"
        backpackCard.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        rows.append(roleRow("27. Product card with a picture: expect BB40282", backpackCard))

        // 28. Expect BB40282. Own control.
        let muteControl = IconControl("Mute", symbol: "speaker.slash").srcLine()
        muteControl.accessibilityValue = "Off"
        muteControl.addTarget(self, action: #selector(actOnScreen), for: .touchUpInside)
        rows.append(roleRow("28. Own control: expect BB40282", muteControl))

        // 29. Expect BB40282. Drawn switch.
        let callingSwitch = DrawnSwitch("Wi-Fi calling").srcLine()
        callingSwitch.accessibilityHint = "Makes calls over Wi-Fi"
        rows.append(roleRow("29. Drawn switch: expect BB40282", callingSwitch))

        // 30. Expect BB40282. Drawn checkbox.
        let rememberCheckbox = DrawnCheckbox("Remember this card").srcLine()
        // Nobody is signed in, so the role is missing.
        if signedInName != nil {
            rememberCheckbox.accessibilityTraits = .button
        }
        rows.append(roleRow("30. Drawn checkbox: expect BB40282", rememberCheckbox))

        // 31. Expect BB40282. Drawn radio button.
        let cardRadio = DrawnRadioButton("Pay by card", isOn: true).srcLine()
        // VoiceOver says that this is selected, but not what it is.
        cardRadio.accessibilityTraits = .selected
        rows.append(roleRow("31. Drawn radio button: expect BB40282", cardRadio))

        // 32. Expect BB40282. Drawn slider.
        let trebleSlider = DrawnSlider("Treble level").srcLine()
        // The class can change the value, but VoiceOver offers that only for the adjustable role.
        trebleSlider.accessibilityHint = "Swipe up or down to change the treble"
        rows.append(roleRow("32. Drawn slider: expect BB40282", trebleSlider))

        // 33. Expect BB40282. Star rating.
        let ownRating = StarRating("Your rating").srcLine()
        ownRating.accessibilityTraits = .adjustable
        // This line takes the role away again.
        ownRating.accessibilityTraits.remove(.adjustable)
        rows.append(roleRow("33. Star rating: expect BB40282", ownRating))

        // 34. Expect BB40282. Drawn stepper.
        let roomStepper = DrawnStepper("Number of rooms").srcLine()
        roomStepper.accessibilityHint = "Changes the number of rooms"
        rows.append(roleRow("34. Drawn stepper: expect BB40282", roomStepper))

        // 35. Expect BB40282. Drawn page dots.
        let offerDots = PageDots("Offer").srcLine()
        offerDots.accessibilityTraits = .updatesFrequently
        rows.append(roleRow("35. Drawn page dots: expect BB40282", offerDots))

        // 36. Expect BB40282. Color swatch.
        let purpleSwatch = UIView().srcLine()
        purpleSwatch.backgroundColor = .systemPurple
        purpleSwatch.isAccessibilityElement = true
        purpleSwatch.accessibilityLabel = "Purple"
        makeTappable(purpleSwatch)
        // VoiceOver says that this is selected, but not that it is a button.
        purpleSwatch.accessibilityTraits = .selected
        purpleSwatch.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        rows.append(roleRow("36. Color swatch: expect BB40282", purpleSwatch))

        // 37. Expect BB40282. Play button on a picture.
        let trailerPicture = UIImageView(image: UIImage(systemName: "play.rectangle")).srcLine()
        trailerPicture.isAccessibilityElement = true
        trailerPicture.accessibilityLabel = "Play the trailer"
        makeTappable(trailerPicture)
        trailerPicture.accessibilityTraits = .startsMediaSession
        trailerPicture.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        rows.append(roleRow("37. Play button on a picture: expect BB40282", trailerPicture))

        // 38. Expect BB40282. Tab with an icon.
        let homeTab = UIStackView(arrangedSubviews: [UIImageView(image: UIImage(systemName: "house"))]).srcLine()
        homeTab.isAccessibilityElement = true
        homeTab.accessibilityLabel = "Home"
        makeTappable(homeTab)
        homeTab.accessibilityTraits = .selected
        homeTab.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        rows.append(roleRow("38. Tab with an icon: expect BB40282", homeTab))

        // 39. Expect BB40282. Native button that lost its role.
        let changesButton = UIButton(type: .system).srcLine()
        changesButton.setTitle("Save changes", for: .normal)
        changesButton.setTitleColor(linkColor, for: .normal)
        changesButton.titleLabel?.font = .preferredFont(forTextStyle: .body)
        changesButton.titleLabel?.adjustsFontForContentSizeCategory = true
        changesButton.addTarget(self, action: #selector(actOnScreen), for: .touchUpInside)
        changesButton.accessibilityTraits.remove(.button)
        rows.append(roleRow("39. Native button that lost its role: expect BB40282", changesButton))

        // 40. Expect BB40282. Native icon button that lost its role.
        let printButton = UIButton(type: .system).srcLine()
        printButton.setImage(UIImage(systemName: "printer"), for: .normal)
        printButton.accessibilityLabel = "Print"
        makeTappable(printButton)
        printButton.addTarget(self, action: #selector(actOnScreen), for: .touchUpInside)
        printButton.accessibilityTraits = .none
        printButton.accessibilityHint = "Prints this page"
        rows.append(roleRow("40. Native icon button that lost its role: expect BB40282", printButton))

        // 41. Expect BB40282. Native switch that lost its role.
        let locationSwitch = UISwitch().srcLine()
        locationSwitch.accessibilityLabel = "Location"
        locationSwitch.accessibilityTraits = .none
        locationSwitch.accessibilityHint = "Shows shops near you"
        rows.append(roleRow("41. Native switch that lost its role: expect BB40282", locationSwitch))

        // 42. Expect BB40282. Native slider that lost its role.
        let textSizeSlider = UISlider().srcLine()
        textSizeSlider.value = 0.5
        textSizeSlider.accessibilityLabel = "Text size"
        textSizeSlider.widthAnchor.constraint(equalToConstant: 240).isActive = true
        textSizeSlider.accessibilityTraits = .updatesFrequently
        rows.append(roleRow("42. Native slider that lost its role: expect BB40282", textSizeSlider))

        // 43. Expect BB40282. Native menu button that lost its role.
        let exportButton = UIButton(type: .system).srcLine()
        exportButton.setTitle("Export", for: .normal)
        exportButton.setTitleColor(linkColor, for: .normal)
        exportButton.titleLabel?.font = .preferredFont(forTextStyle: .body)
        exportButton.titleLabel?.adjustsFontForContentSizeCategory = true
        exportButton.addTarget(self, action: #selector(actOnScreen), for: .touchUpInside)
        exportButton.menu = UIMenu(children: [UIAction(title: "PDF") { [weak self] _ in self?.actOnScreen() }])
        exportButton.showsMenuAsPrimaryAction = true
        exportButton.accessibilityTraits = .none
        exportButton.accessibilityHint = "Shows the file types"
        rows.append(roleRow("43. Native menu button that lost its role: expect BB40282", exportButton))

        // 44. Expect BB40282. Table row.
        let aisleTable = SmallTable("Aisle seat", symbol: "chair", onSelect: { [weak self] in self?.actOnScreen() }) { cell in
            cell.accessibilityTraits = .selected
        }
        rows.append(roleRow("44. Table row: expect BB40282", aisleTable))

        // 45. Expect BB40282. Collection cell.
        let smallCollection = SmallCollection("Small size", symbol: "tshirt", onSelect: { [weak self] in self?.actOnScreen() }) { cell in
            cell.accessibilityTraits = .none
            cell.accessibilityHint = "Selects this size"
        }
        rows.append(roleRow("45. Collection cell: expect BB40282", smallCollection))

        // 46. Expect BB40282. Navigation bar icon.
        let filterIcon = UIImageView(image: UIImage(systemName: "line.3.horizontal.decrease.circle")).srcLine()
        filterIcon.isAccessibilityElement = true
        filterIcon.accessibilityLabel = "Filter"
        makeTappable(filterIcon)
        filterIcon.accessibilityHint = "Shows the filters"
        filterIcon.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        let filterItem = UINavigationItem()
        filterItem.rightBarButtonItem = UIBarButtonItem(customView: filterIcon)
        let filterBar = UINavigationBar()
        filterBar.items = [filterItem]
        rows.append(roleRow("46. Navigation bar icon: expect BB40282", filterBar))

        return rows
    }

    @objc private func actOnScreen() {
        actionCount += 1
        let status = "Actions done here: \(actionCount)"
        actionStatus.text = status
        UIAccessibility.post(notification: .announcement, argument: status)
    }

    @objc private func recordOnScreen(_ press: UILongPressGestureRecognizer) {
        if press.state == .began { actOnScreen() }
    }

    @objc private func openGuide() { openAddress("https://www.example.com/shipping-guide") }
    @objc private func openStore() { openAddress("https://www.example.com/store") }
    @objc private func openLisbon() { openAddress("https://www.example.com/lisbon") }
    @objc private func openPartner() { openAddress("https://www.example.com/partner") }

    private func openAddress(_ address: String) {
        guard let url = URL(string: address) else { return }
        UIApplication.shared.open(url)
    }

    /// The new rows scroll below the older ones, which stay as they were.
    private func addRoleRows(below olderRows: UIView) {
        let rows = UIStackView(arrangedSubviews: wrongRoleRows() + missingRoleRows())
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

    private func roleTitle(_ title: String) -> UIView {
        let titleLabel = UILabel()
        titleLabel.text = title
        titleLabel.font = .preferredFont(forTextStyle: .title2)
        titleLabel.adjustsFontForContentSizeCategory = true
        titleLabel.numberOfLines = 0
        titleLabel.accessibilityTraits = .header
        return titleLabel
    }

    /// A row with a caption that says what to expect, and the sample below it.
    private func roleRow(_ caption: String, _ sample: UIView) -> UIView {
        let captionLabel = UILabel()
        captionLabel.text = caption
        captionLabel.font = .preferredFont(forTextStyle: .footnote)
        captionLabel.adjustsFontForContentSizeCategory = true
        captionLabel.numberOfLines = 0
        let sampleLine = UIStackView(arrangedSubviews: [sample])
        sampleLine.axis = .vertical
        if !(sample is UITableView || sample is UICollectionView || sample is UINavigationBar) {
            sampleLine.alignment = .leading
        }
        let row = UIStackView(arrangedSubviews: [captionLabel, sampleLine])
        row.axis = .vertical
        row.spacing = 4
        return row
    }

    private func makeTappable(_ view: UIView) {
        view.isUserInteractionEnabled = true
        view.contentMode = .center
        view.tintColor = linkColor
        view.widthAnchor.constraint(greaterThanOrEqualToConstant: 44).isActive = true
        view.heightAnchor.constraint(greaterThanOrEqualToConstant: 44).isActive = true
    }

    private func underlined(_ text: String) -> NSAttributedString {
        NSAttributedString(string: text, attributes: [
            .font: UIFont.preferredFont(forTextStyle: .body),
            .foregroundColor: linkColor,
            .underlineStyle: NSUnderlineStyle.single.rawValue
        ])
    }

    private func bodyText(_ text: String) -> UILabel {
        let textLabel = UILabel()
        textLabel.text = text
        textLabel.font = .preferredFont(forTextStyle: .body)
        textLabel.adjustsFontForContentSizeCategory = true
        textLabel.numberOfLines = 0
        return textLabel
    }

    /// A picture beside a title and a detail.
    private func card(_ title: String, _ detail: String, symbol: String) -> UIView {
        let texts = UIStackView(arrangedSubviews: [bodyText(title), bodyText(detail)])
        texts.axis = .vertical
        texts.alignment = .leading
        let line = UIStackView(arrangedSubviews: [UIImageView(image: UIImage(systemName: symbol)), texts])
        line.spacing = 12
        line.alignment = .center
        return inside(line)
    }

    /// A text beside an icon.
    private func tappableRow(_ text: String, symbol: String) -> UIView {
        let line = UIStackView(arrangedSubviews: [bodyText(text), UIImageView(image: UIImage(systemName: symbol))])
        line.spacing = 12
        line.alignment = .center
        return inside(line)
    }

    private func inside(_ line: UIStackView) -> UIView {
        let container = UIView()
        line.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(line)
        NSLayoutConstraint.activate([
            container.heightAnchor.constraint(greaterThanOrEqualToConstant: 44),
            line.topAnchor.constraint(equalTo: container.topAnchor),
            line.bottomAnchor.constraint(equalTo: container.bottomAnchor),
            line.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            line.trailingAnchor.constraint(equalTo: container.trailingAnchor)
        ])
        return container
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Native Controls (Partial)"
        view.backgroundColor = .systemBackground
        buildLayout()
    }

    private func buildLayout() {
        // MARK: Custom switch — value never syncs
        switchClone.accessibilityLabel = "Enable Notifications"
        switchClone.accessibilityTraits = .button
        // Bug: hardcoded instead of reading switchClone.isOn — always
        // announces "Off" regardless of visual state.
        switchClone.accessibilityValue = "Off"

        // MARK: Custom slider — not adjustable
        sliderClone.accessibilityLabel = "Volume"
        sliderClone.onValueChanged = { [weak self] value in
            self?.sliderClone.accessibilityValue = "\(Int(value * 100)) percent"
        }
        sliderClone.accessibilityValue = "50 percent"
        // Bug: no accessibilityIncrement/Decrement override — VoiceOver
        // reports the value but swiping up/down does nothing.

        // MARK: Custom stepper — buttons work, count is silent
        stepperMinusButton.setTitle("−", for: .normal)
        stepperMinusButton.accessibilityLabel = "Decrease quantity"
        stepperMinusButton.accessibilityTraits = .button
        stepperMinusButton.addAction(UIAction { [weak self] _ in
            guard let self else { return }
            self.quantity = max(self.quantity - 1, 1)
        }, for: .touchUpInside)

        stepperPlusButton.setTitle("+", for: .normal)
        stepperPlusButton.accessibilityLabel = "Increase quantity"
        stepperPlusButton.accessibilityTraits = .button
        stepperPlusButton.addAction(UIAction { [weak self] _ in
            guard let self else { return }
            self.quantity = min(self.quantity + 1, 10)
        }, for: .touchUpInside)

        stepperCountLabel.text = "\(quantity)"
        // Bug: stepperCountLabel is a plain UILabel with no
        // accessibilityLabel tying it to the buttons — VoiceOver users
        // must manually navigate to a third, disconnected element to
        // hear the current count.

        // MARK: Custom segmented control — selection is invisible
        segmentStack.axis = .horizontal
        segmentStack.distribution = .fillEqually
        for (index, option) in colorOptions.enumerated() {
            let button = UIButton(type: .system)
            button.setTitle(option, for: .normal)
            button.tag = index
            button.accessibilityLabel = option
            // Bug: every segment gets .button, but none is ever marked
            // .selected — VoiceOver can't tell which color is chosen.
            button.accessibilityTraits = .button
            button.addAction(UIAction { [weak self] _ in
                self?.selectColor(index)
            }, for: .touchUpInside)
            button.srcLine()
            segmentButtons.append(button)
            segmentStack.addArrangedSubview(button)
        }
        highlightSelectedSegment()

        // MARK: Custom checkbox — button but no state
        checkboxClone.accessibilityLabel = "I agree to the Terms of Service"
        checkboxClone.accessibilityTraits = .button
        // Bug: no accessibilityValue at all — VoiceOver knows this is
        // tappable but never announces agreed/not agreed.

        let stack = UIStackView(arrangedSubviews: [
            row(title: "Toggle", control: switchClone),
            row(title: "Slider", control: sliderClone),
            row(title: "Stepper", control: hstack([stepperMinusButton, stepperCountLabel, stepperPlusButton])),
            row(title: "Segmented Picker", control: segmentStack),
            row(title: "Checkbox-style Toggle", control: checkboxClone)
        ])
        stack.axis = .vertical
        stack.spacing = 24
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16)
        ])

        switchClone.heightAnchor.constraint(equalToConstant: 31).isActive = true
        sliderClone.heightAnchor.constraint(equalToConstant: 20).isActive = true
        checkboxClone.heightAnchor.constraint(equalToConstant: 24).isActive = true

        addRoleRows(below: stack)
    }

    private func selectColor(_ index: Int) {
        selectedColorIndex = index
        highlightSelectedSegment()
    }

    private func highlightSelectedSegment() {
        for (index, button) in segmentButtons.enumerated() {
            button.backgroundColor = index == selectedColorIndex ? .systemGray5 : .clear
        }
    }

    private func row(title: String, control: UIView) -> UIView {
        let label = UILabel()
        label.text = title
        label.font = .preferredFont(forTextStyle: .headline)
        let container = UIStackView(arrangedSubviews: [label, control])
        container.axis = .vertical
        container.spacing = 6
        return container
    }

    private func hstack(_ views: [UIView]) -> UIView {
        let stack = UIStackView(arrangedSubviews: views)
        stack.axis = .horizontal
        stack.spacing = 12
        return stack
    }
}

/// Hand-drawn switch: capsule track + circle thumb, toggled by a tap.
final class SwitchClone: UIView {
    private(set) var isOn = false
    private let thumb = UIView()

    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .systemGray4
        layer.cornerRadius = 15.5
        thumb.backgroundColor = .white
        thumb.layer.cornerRadius = 13.5
        addSubview(thumb)
        addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(toggle)))
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    override func layoutSubviews() {
        super.layoutSubviews()
        let side: CGFloat = 27
        let x: CGFloat = isOn ? bounds.width - side - 2 : 2
        thumb.frame = CGRect(x: x, y: 2, width: side, height: side)
    }

    @objc private func toggle() {
        isOn.toggle()
        backgroundColor = isOn ? .systemGreen : .systemGray4
        setNeedsLayout()
    }
}

/// Hand-drawn slider: capsule track + draggable thumb.
final class SliderClone: UIView {
    private(set) var value: Double = 0.5
    var onValueChanged: ((Double) -> Void)?
    private let track = UIView()
    private let thumb = UIView()

    override init(frame: CGRect) {
        super.init(frame: frame)
        track.backgroundColor = .systemGray4
        thumb.backgroundColor = .white
        thumb.layer.cornerRadius = 10
        thumb.layer.shadowOpacity = 0.2
        addSubview(track)
        addSubview(thumb)
        let pan = UIPanGestureRecognizer(target: self, action: #selector(handlePan(_:)))
        addGestureRecognizer(pan)
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    override func layoutSubviews() {
        super.layoutSubviews()
        track.frame = CGRect(x: 0, y: bounds.midY - 2, width: bounds.width, height: 4)
        track.layer.cornerRadius = 2
        let x = bounds.width * value - 10
        thumb.frame = CGRect(x: x, y: bounds.midY - 10, width: 20, height: 20)
    }

    @objc private func handlePan(_ gesture: UIPanGestureRecognizer) {
        let location = gesture.location(in: self)
        value = min(max(location.x / bounds.width, 0), 1)
        onValueChanged?(value)
        setNeedsLayout()
    }
}

/// Hand-drawn checkbox: square/checkmark image + label, toggled by a tap.
final class CheckboxClone: UIView {
    private(set) var isChecked = false
    private let imageView = UIImageView()
    private let label = UILabel()

    override init(frame: CGRect) {
        super.init(frame: frame)
        imageView.image = UIImage(systemName: "square")
        label.text = "I agree to the Terms of Service"
        let stack = UIStackView(arrangedSubviews: [imageView, label])
        stack.axis = .horizontal
        stack.spacing = 8
        stack.translatesAutoresizingMaskIntoConstraints = false
        addSubview(stack)
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: topAnchor),
            stack.bottomAnchor.constraint(equalTo: bottomAnchor),
            stack.leadingAnchor.constraint(equalTo: leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: trailingAnchor)
        ])
        addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(toggle)))
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    @objc private func toggle() {
        isChecked.toggle()
        imageView.image = UIImage(systemName: isChecked ? "checkmark.square.fill" : "square")
    }
}

// MARK: - Views for the BB40281 and BB40282 rows

/// A control that an app makes itself, with an icon in it.
private final class IconControl: UIControl {
    init(_ name: String, symbol: String) {
        super.init(frame: .zero)
        isAccessibilityElement = true
        accessibilityLabel = name
        let icon = UIImageView(image: UIImage(systemName: symbol))
        icon.contentMode = .center
        icon.translatesAutoresizingMaskIntoConstraints = false
        addSubview(icon)
        NSLayoutConstraint.activate([
            icon.widthAnchor.constraint(equalToConstant: 44),
            icon.heightAnchor.constraint(equalToConstant: 44),
            icon.topAnchor.constraint(equalTo: topAnchor),
            icon.bottomAnchor.constraint(equalTo: bottomAnchor),
            icon.leadingAnchor.constraint(equalTo: leadingAnchor),
            icon.trailingAnchor.constraint(equalTo: trailingAnchor)
        ])
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
}

/// An element that an app draws itself, with a row of symbols in it.
private class DrawnElement: UIView {
    let line = UIStackView()

    init(_ name: String) {
        super.init(frame: .zero)
        isAccessibilityElement = true
        accessibilityLabel = name
        line.isUserInteractionEnabled = false
        line.alignment = .center
        line.translatesAutoresizingMaskIntoConstraints = false
        addSubview(line)
        NSLayoutConstraint.activate([
            heightAnchor.constraint(equalToConstant: 44),
            widthAnchor.constraint(greaterThanOrEqualToConstant: 44),
            line.topAnchor.constraint(equalTo: topAnchor),
            line.bottomAnchor.constraint(equalTo: bottomAnchor),
            line.leadingAnchor.constraint(equalTo: leadingAnchor),
            line.trailingAnchor.constraint(lessThanOrEqualTo: trailingAnchor)
        ])
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    func show(_ symbols: [String]) {
        line.arrangedSubviews.forEach { $0.removeFromSuperview() }
        symbols.forEach { line.addArrangedSubview(UIImageView(image: UIImage(systemName: $0))) }
    }
}

/// A tap turns it on or off.
private class DrawnSwitch: DrawnElement {
    var symbols: (off: String, on: String) { ("lightswitch.off", "lightswitch.on") }
    var isOn: Bool { didSet { update() } }

    init(_ name: String, isOn: Bool = false) {
        self.isOn = isOn
        super.init(name)
        addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(turn)))
        update()
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    private func update() {
        show([isOn ? symbols.on : symbols.off])
        accessibilityValue = isOn ? "On" : "Off"
    }

    @objc func turn() { isOn.toggle() }
}

private final class DrawnCheckbox: DrawnSwitch {
    override var symbols: (off: String, on: String) { ("square", "checkmark.square.fill") }
}

private final class DrawnRadioButton: DrawnSwitch {
    override var symbols: (off: String, on: String) { ("circle", "largecircle.fill.circle") }

    override func turn() { isOn = true }
}

/// A drag changes its value.
private class DrawnSlider: DrawnElement {
    var range: ClosedRange<Int> { 0...10 }
    var value = 3 {
        didSet {
            value = min(max(value, range.lowerBound), range.upperBound)
            update()
        }
    }

    override init(_ name: String) {
        super.init(name)
        addChangeGesture()
        update()
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    func addChangeGesture() {
        addGestureRecognizer(UIPanGestureRecognizer(target: self, action: #selector(drag(_:))))
    }

    var pictures: [String] { range.dropFirst().map { $0 <= value ? "rectangle.portrait.fill" : "rectangle.portrait" } }

    private func update() {
        show(pictures)
        accessibilityValue = "\(value) of \(range.upperBound)"
    }

    @objc private func drag(_ pan: UIPanGestureRecognizer) {
        guard line.bounds.width > 0 else { return }
        value = Int((pan.location(in: line).x / line.bounds.width * CGFloat(range.upperBound)).rounded(.up))
    }

    override func accessibilityIncrement() { value += 1 }

    override func accessibilityDecrement() { value -= 1 }
}

private final class StarRating: DrawnSlider {
    override var range: ClosedRange<Int> { 1...5 }
    override var pictures: [String] { range.map { $0 <= value ? "star.fill" : "star" } }
}

private final class PageDots: DrawnSlider {
    override var range: ClosedRange<Int> { 1...5 }
    override var pictures: [String] { range.map { $0 == value ? "circle.fill" : "circle" } }
}

/// A tap on the left half takes one away, and a tap on the right half adds one.
private final class DrawnStepper: DrawnSlider {
    override var range: ClosedRange<Int> { 1...10 }
    override var pictures: [String] { ["minus.circle", "\(value).square", "plus.circle"] }

    override func addChangeGesture() {
        addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(step(_:))))
    }

    @objc private func step(_ tap: UITapGestureRecognizer) {
        value += tap.location(in: line).x < line.bounds.midX ? -1 : 1
    }
}

/// A table with one row that people can select.
private final class SmallTable: UITableView, UITableViewDataSource, UITableViewDelegate {
    private let name: String
    private let symbol: String
    private let onSelect: () -> Void
    private let setRole: (UITableViewCell) -> Void

    init(_ name: String, symbol: String, onSelect: @escaping () -> Void, setRole: @escaping (UITableViewCell) -> Void) {
        self.name = name
        self.symbol = symbol
        self.onSelect = onSelect
        self.setRole = setRole
        super.init(frame: .zero, style: .plain)
        dataSource = self
        delegate = self
        isScrollEnabled = false
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    override var contentSize: CGSize { didSet { invalidateIntrinsicContentSize() } }
    override var intrinsicContentSize: CGSize { CGSize(width: UIView.noIntrinsicMetric, height: max(contentSize.height, 44)) }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { 1 }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell()
        var content = cell.defaultContentConfiguration()
        content.text = name
        content.image = UIImage(systemName: symbol)
        cell.contentConfiguration = content
        cell.isAccessibilityElement = true
        cell.accessibilityLabel = name
        setRole(cell)
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        onSelect()
    }
}

/// A collection with one cell that people can select.
private final class SmallCollection: UICollectionView, UICollectionViewDataSource, UICollectionViewDelegate {
    private let name: String
    private let symbol: String
    private let onSelect: () -> Void
    private let setRole: (UICollectionViewCell) -> Void

    init(_ name: String, symbol: String, onSelect: @escaping () -> Void, setRole: @escaping (UICollectionViewCell) -> Void) {
        self.name = name
        self.symbol = symbol
        self.onSelect = onSelect
        self.setRole = setRole
        let layout = UICollectionViewFlowLayout()
        layout.itemSize = CGSize(width: 60, height: 60)
        super.init(frame: .zero, collectionViewLayout: layout)
        register(UICollectionViewCell.self, forCellWithReuseIdentifier: "size")
        dataSource = self
        delegate = self
        isScrollEnabled = false
        heightAnchor.constraint(equalToConstant: 60).isActive = true
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int { 1 }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "size", for: indexPath)
        let picture = UIImageView(image: UIImage(systemName: symbol))
        picture.contentMode = .center
        picture.frame = cell.contentView.bounds
        cell.contentView.addSubview(picture)
        cell.isAccessibilityElement = true
        cell.accessibilityLabel = name
        setRole(cell)
        return cell
    }

    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) { onSelect() }
}
