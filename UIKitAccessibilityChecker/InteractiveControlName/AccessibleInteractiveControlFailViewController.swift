import UIKit

/// INTERACTIVE CONTROL NAME: Fail tier (UIKit).
///
/// Switches, sliders, text inputs, search, pickers and custom controls,
/// plus controls that only UIKit has: page control, search bar, system search field.
/// No tabs, buttons or links. WCAG 4.1.2 Name, Role, Value; 2.5.3 Label in Name.
///
/// Expected:
///   BB40311  Missing accessible name for interactive control (Fail) × 19
///   BB40121  Accessible name for interactive control and its visual label don't match (Fail) × 16
///
/// CTRL-FAIL-01  Switch, nothing beside it, no name: visible none, name missing → BB40311 Fail
/// CTRL-FAIL-02  Switch, visible text not linked: visible "Dark mode", name missing → BB40311 Fail
/// CTRL-FAIL-03  Slider, nothing beside it, no name: visible none, name missing → BB40311 Fail
/// CTRL-FAIL-04  Slider, visible text not linked: visible "Text size", name missing → BB40311 Fail
/// CTRL-FAIL-05  Text field, visible text not linked: visible "Order reference", name missing → BB40311 Fail
/// CTRL-FAIL-06  Secure field, visible text not linked: visible "Voucher PIN", name missing → BB40311 Fail
/// CTRL-FAIL-07  Text area, visible text not linked: visible "Delivery notes", name missing → BB40311 Fail
/// CTRL-FAIL-08  Search field, drawn icon only: visible none, name missing → BB40311 Fail
/// CTRL-FAIL-09  Star rating, visible text not linked: visible "Rate your stay", name missing → BB40311 Fail
/// CTRL-FAIL-10  Custom checkbox, visible text not linked: visible "Gift wrap", name missing → BB40311 Fail
/// CTRL-FAIL-11  Slider, name is only spaces: visible "Playback speed", name "   " → BB40311 Fail
/// CTRL-FAIL-12  Switch, different name: visible "Wi-Fi", name "Network connection" → BB40121 Fail
/// CTRL-FAIL-13  Switch, shortened name: visible "Share my location", name "Location" → BB40121 Fail
/// CTRL-FAIL-14  Slider, different name: visible "Volume", name "Brightness" → BB40121 Fail
/// CTRL-FAIL-15  Text field, different name: visible "Promo code", name "Discount voucher" → BB40121 Fail
/// CTRL-FAIL-16  Secure field, different name: visible "Safe PIN", name "Secret number" → BB40121 Fail
/// CTRL-FAIL-17  Text area, different name: visible "Gift message", name "Comments" → BB40121 Fail
/// CTRL-FAIL-18  Search field, name differs from placeholder: visible "Search products", name "Find items" → BB40121 Fail
/// CTRL-FAIL-19  Star rating, different name: visible "Rate your driver", name "Score" → BB40121 Fail
/// CTRL-FAIL-20  Custom checkbox, different name: visible "Keep me updated", name "Newsletter" → BB40121 Fail
/// CTRL-FAIL-21  Wheel picker, visible text not linked: visible "Shirt size", name missing → BB40311 Fail
/// CTRL-FAIL-22  Wheel date picker, visible text not linked: visible "Pickup time", name missing → BB40311 Fail
/// CTRL-FAIL-23  Custom dial, visible text not linked: visible "Room temperature", name missing → BB40311 Fail
/// CTRL-FAIL-24  Signature pad, visible text not linked: visible "Signature", name missing → BB40311 Fail
/// CTRL-FAIL-25  Page control, visible text not linked: visible "Photo gallery", name missing → BB40311 Fail
/// CTRL-FAIL-26  Search bar, nothing beside it, no name: visible none, name missing → BB40311 Fail
/// CTRL-FAIL-27  System search field, visible text not linked: visible "Find a store", name missing → BB40311 Fail
/// CTRL-FAIL-28  Tappable shape, no role, no name: visible none, name missing → BB40311 Fail
/// CTRL-FAIL-29  Wheel picker, different name: visible "Meal type", name "Food choice" → BB40121 Fail
/// CTRL-FAIL-30  Wheel date picker, different name: visible "Reminder time", name "Clock setting" → BB40121 Fail
/// CTRL-FAIL-31  Custom dial, different name: visible "Oven heat", name "Power" → BB40121 Fail
/// CTRL-FAIL-32  Signature pad, different name: visible "Sign here", name "Drawing area" → BB40121 Fail
/// CTRL-FAIL-33  Page control, different name: visible "Welcome tour", name "Slides" → BB40121 Fail
/// CTRL-FAIL-34  Search bar, different name: visible "Search orders", name "Filter list" → BB40121 Fail
/// CTRL-FAIL-35  System search field, different name: visible "Find a branch", name "Lookup" → BB40121 Fail
final class AccessibleInteractiveControlFailViewController: UIViewController, UITextFieldDelegate, UISearchBarDelegate {

