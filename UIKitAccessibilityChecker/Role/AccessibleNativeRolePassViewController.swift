import UIKit

/// UIKit equivalent of AccessibleNativeRolePass: uses the real native
/// controls (UISwitch, UISlider, UIStepper, UISegmentedControl) so role
/// and value are correct automatically, with no manual accessibility code
/// required for any of them.
final class AccessibleNativeRolePassViewController: UIViewController {

    private let notificationsSwitch = UISwitch().srcLine()
    private let volumeSlider = UISlider().srcLine()
    private let quantityStepper = UIStepper().srcLine()
    private let quantityLabel = UILabel()
    private let colorSegmentedControl = UISegmentedControl(items: ["Red", "Green", "Blue"]).srcLine()
    private let agreeSwitch = UISwitch().srcLine()

    private var quantity = 1 {
        didSet { quantityLabel.text = "\(quantity)" }
    }

    // MARK: - BB40281 and BB40282
    //
    // BB40281 and BB40282: interactive elements with the right role.
    //
    // Rows 1 to 46 are the elements from the Fail and Partial screens, with the
    // role that matches what they do. Native controls get it from iOS.
    // Rows 47 to 59 are correct code that only looks like the problem.
    // No row must get BB40281 or BB40282 as a Fail. A Validate result only asks
    // a person to check the role.

    private let actionStatus = UILabel()
    private var actionCount = 0
    private let linkColor = UIColor { $0.userInterfaceStyle == .dark
        ? UIColor(red: 0.55, green: 0.75, blue: 1, alpha: 1)
        : UIColor(red: 0, green: 0.28, blue: 0.7, alpha: 1)
    }