    private let stack = UIStackView()
    private let toast = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Control names: fail"
        view.backgroundColor = .systemBackground
        buildLayout()
        addCases1()
        addCases2()
        addCases3()
        addCases4()
        addCases5()
    }

    // MARK: - Cases, part 1

    private func addCases1() {
        // CTRL-FAIL-01 → BB40311 Fail
        let toggle01 = makeSwitch("CTRL-FAIL-01")
        addCase("01  Switch, nothing beside it, no name", [toggle01])

        // CTRL-FAIL-02 → BB40311 Fail
        let toggle02 = makeSwitch("CTRL-FAIL-02")
        addCase("02  Switch, visible text not linked", [visibleText("Dark mode"), toggle02])

        // CTRL-FAIL-03 → BB40311 Fail
        let slider03 = makeSlider("CTRL-FAIL-03")
        addCase("03  Slider, nothing beside it, no name", [slider03])

        // CTRL-FAIL-04 → BB40311 Fail
        let slider04 = makeSlider("CTRL-FAIL-04")
        addCase("04  Slider, visible text not linked", [visibleText("Text size"), slider04])

        // CTRL-FAIL-05 → BB40311 Fail
        let field05 = makeField("CTRL-FAIL-05")
        addCase("05  Text field, visible text not linked", [visibleText("Order reference"), field05])

        // CTRL-FAIL-06 → BB40311 Fail
        let field06 = makeField("CTRL-FAIL-06", secure: true)
        addCase("06  Secure field, visible text not linked", [visibleText("Voucher PIN"), field06])

        // CTRL-FAIL-07 → BB40311 Fail
        let textArea07 = makeTextArea("CTRL-FAIL-07")
        addCase("07  Text area, visible text not linked", [visibleText("Delivery notes"), textArea07])
    }

    // MARK: - Cases, part 2

    private func addCases2() {
        // CTRL-FAIL-08 → BB40311 Fail
        let search08 = makeSearchField("CTRL-FAIL-08")
        addCase("08  Search field, drawn icon only", [search08])

        // CTRL-FAIL-09 → BB40311 Fail
        let rating09 = makeRating("CTRL-FAIL-09")
        addCase("09  Star rating, visible text not linked", [visibleText("Rate your stay"), rating09])

        // CTRL-FAIL-10 → BB40311 Fail
        let checkbox10 = makeCheckbox("CTRL-FAIL-10")
        addCase("10  Custom checkbox, visible text not linked", [visibleText("Gift wrap"), checkbox10])

        // CTRL-FAIL-11 → BB40311 Fail
        let slider11 = makeSlider("CTRL-FAIL-11")
        slider11.accessibilityLabel = "   "
        addCase("11  Slider, name is only spaces", [visibleText("Playback speed"), slider11])

        // CTRL-FAIL-12 → BB40121 Fail
        let toggle12 = makeSwitch("CTRL-FAIL-12")
        toggle12.accessibilityLabel = "Network connection"
        addCase("12  Switch, different name", [visibleText("Wi-Fi"), toggle12])

        // CTRL-FAIL-13 → BB40121 Fail
        let toggle13 = makeSwitch("CTRL-FAIL-13")
        toggle13.accessibilityLabel = "Location"
        addCase("13  Switch, shortened name", [visibleText("Share my location"), toggle13])

        // CTRL-FAIL-14 → BB40121 Fail
        let slider14 = makeSlider("CTRL-FAIL-14")
        slider14.accessibilityLabel = "Brightness"
        addCase("14  Slider, different name", [visibleText("Volume"), slider14])
    }

    // MARK: - Cases, part 3

    private func addCases3() {
        // CTRL-FAIL-15 → BB40121 Fail
        let field15 = makeField("CTRL-FAIL-15")
        field15.accessibilityLabel = "Discount voucher"
        addCase("15  Text field, different name", [visibleText("Promo code"), field15])

        // CTRL-FAIL-16 → BB40121 Fail
        let field16 = makeField("CTRL-FAIL-16", secure: true)
        field16.accessibilityLabel = "Secret number"
        addCase("16  Secure field, different name", [visibleText("Safe PIN"), field16])

        // CTRL-FAIL-17 → BB40121 Fail
        let textArea17 = makeTextArea("CTRL-FAIL-17")
        textArea17.accessibilityLabel = "Comments"
        addCase("17  Text area, different name", [visibleText("Gift message"), textArea17])

        // CTRL-FAIL-18 → BB40121 Fail
        let search18 = makeSearchField("CTRL-FAIL-18", placeholder: "Search products")
        search18.accessibilityLabel = "Find items"
        addCase("18  Search field, name differs from placeholder", [search18])

        // CTRL-FAIL-19 → BB40121 Fail
        let rating19 = makeRating("CTRL-FAIL-19")
        rating19.accessibilityLabel = "Score"
        addCase("19  Star rating, different name", [visibleText("Rate your driver"), rating19])

        // CTRL-FAIL-20 → BB40121 Fail
        let checkbox20 = makeCheckbox("CTRL-FAIL-20", text: "Keep me updated")
        checkbox20.accessibilityLabel = "Newsletter"
        addCase("20  Custom checkbox, different name", [checkbox20])

        // CTRL-FAIL-21 → BB40311 Fail
        let wheel21 = makeWheelPicker("CTRL-FAIL-21")
        addCase("21  Wheel picker, visible text not linked", [visibleText("Shirt size"), wheel21])
    }

    // MARK: - Cases, part 4

    private func addCases4() {
        // CTRL-FAIL-22 → BB40311 Fail
        let datePicker22 = makeDateWheels("CTRL-FAIL-22")
        addCase("22  Wheel date picker, visible text not linked", [visibleText("Pickup time"), datePicker22])

        // CTRL-FAIL-23 → BB40311 Fail
        let dial23 = makeDial("CTRL-FAIL-23")
        addCase("23  Custom dial, visible text not linked", [visibleText("Room temperature"), dial23])

        // CTRL-FAIL-24 → BB40311 Fail
        let pad24 = makeSignaturePad("CTRL-FAIL-24")
        addCase("24  Signature pad, visible text not linked", [visibleText("Signature"), pad24])

        // CTRL-FAIL-25 → BB40311 Fail
        let pageControl25 = makePageControl("CTRL-FAIL-25")
        addCase("25  Page control, visible text not linked", [visibleText("Photo gallery"), pageControl25])

        // CTRL-FAIL-26 → BB40311 Fail
        let searchBar26 = makeSearchBar("CTRL-FAIL-26")
        addCase("26  Search bar, nothing beside it, no name", [searchBar26])

        // CTRL-FAIL-27 → BB40311 Fail
        let searchField27 = makeSystemSearchField("CTRL-FAIL-27")
        addCase("27  System search field, visible text not linked", [visibleText("Find a store"), searchField27])

        // CTRL-FAIL-28 → BB40311 Fail
        let shape28 = makeTappableShape("CTRL-FAIL-28")
        addCase("28  Tappable shape, no role, no name", [shape28])
    }

    // MARK: - Cases, part 5

    private func addCases5() {
        // CTRL-FAIL-29 → BB40121 Fail
        let wheel29 = makeWheelPicker("CTRL-FAIL-29")
        wheel29.accessibilityLabel = "Food choice"
        addCase("29  Wheel picker, different name", [visibleText("Meal type"), wheel29])

        // CTRL-FAIL-30 → BB40121 Fail
        let datePicker30 = makeDateWheels("CTRL-FAIL-30")
        datePicker30.accessibilityLabel = "Clock setting"
        addCase("30  Wheel date picker, different name", [visibleText("Reminder time"), datePicker30])

        // CTRL-FAIL-31 → BB40121 Fail
        let dial31 = makeDial("CTRL-FAIL-31")
        dial31.accessibilityLabel = "Power"
        addCase("31  Custom dial, different name", [visibleText("Oven heat"), dial31])

        // CTRL-FAIL-32 → BB40121 Fail
        let pad32 = makeSignaturePad("CTRL-FAIL-32")
        pad32.accessibilityLabel = "Drawing area"
        addCase("32  Signature pad, different name", [visibleText("Sign here"), pad32])

        // CTRL-FAIL-33 → BB40121 Fail
        let pageControl33 = makePageControl("CTRL-FAIL-33")
        pageControl33.accessibilityLabel = "Slides"
        addCase("33  Page control, different name", [visibleText("Welcome tour"), pageControl33])

        // CTRL-FAIL-34 → BB40121 Fail
        let searchBar34 = makeSearchBar("CTRL-FAIL-34", placeholder: "Search orders")
        searchBar34.searchTextField.accessibilityLabel = "Filter list"
        addCase("34  Search bar, different name", [searchBar34])

        // CTRL-FAIL-35 → BB40121 Fail
        let searchField35 = makeSystemSearchField("CTRL-FAIL-35")
        searchField35.accessibilityLabel = "Lookup"
        addCase("35  System search field, different name", [visibleText("Find a branch"), searchField35])
    }

    // MARK: - Control factories (none of these set a name)

    private func makeSwitch(_ id: String) -> UISwitch {
        let control = UISwitch()
        control.accessibilityIdentifier = id
        control.addTarget(self, action: #selector(settingChanged), for: .valueChanged)
        return control
    }

    private func makeSlider(_ id: String) -> UISlider {
        let control = UISlider()
        control.value = 0.5
        control.accessibilityIdentifier = id
        control.addTarget(self, action: #selector(levelChanged), for: .valueChanged)
        control.widthAnchor.constraint(equalToConstant: 280).isActive = true
        return control
    }

    private func makeField(_ id: String, secure: Bool = false) -> UITextField {
        let field = UITextField()
        field.isSecureTextEntry = secure
        field.accessibilityIdentifier = id
        field.layer.borderWidth = 1
        field.layer.borderColor = UIColor.label.cgColor
        field.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 10, height: 44))
        field.leftViewMode = .always
        field.returnKeyType = .done
        field.delegate = self
        field.heightAnchor.constraint(equalToConstant: 44).isActive = true
        field.widthAnchor.constraint(equalToConstant: 280).isActive = true
        return field
    }

    private func makeSearchField(_ id: String, placeholder: String? = nil) -> UITextField {
        let field = makeField(id)
        field.placeholder = placeholder
        field.accessibilityTraits.insert(.searchField)
        let icon = UIImageView(image: ICFailDrawnIcon.magnifier())
        icon.tintColor = .label
        icon.contentMode = .center
        icon.isAccessibilityElement = false
        icon.frame = CGRect(x: 0, y: 0, width: 40, height: 44)
        field.leftView = icon
        return field
    }

    private func makeTextArea(_ id: String) -> UITextView {
        let area = UITextView()
        area.font = .preferredFont(forTextStyle: .body)
        area.isScrollEnabled = false
        area.accessibilityIdentifier = id
        area.layer.borderWidth = 1
        area.layer.borderColor = UIColor.label.cgColor
        area.heightAnchor.constraint(equalToConstant: 80).isActive = true
        area.widthAnchor.constraint(equalToConstant: 280).isActive = true
        return area
    }

    private func makeRating(_ id: String) -> ICFailStarRatingControl {
        let control = ICFailStarRatingControl()
        control.accessibilityIdentifier = id
        control.addTarget(self, action: #selector(ratingChanged), for: .valueChanged)
        return control
    }

    private func makeCheckbox(_ id: String, text: String? = nil) -> ICFailCheckboxControl {
        let control = ICFailCheckboxControl(text: text)
        control.accessibilityIdentifier = id
        control.addTarget(self, action: #selector(settingChanged), for: .valueChanged)
        return control
    }

    private func makeWheelPicker(_ id: String) -> ICFailWheelPicker {
        let picker = ICFailWheelPicker()
        picker.accessibilityIdentifier = id
        picker.onChange = { [weak self] in self?.show("Choice changed", announce: false) }
        picker.heightAnchor.constraint(equalToConstant: 120).isActive = true
        picker.widthAnchor.constraint(equalToConstant: 280).isActive = true
        return picker
    }

    /// The hour and minute wheels cannot be named one by one, so the name goes on the
    /// picker, which is a semantic group. VoiceOver reads it on entering the group.
    private func makeDateWheels(_ id: String) -> UIDatePicker {
        let picker = UIDatePicker()
        picker.datePickerMode = .time
        picker.preferredDatePickerStyle = .wheels
        picker.accessibilityContainerType = .semanticGroup
        picker.accessibilityIdentifier = id
        picker.addTarget(self, action: #selector(timeChanged), for: .valueChanged)
        picker.heightAnchor.constraint(equalToConstant: 140).isActive = true
        return picker
    }

    private func makeDial(_ id: String) -> ICFailDialControl {
        let control = ICFailDialControl()
        control.accessibilityIdentifier = id
        control.addTarget(self, action: #selector(dialChanged), for: .valueChanged)
        return control
    }

    private func makeSignaturePad(_ id: String) -> ICFailSignaturePadControl {
        let control = ICFailSignaturePadControl()
        control.accessibilityIdentifier = id
        return control
    }

    private func makePageControl(_ id: String) -> UIPageControl {
        let control = UIPageControl()
        control.numberOfPages = 4
        control.pageIndicatorTintColor = .secondaryLabel
        control.currentPageIndicatorTintColor = .label
        control.accessibilityIdentifier = id
        control.addTarget(self, action: #selector(pageChanged), for: .valueChanged)
        return control
    }

    /// VoiceOver focuses the field inside the bar, so the ID and the name go on that field.
    private func makeSearchBar(_ id: String, placeholder: String? = nil) -> UISearchBar {
        let bar = UISearchBar()
        bar.searchBarStyle = .minimal
        bar.placeholder = placeholder
        bar.delegate = self
        bar.searchTextField.accessibilityIdentifier = id
        bar.widthAnchor.constraint(equalToConstant: 300).isActive = true
        return bar
    }

    private func makeSystemSearchField(_ id: String) -> UISearchTextField {
        let field = UISearchTextField()
        field.delegate = self
        field.accessibilityIdentifier = id
        field.heightAnchor.constraint(equalToConstant: 44).isActive = true
        field.widthAnchor.constraint(equalToConstant: 280).isActive = true
        return field
    }

    private func makeTappableShape(_ id: String) -> UIView {
        let shape = UIView()
        shape.backgroundColor = .label
        shape.layer.cornerRadius = 22
        shape.isAccessibilityElement = true
        shape.accessibilityIdentifier = id
        shape.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(shapeTapped)))
        shape.widthAnchor.constraint(equalToConstant: 44).isActive = true
        shape.heightAnchor.constraint(equalToConstant: 44).isActive = true
        return shape
    }

    // MARK: - Screen helpers

    private func buildLayout() {
        let scroll = UIScrollView()
        scroll.keyboardDismissMode = .interactive
        scroll.translatesAutoresizingMaskIntoConstraints = false
        stack.axis = .vertical
        stack.spacing = 28
        stack.alignment = .leading
        stack.translatesAutoresizingMaskIntoConstraints = false
        toast.textColor = .white
        toast.backgroundColor = .black
        toast.textAlignment = .center
        toast.isHidden = true
        toast.isAccessibilityElement = false   // already announced
        toast.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scroll)
        view.addSubview(toast)
        scroll.addSubview(stack)
        NSLayoutConstraint.activate([
            scroll.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scroll.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scroll.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scroll.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            stack.topAnchor.constraint(equalTo: scroll.contentLayoutGuide.topAnchor, constant: 16),
            stack.bottomAnchor.constraint(equalTo: scroll.contentLayoutGuide.bottomAnchor, constant: -80),
            stack.leadingAnchor.constraint(equalTo: scroll.contentLayoutGuide.leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: scroll.contentLayoutGuide.trailingAnchor, constant: -16),
            stack.widthAnchor.constraint(equalTo: scroll.frameLayoutGuide.widthAnchor, constant: -32),
            toast.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            toast.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            toast.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -16),
            toast.heightAnchor.constraint(equalToConstant: 48)
        ])
    }

    private func addCase(_ caption: String, _ views: [UIView]) {
        let label = UILabel()
        label.text = caption
        label.font = .preferredFont(forTextStyle: .caption1)
        label.numberOfLines = 0
        label.isAccessibilityElement = false
        let row = UIStackView(arrangedSubviews: [label] + views)
        row.axis = .vertical
        row.spacing = 8
        row.alignment = .leading
        stack.addArrangedSubview(row)
    }

    private func visibleText(_ text: String) -> UILabel {
        let label = UILabel()
        label.text = text
        label.font = .preferredFont(forTextStyle: .body)
        label.numberOfLines = 0
        return label
    }

    @objc private func settingChanged() { show("Setting changed") }
    @objc private func ratingChanged() { show("Rating changed") }
    @objc private func shapeTapped() { show("Shape tapped") }
    // VoiceOver already reads these new values, so these are visual only.
    @objc private func timeChanged() { show("Time changed", announce: false) }
    @objc private func dialChanged() { show("Dial changed", announce: false) }
    @objc private func pageChanged() { show("Page changed", announce: false) }
    @objc private func levelChanged() { show("Level changed", announce: false) }

    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        show("Text saved")
        return true
    }

    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        searchBar.resignFirstResponder()
        show("Text saved")
    }

    private func show(_ message: String, announce: Bool = true) {
        toast.text = message
        toast.isHidden = false
        if announce {
            UIAccessibility.post(notification: .announcement, argument: message)
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) { [weak self] in
            if self?.toast.text == message { self?.toast.isHidden = true }
        }
    }
}

// MARK: - Custom controls (private to this file)

/// Adjustable rating. It has a value but no name; each case sets the name.
private final class ICFailStarRatingControl: UIControl {

    private var rating = 3 { didSet { refresh() } }
    private let icons = (0..<5).map { _ in UIImageView() }

    override init(frame: CGRect) {
        super.init(frame: frame)
        let row = UIStackView(arrangedSubviews: icons)
        row.isUserInteractionEnabled = false
        row.translatesAutoresizingMaskIntoConstraints = false
        addSubview(row)
        for icon in icons {
            icon.tintColor = .label
            icon.contentMode = .center
            icon.widthAnchor.constraint(equalToConstant: 44).isActive = true
            icon.heightAnchor.constraint(equalToConstant: 44).isActive = true
        }
        NSLayoutConstraint.activate([
            row.topAnchor.constraint(equalTo: topAnchor),
            row.bottomAnchor.constraint(equalTo: bottomAnchor),
            row.leadingAnchor.constraint(equalTo: leadingAnchor),
            row.trailingAnchor.constraint(equalTo: trailingAnchor)
        ])
        isAccessibilityElement = true
        accessibilityTraits = .adjustable
        refresh()
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) is not used") }

    private func refresh() {
        for (index, icon) in icons.enumerated() {
            icon.image = ICFailDrawnIcon.star(filled: index < rating)
        }
        accessibilityValue = "\(rating) of 5"
    }