    private func wrongRoleRows() -> [UIView] {
        var rows = [roleTitle("Elements with a role")]
        actionStatus.text = "Actions done here: 0"
        actionStatus.font = .preferredFont(forTextStyle: .body)
        actionStatus.adjustsFontForContentSizeCategory = true
        rows.append(actionStatus)

        // 1. Expect no result. Text link.
        let guideText = UILabel().srcLine()
        guideText.attributedText = underlined("Read the shipping guide")
        guideText.adjustsFontForContentSizeCategory = true
        guideText.numberOfLines = 0
        makeTappable(guideText)
        guideText.accessibilityTraits = .link
        guideText.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(openGuide)))
        rows.append(roleRow("1. Text link: expect no result", guideText))

        // 2. Expect no result. Image link.
        let storeLogo = UIImageView(image: UIImage(systemName: "storefront")).srcLine()
        storeLogo.isAccessibilityElement = true
        storeLogo.accessibilityLabel = "Example Store website"
        makeTappable(storeLogo)
        storeLogo.accessibilityTraits = .link
        storeLogo.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(openStore)))
        rows.append(roleRow("2. Image link: expect no result", storeLogo))

        // 3. Expect no result. Card that opens a web page.
        let lisbonCard = card("Lisbon travel guide", "12 pages", symbol: "book").srcLine()
        lisbonCard.isAccessibilityElement = true
        lisbonCard.accessibilityLabel = "Lisbon travel guide, 12 pages"
        lisbonCard.accessibilityTraits = .link
        lisbonCard.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(openLisbon)))
        rows.append(roleRow("3. Card that opens a web page: expect no result", lisbonCard))

        // 4. Expect no result. Drawn slider.
        let bassSlider = DrawnSlider("Bass level").srcLine()
        bassSlider.accessibilityTraits = .adjustable
        rows.append(roleRow("4. Drawn slider: expect no result", bassSlider))

        // 5. Expect no result. Star rating.
        let hotelRating = StarRating("Hotel rating").srcLine()
        hotelRating.accessibilityTraits = .adjustable
        rows.append(roleRow("5. Star rating: expect no result", hotelRating))

        // 6. Expect no result. Drawn stepper.
        let guestStepper = DrawnStepper("Number of guests").srcLine()
        guestStepper.accessibilityTraits = .adjustable
        rows.append(roleRow("6. Drawn stepper: expect no result", guestStepper))

        // 7. Expect no result. Drawn page dots.
        let photoDots = PageDots("Photo").srcLine()
        photoDots.accessibilityTraits = .adjustable
        rows.append(roleRow("7. Drawn page dots: expect no result", photoDots))

        // 8. Expect no result. Drawn switch.
        let darkSwitch = DrawnSwitch("Dark mode").srcLine()
        darkSwitch.accessibilityTraits = [.button, .toggleButton]
        rows.append(roleRow("8. Drawn switch: expect no result", darkSwitch))

        // 9. Expect no result. Drawn checkbox.
        let giftCheckbox = DrawnCheckbox("Gift wrap", isOn: true).srcLine()
        giftCheckbox.accessibilityTraits = .button
        rows.append(roleRow("9. Drawn checkbox: expect no result", giftCheckbox))

        // 10. Expect no result. Drawn radio button.
        let expressRadio = DrawnRadioButton("Express delivery").srcLine()
        expressRadio.accessibilityTraits = .button
        rows.append(roleRow("10. Drawn radio button: expect no result", expressRadio))

        // 11. Expect no result. Own control.
        let favoriteControl = IconControl("Favorite", symbol: "heart").srcLine()
        favoriteControl.accessibilityTraits = .button
        favoriteControl.addTarget(self, action: #selector(actOnScreen), for: .touchUpInside)
        rows.append(roleRow("11. Own control: expect no result", favoriteControl))

        // 12. Expect no result. Search icon.
        let searchIcon = UIImageView(image: UIImage(systemName: "magnifyingglass")).srcLine()
        searchIcon.isAccessibilityElement = true
        searchIcon.accessibilityLabel = "Search the store"
        makeTappable(searchIcon)
        searchIcon.accessibilityTraits = .button
        searchIcon.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        rows.append(roleRow("12. Search icon: expect no result", searchIcon))

        // 13. Expect no result. Search box that opens a page.
        let searchBox = tappableRow("Where do you want to go?", symbol: "magnifyingglass").srcLine()
        searchBox.isAccessibilityElement = true
        searchBox.accessibilityLabel = "Where do you want to go?"
        searchBox.accessibilityTraits = .button
        searchBox.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        rows.append(roleRow("13. Search box that opens a page: expect no result", searchBox))

        // 14. Expect no result. Header that expands.
        let hoursHeader = tappableRow("Opening hours", symbol: "chevron.down").srcLine()
        hoursHeader.isAccessibilityElement = true
        hoursHeader.accessibilityLabel = "Opening hours"
        hoursHeader.accessibilityValue = "Collapsed"
        hoursHeader.accessibilityTraits = .button
        hoursHeader.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        rows.append(roleRow("14. Header that expands: expect no result", hoursHeader))

        // 15. Expect no result. Drop-down box.
        let countryBox = tappableRow("Country: India", symbol: "chevron.up.chevron.down").srcLine()
        countryBox.isAccessibilityElement = true
        countryBox.accessibilityLabel = "Country"
        countryBox.accessibilityValue = "India"
        countryBox.accessibilityTraits = .button
        countryBox.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        rows.append(roleRow("15. Drop-down box: expect no result", countryBox))

        // 16. Expect no result. Color swatch.
        let orangeSwatch = UIView().srcLine()
        orangeSwatch.backgroundColor = .systemOrange
        orangeSwatch.isAccessibilityElement = true
        orangeSwatch.accessibilityLabel = "Orange"
        makeTappable(orangeSwatch)
        orangeSwatch.accessibilityTraits = [.button, .selected]
        orangeSwatch.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        rows.append(roleRow("16. Color swatch: expect no result", orangeSwatch))

        // 17. Expect no result. Native switch.
        let updatesSwitch = UISwitch().srcLine()
        updatesSwitch.accessibilityLabel = "Automatic updates"
        rows.append(roleRow("17. Native switch: expect no result", updatesSwitch))

        // 18. Expect no result. Native slider.
        let brightnessSlider = UISlider().srcLine()
        brightnessSlider.value = 0.5
        brightnessSlider.accessibilityLabel = "Screen brightness"
        brightnessSlider.widthAnchor.constraint(equalToConstant: 240).isActive = true
        rows.append(roleRow("18. Native slider: expect no result", brightnessSlider))

        // 19. Expect no result. Native text field.
        let cityField = UITextField().srcLine()
        cityField.borderStyle = .roundedRect
        cityField.font = .preferredFont(forTextStyle: .body)
        cityField.adjustsFontForContentSizeCategory = true
        cityField.accessibilityLabel = "City"
        cityField.widthAnchor.constraint(equalToConstant: 240).isActive = true
        rows.append(roleRow("19. Native text field: expect no result", cityField))

        // 20. Expect no result. Native button.
        let draftButton = UIButton(type: .system).srcLine()
        draftButton.setTitle("Save draft", for: .normal)
        draftButton.setTitleColor(linkColor, for: .normal)
        draftButton.titleLabel?.font = .preferredFont(forTextStyle: .body)
        draftButton.titleLabel?.adjustsFontForContentSizeCategory = true
        draftButton.addTarget(self, action: #selector(actOnScreen), for: .touchUpInside)
        rows.append(roleRow("20. Native button: expect no result", draftButton))

        // 21. Expect no result. Table row.
        let windowTable = SmallTable("Window seat", symbol: "chair", onSelect: { [weak self] in self?.actOnScreen() }) { cell in
            cell.accessibilityTraits = .button
        }
        rows.append(roleRow("21. Table row: expect no result", windowTable))

        // 22. Expect no result. Collection cell.
        let largeCollection = SmallCollection("Large size", symbol: "tshirt", onSelect: { [weak self] in self?.actOnScreen() }) { cell in
            cell.accessibilityTraits = [.button, .selected]
        }
        rows.append(roleRow("22. Collection cell: expect no result", largeCollection))

        // 23. Expect no result. Navigation bar button.
        let sortButton = UIBarButtonItem(title: "Sort results", style: .plain, target: self, action: #selector(actOnScreen))
        let sortItem = UINavigationItem()
        sortItem.rightBarButtonItem = sortButton
        let sortBar = UINavigationBar()
        sortBar.items = [sortItem]
        rows.append(roleRow("23. Navigation bar button: expect no result", sortBar))

        return rows
    }

    private func missingRoleRows() -> [UIView] {
        var rows = [roleTitle("More elements with a role")]

        // 24. Expect no result. Icon with a tap.
        let shareIcon = UIImageView(image: UIImage(systemName: "square.and.arrow.up")).srcLine()
        shareIcon.isAccessibilityElement = true
        shareIcon.accessibilityLabel = "Share"
        makeTappable(shareIcon)
        shareIcon.accessibilityTraits = .button
        shareIcon.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        rows.append(roleRow("24. Icon with a tap: expect no result", shareIcon))

        // 25. Expect no result. Icon with a long press.
        let recordIcon = UIImageView(image: UIImage(systemName: "mic")).srcLine()
        recordIcon.isAccessibilityElement = true
        recordIcon.accessibilityLabel = "Record a voice note"
        makeTappable(recordIcon)
        recordIcon.accessibilityTraits = .button
        recordIcon.addGestureRecognizer(UILongPressGestureRecognizer(target: self, action: #selector(recordOnScreen(_:))))
        rows.append(roleRow("25. Icon with a long press: expect no result", recordIcon))

        // 26. Expect no result. Image that opens a web page.
        let partnerLogo = UIImageView(image: UIImage(systemName: "bag")).srcLine()
        partnerLogo.isAccessibilityElement = true
        partnerLogo.accessibilityLabel = "Partner store website"
        makeTappable(partnerLogo)
        partnerLogo.accessibilityTraits = .link
        partnerLogo.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(openPartner)))
        rows.append(roleRow("26. Image that opens a web page: expect no result", partnerLogo))

        // 27. Expect no result. Product card with a picture.
        let backpackCard = card("Blue backpack", "40 dollars", symbol: "backpack").srcLine()
        backpackCard.isAccessibilityElement = true
        backpackCard.accessibilityLabel = "Blue backpack, 40 dollars"
        backpackCard.accessibilityTraits = .button
        backpackCard.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        rows.append(roleRow("27. Product card with a picture: expect no result", backpackCard))

        // 28. Expect no result. Own control.
        let muteControl = IconControl("Mute", symbol: "speaker.slash").srcLine()
        muteControl.accessibilityTraits = .button
        muteControl.addTarget(self, action: #selector(actOnScreen), for: .touchUpInside)
        rows.append(roleRow("28. Own control: expect no result", muteControl))

        // 29. Expect no result. Drawn switch.
        let callingSwitch = DrawnSwitch("Wi-Fi calling").srcLine()
        callingSwitch.accessibilityTraits = [.button, .toggleButton]
        rows.append(roleRow("29. Drawn switch: expect no result", callingSwitch))

        // 30. Expect no result. Drawn checkbox.
        let rememberCheckbox = DrawnCheckbox("Remember this card").srcLine()
        rememberCheckbox.accessibilityTraits = .button
        rows.append(roleRow("30. Drawn checkbox: expect no result", rememberCheckbox))

        // 31. Expect no result. Drawn radio button.
        let cardRadio = DrawnRadioButton("Pay by card", isOn: true).srcLine()
        cardRadio.accessibilityTraits = [.button, .selected]
        rows.append(roleRow("31. Drawn radio button: expect no result", cardRadio))

        // 32. Expect no result. Drawn slider.
        let trebleSlider = DrawnSlider("Treble level").srcLine()
        trebleSlider.accessibilityTraits = .adjustable
        rows.append(roleRow("32. Drawn slider: expect no result", trebleSlider))

        // 33. Expect no result. Star rating.
        let ownRating = StarRating("Your rating").srcLine()
        ownRating.accessibilityTraits = .adjustable
        rows.append(roleRow("33. Star rating: expect no result", ownRating))

        // 34. Expect no result. Drawn stepper.
        let roomStepper = DrawnStepper("Number of rooms").srcLine()
        roomStepper.accessibilityTraits = .adjustable
        rows.append(roleRow("34. Drawn stepper: expect no result", roomStepper))

        // 35. Expect no result. Drawn page dots.
        let offerDots = PageDots("Offer").srcLine()
        offerDots.accessibilityTraits = [.adjustable, .updatesFrequently]
        rows.append(roleRow("35. Drawn page dots: expect no result", offerDots))

        // 36. Expect no result. Color swatch.
        let purpleSwatch = UIView().srcLine()
        purpleSwatch.backgroundColor = .systemPurple
        purpleSwatch.isAccessibilityElement = true
        purpleSwatch.accessibilityLabel = "Purple"
        makeTappable(purpleSwatch)
        purpleSwatch.accessibilityTraits = [.button, .selected]
        purpleSwatch.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        rows.append(roleRow("36. Color swatch: expect no result", purpleSwatch))

        // 37. Expect no result. Play button on a picture.
        let trailerPicture = UIImageView(image: UIImage(systemName: "play.rectangle")).srcLine()
        trailerPicture.isAccessibilityElement = true
        trailerPicture.accessibilityLabel = "Play the trailer"
        makeTappable(trailerPicture)
        trailerPicture.accessibilityTraits = [.button, .startsMediaSession]
        trailerPicture.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        rows.append(roleRow("37. Play button on a picture: expect no result", trailerPicture))

        // 38. Expect no result. Tab with an icon.
        let homeTab = UIStackView(arrangedSubviews: [UIImageView(image: UIImage(systemName: "house"))]).srcLine()
        homeTab.isAccessibilityElement = true
        homeTab.accessibilityLabel = "Home"
        makeTappable(homeTab)
        homeTab.accessibilityTraits = [.button, .selected]
        homeTab.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        rows.append(roleRow("38. Tab with an icon: expect no result", homeTab))

        // 39. Expect no result. Native button.
        let changesButton = UIButton(type: .system).srcLine()
        changesButton.setTitle("Save changes", for: .normal)
        changesButton.setTitleColor(linkColor, for: .normal)
        changesButton.titleLabel?.font = .preferredFont(forTextStyle: .body)
        changesButton.titleLabel?.adjustsFontForContentSizeCategory = true
        changesButton.addTarget(self, action: #selector(actOnScreen), for: .touchUpInside)
        rows.append(roleRow("39. Native button: expect no result", changesButton))

        // 40. Expect no result. Native icon button.
        let printButton = UIButton(type: .system).srcLine()
        printButton.setImage(UIImage(systemName: "printer"), for: .normal)
        printButton.accessibilityLabel = "Print"
        makeTappable(printButton)
        printButton.addTarget(self, action: #selector(actOnScreen), for: .touchUpInside)
        rows.append(roleRow("40. Native icon button: expect no result", printButton))

        // 41. Expect no result. Native switch.
        let locationSwitch = UISwitch().srcLine()
        locationSwitch.accessibilityLabel = "Location"
        rows.append(roleRow("41. Native switch: expect no result", locationSwitch))

        // 42. Expect no result. Native slider.
        let textSizeSlider = UISlider().srcLine()
        textSizeSlider.value = 0.5
        textSizeSlider.accessibilityLabel = "Text size"
        textSizeSlider.widthAnchor.constraint(equalToConstant: 240).isActive = true
        rows.append(roleRow("42. Native slider: expect no result", textSizeSlider))

        // 43. Expect no result. Native menu button.
        let exportButton = UIButton(type: .system).srcLine()
        exportButton.setTitle("Export", for: .normal)
        exportButton.setTitleColor(linkColor, for: .normal)
        exportButton.titleLabel?.font = .preferredFont(forTextStyle: .body)
        exportButton.titleLabel?.adjustsFontForContentSizeCategory = true
        exportButton.addTarget(self, action: #selector(actOnScreen), for: .touchUpInside)
        exportButton.menu = UIMenu(children: [UIAction(title: "PDF") { [weak self] _ in self?.actOnScreen() }])
        exportButton.showsMenuAsPrimaryAction = true
        rows.append(roleRow("43. Native menu button: expect no result", exportButton))

        // 44. Expect no result. Table row.
        let aisleTable = SmallTable("Aisle seat", symbol: "chair", onSelect: { [weak self] in self?.actOnScreen() }) { cell in
            cell.accessibilityTraits = .button
        }
        rows.append(roleRow("44. Table row: expect no result", aisleTable))

        // 45. Expect no result. Collection cell.
        let smallCollection = SmallCollection("Small size", symbol: "tshirt", onSelect: { [weak self] in self?.actOnScreen() }) { cell in
            cell.accessibilityTraits = .button
        }
        rows.append(roleRow("45. Collection cell: expect no result", smallCollection))

        // 46. Expect no result. Navigation bar icon.
        let filterIcon = UIImageView(image: UIImage(systemName: "line.3.horizontal.decrease.circle")).srcLine()
        filterIcon.isAccessibilityElement = true
        filterIcon.accessibilityLabel = "Filter"
        makeTappable(filterIcon)
        filterIcon.accessibilityTraits = .button
        filterIcon.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        let filterItem = UINavigationItem()
        filterItem.rightBarButtonItem = UIBarButtonItem(customView: filterIcon)
        let filterBar = UINavigationBar()
        filterBar.items = [filterItem]
        rows.append(roleRow("46. Navigation bar icon: expect no result", filterBar))

        return rows
    }

    private func lookalikeRows() -> [UIView] {
        var rows = [roleTitle("Correct code that looks like the problem")]

        // 47. Expect no result. Picture without an action.
        let lighthousePhoto = UIImageView(image: UIImage(systemName: "photo")).srcLine()
        lighthousePhoto.isAccessibilityElement = true
        lighthousePhoto.accessibilityLabel = "Photo of a lighthouse"
        rows.append(roleRow("47. Picture without an action: expect no result", lighthousePhoto))

        // 48. Expect no result. Drawn slider with its role in the class.
        let voiceSlider = VoiceSlider("Voice level").srcLine()
        rows.append(roleRow("48. Drawn slider with its role in the class: expect no result", voiceSlider))

        // 49. Expect no result. Icon that gets its role from a method.
        let copyIcon = UIImageView(image: UIImage(systemName: "doc.on.doc")).srcLine()
        copyIcon.isAccessibilityElement = true
        copyIcon.accessibilityLabel = "Copy the code"
        makeTappable(copyIcon)
        addButtonRole(to: copyIcon)
        copyIcon.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        rows.append(roleRow("49. Icon that gets its role from a method: expect no result", copyIcon))

        // 50. Expect no result. Signature area.
        // VoiceOver passes each touch on to the area, so that people can sign in it.
        let signatureArea = SignatureArea().srcLine()
        signatureArea.isAccessibilityElement = true
        signatureArea.accessibilityLabel = "Signature"
        signatureArea.accessibilityTraits = .allowsDirectInteraction
        rows.append(roleRow("50. Signature area: expect no result", signatureArea))

        // 51. Expect no result. Native button that is also a heading.
        let detailsButton = UIButton(type: .system).srcLine()
        detailsButton.setTitle("Order details", for: .normal)
        detailsButton.setTitleColor(linkColor, for: .normal)
        detailsButton.titleLabel?.font = .preferredFont(forTextStyle: .body)
        detailsButton.titleLabel?.adjustsFontForContentSizeCategory = true
        detailsButton.addTarget(self, action: #selector(actOnScreen), for: .touchUpInside)
        detailsButton.accessibilityTraits.insert(.header)
        rows.append(roleRow("51. Native button that is also a heading: expect no result", detailsButton))

        // 52. Expect no result. Native button that is selected.
        let mapButton = UIButton(type: .system).srcLine()
        mapButton.setTitle("Map view", for: .normal)
        mapButton.setTitleColor(linkColor, for: .normal)
        mapButton.titleLabel?.font = .preferredFont(forTextStyle: .body)
        mapButton.titleLabel?.adjustsFontForContentSizeCategory = true
        mapButton.addTarget(self, action: #selector(actOnScreen), for: .touchUpInside)
        mapButton.isSelected = true
        rows.append(roleRow("52. Native button that is selected: expect no result", mapButton))

        // 53. Expect no result. Native button that is turned off.
        let continueButton = UIButton(type: .system).srcLine()
        continueButton.setTitle("Continue", for: .normal)
        continueButton.setTitleColor(linkColor, for: .normal)
        continueButton.titleLabel?.font = .preferredFont(forTextStyle: .body)
        continueButton.titleLabel?.adjustsFontForContentSizeCategory = true
        continueButton.addTarget(self, action: #selector(actOnScreen), for: .touchUpInside)
        continueButton.isEnabled = false
        rows.append(roleRow("53. Native button that is turned off: expect no result", continueButton))

        // 54. Expect no result. Real text field.
        let postalField = UITextField().srcLine()
        postalField.borderStyle = .roundedRect
        postalField.font = .preferredFont(forTextStyle: .body)
        postalField.adjustsFontForContentSizeCategory = true
        postalField.accessibilityLabel = "Postal code"
        postalField.widthAnchor.constraint(equalToConstant: 240).isActive = true
        rows.append(roleRow("54. Real text field: expect no result", postalField))

        // 55. Expect no result. Real search field.
        let orderSearch = UISearchTextField().srcLine()
        orderSearch.font = .preferredFont(forTextStyle: .body)
        orderSearch.adjustsFontForContentSizeCategory = true
        orderSearch.accessibilityLabel = "Search orders"
        orderSearch.widthAnchor.constraint(equalToConstant: 240).isActive = true
        rows.append(roleRow("55. Real search field: expect no result", orderSearch))

        // 56. Expect no result. Real date picker.
        let deliveryPicker = UIDatePicker().srcLine()
        deliveryPicker.datePickerMode = .date
        deliveryPicker.preferredDatePickerStyle = .compact
        deliveryPicker.accessibilityLabel = "Delivery date"
        let deliveryRow = UIStackView(arrangedSubviews: [bodyText("Delivery date"), deliveryPicker])
        deliveryRow.spacing = 8
        rows.append(roleRow("56. Real date picker: expect no result", deliveryRow))

        // 57. Expect no result. Real color picker.
        let wallColorWell = UIColorWell().srcLine()
        wallColorWell.title = "Wall color"
        wallColorWell.selectedColor = .systemTeal
        let wallColorRow = UIStackView(arrangedSubviews: [bodyText("Wall color"), wallColorWell])
        wallColorRow.spacing = 8
        rows.append(roleRow("57. Real color picker: expect no result", wallColorRow))

        // 58. Expect no result. Tappable card with a real button in it.
        // The button does the same as a tap on the card.
        let tripButton = UIButton(type: .system).srcLine()
        tripButton.setTitle("Change the trip", for: .normal)
        tripButton.setTitleColor(linkColor, for: .normal)
        tripButton.titleLabel?.font = .preferredFont(forTextStyle: .body)
        tripButton.titleLabel?.adjustsFontForContentSizeCategory = true
        tripButton.addTarget(self, action: #selector(actOnScreen), for: .touchUpInside)
        let tripCard = card("Weekend trip", "2 nights", symbol: "bed.double", button: tripButton).srcLine()
        tripCard.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        rows.append(roleRow("58. Tappable card with a real button in it: expect no result", tripCard))

        // 59. Expect no result. Tappable icon next to a real button.
        // VoiceOver reads only the button, which does the same as the icon.
        let cameraIcon = UIImageView(image: UIImage(systemName: "camera")).srcLine()
        cameraIcon.isAccessibilityElement = false
        makeTappable(cameraIcon)
        cameraIcon.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(actOnScreen)))
        let cameraButton = UIButton(type: .system).srcLine()
        cameraButton.setTitle("Take a photo", for: .normal)
        cameraButton.setTitleColor(linkColor, for: .normal)
        cameraButton.titleLabel?.font = .preferredFont(forTextStyle: .body)
        cameraButton.titleLabel?.adjustsFontForContentSizeCategory = true
        cameraButton.addTarget(self, action: #selector(actOnScreen), for: .touchUpInside)
        let cameraRow = UIStackView(arrangedSubviews: [cameraIcon, cameraButton])
        cameraRow.spacing = 8
        rows.append(roleRow("59. Tappable icon next to a real button: expect no result", cameraRow))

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

    private func addButtonRole(to view: UIView) {
        view.accessibilityTraits = .button
    }

    /// The new rows scroll below the older ones, which stay as they were.
    private func addRoleRows(below olderRows: UIView) {
        let rows = UIStackView(arrangedSubviews: wrongRoleRows() + missingRoleRows() + lookalikeRows())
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

    /// A picture beside a title and a detail, and a button if it gets one.
    private func card(_ title: String, _ detail: String, symbol: String, button: UIButton? = nil) -> UIView {
        let texts = UIStackView(arrangedSubviews: [bodyText(title), bodyText(detail)] + (button.map { [$0] } ?? []))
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
        title = "Native Controls"
        view.backgroundColor = .systemBackground
        buildLayout()
    }

    private func buildLayout() {
        volumeSlider.value = 0.5
        quantityStepper.minimumValue = 1
        quantityStepper.maximumValue = 10
        quantityStepper.value = 1
        quantityLabel.text = "1"
        quantityStepper.addAction(UIAction { [weak self] _ in
            guard let self else { return }
            self.quantity = Int(self.quantityStepper.value)
        }, for: .valueChanged)

        let stack = UIStackView(arrangedSubviews: [
            row(title: "Toggle", control: notificationsSwitch),
            row(title: "Slider", control: volumeSlider),
            row(title: "Stepper", control: hstack([quantityStepper, quantityLabel])),
            row(title: "Segmented Picker", control: colorSegmentedControl),
            row(title: "Checkbox-style Toggle", control: agreeSwitch)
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

        // No accessibilityLabel/Traits/Value set anywhere below — UISwitch,
        // UISlider, UIStepper, and UISegmentedControl all expose correct
        // role and a live value by default. (Labels for WHAT each control
        // does still matter — see the AccessibleName* files — but the
        // ROLE itself needs nothing extra here.)

        addRoleRows(below: stack)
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
        stack.spacing = 8
        return stack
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

/// Tells VoiceOver its role in the class, so that no screen has to set it.
private final class VoiceSlider: DrawnSlider {
    override var accessibilityTraits: UIAccessibilityTraits {
        get { .adjustable }
        set { }
    }
}

/// People sign here with a finger.
private final class SignatureArea: UIView {
    private let path = UIBezierPath()

    init() {
        super.init(frame: .zero)
        backgroundColor = .secondarySystemBackground
        widthAnchor.constraint(equalToConstant: 240).isActive = true
        heightAnchor.constraint(equalToConstant: 80).isActive = true
        addGestureRecognizer(UIPanGestureRecognizer(target: self, action: #selector(sign(_:))))
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    override func draw(_ rect: CGRect) {
        UIColor.label.setStroke()
        path.stroke()
    }

    @objc private func sign(_ pan: UIPanGestureRecognizer) {
        let point = pan.location(in: self)
        if pan.state == .began { path.move(to: point) } else { path.addLine(to: point) }
        setNeedsDisplay()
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