    private func change(to newValue: Int) {
        let clamped = min(5, max(1, newValue))
        guard clamped != rating else { return }
        rating = clamped
        sendActions(for: .valueChanged)
    }

    override func endTracking(_ touch: UITouch?, with event: UIEvent?) {
        super.endTracking(touch, with: event)
        if let x = touch?.location(in: self).x { change(to: Int(x / 44) + 1) }
    }

    override func accessibilityIncrement() { change(to: rating + 1) }
    override func accessibilityDecrement() { change(to: rating - 1) }
}

/// Custom checkbox with the same traits as UISwitch, so it is not a button.
private final class ICFailCheckboxControl: UIControl {

    private var isOn = false { didSet { refresh() } }
    private let icon = UIImageView()

    init(text: String?) {
        super.init(frame: .zero)
        icon.tintColor = .label
        let row = UIStackView(arrangedSubviews: [icon])
        row.spacing = 12
        row.alignment = .center
        row.isUserInteractionEnabled = false
        row.translatesAutoresizingMaskIntoConstraints = false
        if let text {
            let label = UILabel()
            label.text = text
            label.font = .preferredFont(forTextStyle: .body)
            row.addArrangedSubview(label)
        }
        addSubview(row)
        NSLayoutConstraint.activate([
            row.leadingAnchor.constraint(equalTo: leadingAnchor),
            row.trailingAnchor.constraint(lessThanOrEqualTo: trailingAnchor),
            row.centerYAnchor.constraint(equalTo: centerYAnchor),
            heightAnchor.constraint(greaterThanOrEqualToConstant: 44),
            heightAnchor.constraint(greaterThanOrEqualTo: row.heightAnchor),
            widthAnchor.constraint(greaterThanOrEqualToConstant: 44)
        ])
        isAccessibilityElement = true
        accessibilityTraits = UISwitch().accessibilityTraits
        addTarget(self, action: #selector(flip), for: .touchUpInside)
        refresh()
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) is not used") }

    private func refresh() {
        icon.image = ICFailDrawnIcon.box(checked: isOn)
        accessibilityValue = isOn ? "1" : "0"   // same values as UISwitch
    }

    @objc private func flip() {
        isOn.toggle()
        sendActions(for: .valueChanged)
    }

    override func accessibilityActivate() -> Bool {
        flip()
        return true
    }
}

/// One-wheel picker. VoiceOver focuses the wheel, not the picker view, so the picker's
/// accessibilityLabel is passed to the wheel through UIPickerViewAccessibilityDelegate.
private final class ICFailWheelPicker: UIPickerView, UIPickerViewDataSource, UIPickerViewAccessibilityDelegate {

    var onChange: (() -> Void)?

    override init(frame: CGRect) {
        super.init(frame: frame)
        dataSource = self
        delegate = self
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) is not used") }

    func numberOfComponents(in pickerView: UIPickerView) -> Int { 1 }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int { 4 }

    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        "Choice \(row + 1)"
    }

    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        onChange?()
    }

    func pickerView(_ pickerView: UIPickerView, accessibilityLabelForComponent component: Int) -> String? {
        accessibilityLabel
    }
}

/// Drawn dial (0 to 10). Drag up or down to turn it. It has a value but no name.
private final class ICFailDialControl: UIControl {

    private var level = 5 { didSet { refresh() } }
    private var startLevel = 5
    private var startY: CGFloat = 0

    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .clear
        contentMode = .redraw
        widthAnchor.constraint(equalToConstant: 80).isActive = true
        heightAnchor.constraint(equalToConstant: 80).isActive = true
        isAccessibilityElement = true
        accessibilityTraits = .adjustable
        refresh()
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) is not used") }

    private func refresh() {
        accessibilityValue = "\(level) of 10"
        setNeedsDisplay()
    }

    private func change(to newLevel: Int) {
        let clamped = min(10, max(0, newLevel))
        guard clamped != level else { return }
        level = clamped
        sendActions(for: .valueChanged)
    }

    override func draw(_ rect: CGRect) {
        UIColor.label.setStroke()
        let ring = UIBezierPath(ovalIn: bounds.insetBy(dx: 2, dy: 2))
        ring.lineWidth = 3
        ring.stroke()
        let angle = CGFloat(level - 5) * 27 * .pi / 180
        let hand = UIBezierPath()
        hand.move(to: CGPoint(x: bounds.midX + 10 * sin(angle), y: bounds.midY - 10 * cos(angle)))
        hand.addLine(to: CGPoint(x: bounds.midX + 34 * sin(angle), y: bounds.midY - 34 * cos(angle)))
        hand.lineWidth = 4
        hand.stroke()
    }

    override func beginTracking(_ touch: UITouch, with event: UIEvent?) -> Bool {
        startY = touch.location(in: self).y
        startLevel = level
        return true
    }

    override func continueTracking(_ touch: UITouch, with event: UIEvent?) -> Bool {
        change(to: startLevel + Int((startY - touch.location(in: self).y) / 12))
        return true
    }

    override func accessibilityIncrement() { change(to: level + 1) }
    override func accessibilityDecrement() { change(to: level - 1) }
}

/// Drawing area that takes direct touch. It has a value but no name.
private final class ICFailSignaturePadControl: UIControl {

    private let path = UIBezierPath()

    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .clear
        clipsToBounds = true
        layer.borderWidth = 1
        layer.borderColor = UIColor.label.cgColor
        path.lineWidth = 2
        widthAnchor.constraint(equalToConstant: 280).isActive = true
        heightAnchor.constraint(equalToConstant: 100).isActive = true
        isAccessibilityElement = true
        accessibilityTraits = .allowsDirectInteraction
        accessibilityValue = "Empty"
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) is not used") }

    override func draw(_ rect: CGRect) {
        UIColor.label.setStroke()
        path.stroke()
    }

    override func beginTracking(_ touch: UITouch, with event: UIEvent?) -> Bool {
        path.move(to: touch.location(in: self))
        return true
    }

    override func continueTracking(_ touch: UITouch, with event: UIEvent?) -> Bool {
        path.addLine(to: touch.location(in: self))
        accessibilityValue = "Signed"
        setNeedsDisplay()
        return true
    }
}

// MARK: - Drawn icons (SF Symbols would let iOS guess a name)

private enum ICFailDrawnIcon {

    static func star(filled: Bool) -> UIImage {
        draw(28) { _ in
            let path = UIBezierPath()
            for i in 0..<10 {
                let radius: CGFloat = i % 2 == 0 ? 12 : 5
                let angle = CGFloat(i) * .pi / 5 - .pi / 2
                let point = CGPoint(x: 14 + radius * cos(angle), y: 14 + radius * sin(angle))
                if i == 0 { path.move(to: point) } else { path.addLine(to: point) }
            }
            path.close()
            path.lineWidth = 1.5
            path.stroke()
            if filled { path.fill() }
        }
    }

    static func box(checked: Bool) -> UIImage {
        draw(24) { _ in
            let border = UIBezierPath(rect: CGRect(x: 1, y: 1, width: 22, height: 22))
            border.lineWidth = 2
            border.stroke()
            if checked { UIBezierPath(rect: CGRect(x: 6, y: 6, width: 12, height: 12)).fill() }
        }
    }

    static func magnifier() -> UIImage {
        draw(20) { _ in
            let path = UIBezierPath(ovalIn: CGRect(x: 2, y: 2, width: 11, height: 11))
            path.move(to: CGPoint(x: 12, y: 12))
            path.addLine(to: CGPoint(x: 18, y: 18))
            path.lineWidth = 2
            path.stroke()
        }
    }

    private static func draw(_ side: CGFloat, _ actions: (UIGraphicsImageRendererContext) -> Void) -> UIImage {
        UIGraphicsImageRenderer(size: CGSize(width: side, height: side))
            .image(actions: actions)
            .withRenderingMode(.alwaysTemplate)
    }
}
