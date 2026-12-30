import UIKit

/// INTERACTIVE CONTROL NAME: Partial tier (UIKit).
///
/// Switches, sliders, text inputs, search, pickers and custom controls,
/// plus controls that only UIKit has: page control, search bar, system search field.
/// No tabs, buttons or links. WCAG 4.1.2 Name, Role, Value; 2.5.3 Label in Name.
///
/// Expected:
///   BB40311  Missing accessible name for interactive control (Fail) × 9
///   BB40121  Accessible name for interactive control and its visual label don't match (Fail) × 8
///   BB40051  Verify if accessible name specified for interactive control is descriptive (Validate) × 17
///
/// CTRL-PART-01-PASS  Switch, name matches: visible "Dark mode", name "Dark mode" → BB40051 Validate
/// CTRL-PART-02-FAIL  Switch, visible text not linked: visible "Dark mode", name missing → BB40311 Fail
/// CTRL-PART-03-PASS  Slider, name matches: visible "Text size", name "Text size" → BB40051 Validate
/// CTRL-PART-04-FAIL  Slider, visible text not linked: visible "Text size", name missing → BB40311 Fail
/// CTRL-PART-05-PASS  Text field, name matches: visible "Order reference", name "Order reference" → BB40051 Validate
/// CTRL-PART-06-FAIL  Text field, visible text not linked: visible "Order reference", name missing → BB40311 Fail
/// CTRL-PART-07-PASS  Star rating, name matches: visible "Rate your stay", name "Rate your stay" → BB40051 Validate
/// CTRL-PART-08-FAIL  Star rating, visible text not linked: visible "Rate your stay", name missing → BB40311 Fail
/// CTRL-PART-09-PASS  Switch, name matches: visible "Wi-Fi", name "Wi-Fi" → BB40051 Validate
/// CTRL-PART-10-FAIL  Switch, different name: visible "Wi-Fi", name "Network connection" → BB40121 Fail
/// CTRL-PART-11-PASS  Slider, name matches: visible "Volume", name "Volume" → BB40051 Validate
/// CTRL-PART-12-FAIL  Slider, different name: visible "Volume", name "Brightness" → BB40121 Fail
/// CTRL-PART-13-PASS  Secure field, name matches: visible "Voucher PIN", name "Voucher PIN" → BB40051 Validate
/// CTRL-PART-14-FAIL  Secure field, different name: visible "Voucher PIN", name "Secret number" → BB40121 Fail
/// CTRL-PART-15-PASS  Custom checkbox, name matches: visible "Gift wrap", name "Gift wrap" → BB40051 Validate
/// CTRL-PART-16-FAIL  Custom checkbox, different name: visible "Gift wrap", name "Extra packaging" → BB40121 Fail
/// CTRL-PART-17-PASS  Text area, name matches: visible "Delivery notes", name "Delivery notes" → BB40051 Validate
/// CTRL-PART-18-FAIL  Text area, visible text not linked: visible "Delivery notes", name missing → BB40311 Fail
/// CTRL-PART-19-PASS  Search field, name matches: visible "Search products", name "Search products" → BB40051 Validate
/// CTRL-PART-20-FAIL  Search field, different name: visible "Search products", name "Find items" → BB40121 Fail
/// CTRL-PART-21-PASS  Wheel picker, name matches: visible "Meal type", name "Meal type" → BB40051 Validate
/// CTRL-PART-22-FAIL  Wheel picker, visible text not linked: visible "Meal type", name missing → BB40311 Fail
/// CTRL-PART-23-PASS  Wheel date picker, name matches: visible "Reminder time", name "Reminder time" → BB40051 Validate
/// CTRL-PART-24-FAIL  Wheel date picker, different name: visible "Reminder time", name "Clock setting" → BB40121 Fail
/// CTRL-PART-25-PASS  Custom dial, name matches: visible "Oven heat", name "Oven heat" → BB40051 Validate
/// CTRL-PART-26-FAIL  Custom dial, visible text not linked: visible "Oven heat", name missing → BB40311 Fail
/// CTRL-PART-27-PASS  Signature pad, name matches: visible "Sign here", name "Sign here" → BB40051 Validate
/// CTRL-PART-28-FAIL  Signature pad, different name: visible "Sign here", name "Drawing area" → BB40121 Fail
/// CTRL-PART-29-PASS  Page control, name matches: visible "Welcome tour", name "Welcome tour" → BB40051 Validate
/// CTRL-PART-30-FAIL  Page control, visible text not linked: visible "Welcome tour", name missing → BB40311 Fail
/// CTRL-PART-31-PASS  Search bar, name matches: visible "Search orders", name "Search orders" → BB40051 Validate
/// CTRL-PART-32-FAIL  Search bar, different name: visible "Search orders", name "Filter list" → BB40121 Fail
/// CTRL-PART-33-PASS  System search field, name matches: visible "Find a branch", name "Find a branch" → BB40051 Validate
/// CTRL-PART-34-FAIL  System search field, visible text not linked: visible "Find a branch", name missing → BB40311 Fail
final class AccessibleInteractiveControlPartialViewController: UIViewController, UITextFieldDelegate, UISearchBarDelegate {

    private let stack = UIStackView()
    private let toast = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Control names: partial"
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
        // CTRL-PART-01-PASS → BB40051 Validate
        let toggle01 = makeSwitch("CTRL-PART-01-PASS")
        toggle01.accessibilityLabel = "Dark mode"
        addCase("01  Switch, name matches", [visibleText("Dark mode"), toggle01])

        // CTRL-PART-02-FAIL → BB40311 Fail
        let toggle02 = makeSwitch("CTRL-PART-02-FAIL")
        addCase("02  Switch, visible text not linked", [visibleText("Dark mode"), toggle02])

        // CTRL-PART-03-PASS → BB40051 Validate
        let slider03 = makeSlider("CTRL-PART-03-PASS")
        slider03.accessibilityLabel = "Text size"
        addCase("03  Slider, name matches", [visibleText("Text size"), slider03])

        // CTRL-PART-04-FAIL → BB40311 Fail
        let slider04 = makeSlider("CTRL-PART-04-FAIL")
        addCase("04  Slider, visible text not linked", [visibleText("Text size"), slider04])

        // CTRL-PART-05-PASS → BB40051 Validate
        let field05 = makeField("CTRL-PART-05-PASS")
        field05.accessibilityLabel = "Order reference"
        addCase("05  Text field, name matches", [visibleText("Order reference"), field05])

        // CTRL-PART-06-FAIL → BB40311 Fail
        let field06 = makeField("CTRL-PART-06-FAIL")
        addCase("06  Text field, visible text not linked", [visibleText("Order reference"), field06])

        // CTRL-PART-07-PASS → BB40051 Validate
        let rating07 = makeRating("CTRL-PART-07-PASS")
        rating07.accessibilityLabel = "Rate your stay"
        addCase("07  Star rating, name matches", [visibleText("Rate your stay"), rating07])
    }

    // MARK: - Cases, part 2

    private func addCases2() {
        // CTRL-PART-08-FAIL → BB40311 Fail
        let rating08 = makeRating("CTRL-PART-08-FAIL")
        addCase("08  Star rating, visible text not linked", [visibleText("Rate your stay"), rating08])

        // CTRL-PART-09-PASS → BB40051 Validate
        let toggle09 = makeSwitch("CTRL-PART-09-PASS")
        toggle09.accessibilityLabel = "Wi-Fi"
        addCase("09  Switch, name matches", [visibleText("Wi-Fi"), toggle09])

        // CTRL-PART-10-FAIL → BB40121 Fail
        let toggle10 = makeSwitch("CTRL-PART-10-FAIL")
        toggle10.accessibilityLabel = "Network connection"
        addCase("10  Switch, different name", [visibleText("Wi-Fi"), toggle10])

        // CTRL-PART-11-PASS → BB40051 Validate
        let slider11 = makeSlider("CTRL-PART-11-PASS")
        slider11.accessibilityLabel = "Volume"
        addCase("11  Slider, name matches", [visibleText("Volume"), slider11])

        // CTRL-PART-12-FAIL → BB40121 Fail
        let slider12 = makeSlider("CTRL-PART-12-FAIL")
        slider12.accessibilityLabel = "Brightness"
        addCase("12  Slider, different name", [visibleText("Volume"), slider12])

        // CTRL-PART-13-PASS → BB40051 Validate
        let field13 = makeField("CTRL-PART-13-PASS", secure: true)
        field13.accessibilityLabel = "Voucher PIN"
        addCase("13  Secure field, name matches", [visibleText("Voucher PIN"), field13])

        // CTRL-PART-14-FAIL → BB40121 Fail
        let field14 = makeField("CTRL-PART-14-FAIL", secure: true)
        field14.accessibilityLabel = "Secret number"
        addCase("14  Secure field, different name", [visibleText("Voucher PIN"), field14])
    }

    // MARK: - Cases, part 3

    private func addCases3() {
        // CTRL-PART-15-PASS → BB40051 Validate
        let checkbox15 = makeCheckbox("CTRL-PART-15-PASS", text: "Gift wrap")
        checkbox15.accessibilityLabel = "Gift wrap"
        addCase("15  Custom checkbox, name matches", [checkbox15])

        // CTRL-PART-16-FAIL → BB40121 Fail
        let checkbox16 = makeCheckbox("CTRL-PART-16-FAIL", text: "Gift wrap")
        checkbox16.accessibilityLabel = "Extra packaging"
        addCase("16  Custom checkbox, different name", [checkbox16])

        // CTRL-PART-17-PASS → BB40051 Validate
        let textArea17 = makeTextArea("CTRL-PART-17-PASS")
        textArea17.accessibilityLabel = "Delivery notes"
        addCase("17  Text area, name matches", [visibleText("Delivery notes"), textArea17])

        // CTRL-PART-18-FAIL → BB40311 Fail
        let textArea18 = makeTextArea("CTRL-PART-18-FAIL")
        addCase("18  Text area, visible text not linked", [visibleText("Delivery notes"), textArea18])

        // CTRL-PART-19-PASS → BB40051 Validate
        let search19 = makeSearchField("CTRL-PART-19-PASS", placeholder: "Search products")
        search19.accessibilityLabel = "Search products"
        addCase("19  Search field, name matches", [search19])

        // CTRL-PART-20-FAIL → BB40121 Fail
        let search20 = makeSearchField("CTRL-PART-20-FAIL", placeholder: "Search products")
        search20.accessibilityLabel = "Find items"
        addCase("20  Search field, different name", [search20])

        // CTRL-PART-21-PASS → BB40051 Validate
        let wheel21 = makeWheelPicker("CTRL-PART-21-PASS")
        wheel21.accessibilityLabel = "Meal type"
        addCase("21  Wheel picker, name matches", [visibleText("Meal type"), wheel21])
    }

    // MARK: - Cases, part 4

    private func addCases4() {
        // CTRL-PART-22-FAIL → BB40311 Fail
        let wheel22 = makeWheelPicker("CTRL-PART-22-FAIL")
        addCase("22  Wheel picker, visible text not linked", [visibleText("Meal type"), wheel22])

        // CTRL-PART-23-PASS → BB40051 Validate
        let datePicker23 = makeDateWheels("CTRL-PART-23-PASS")
        datePicker23.accessibilityLabel = "Reminder time"
        addCase("23  Wheel date picker, name matches", [visibleText("Reminder time"), datePicker23])

        // CTRL-PART-24-FAIL → BB40121 Fail
        let datePicker24 = makeDateWheels("CTRL-PART-24-FAIL")
        datePicker24.accessibilityLabel = "Clock setting"
        addCase("24  Wheel date picker, different name", [visibleText("Reminder time"), datePicker24])

        // CTRL-PART-25-PASS → BB40051 Validate
        let dial25 = makeDial("CTRL-PART-25-PASS")
        dial25.accessibilityLabel = "Oven heat"
        addCase("25  Custom dial, name matches", [visibleText("Oven heat"), dial25])

        // CTRL-PART-26-FAIL → BB40311 Fail
        let dial26 = makeDial("CTRL-PART-26-FAIL")
        addCase("26  Custom dial, visible text not linked", [visibleText("Oven heat"), dial26])

        // CTRL-PART-27-PASS → BB40051 Validate
        let pad27 = makeSignaturePad("CTRL-PART-27-PASS")
        pad27.accessibilityLabel = "Sign here"
        addCase("27  Signature pad, name matches", [visibleText("Sign here"), pad27])

        // CTRL-PART-28-FAIL → BB40121 Fail
        let pad28 = makeSignaturePad("CTRL-PART-28-FAIL")
        pad28.accessibilityLabel = "Drawing area"
        addCase("28  Signature pad, different name", [visibleText("Sign here"), pad28])
    }

    // MARK: - Cases, part 5

    private func addCases5() {
        // CTRL-PART-29-PASS → BB40051 Validate
        let pageControl29 = makePageControl("CTRL-PART-29-PASS")
        pageControl29.accessibilityLabel = "Welcome tour"
        addCase("29  Page control, name matches", [visibleText("Welcome tour"), pageControl29])

        // CTRL-PART-30-FAIL → BB40311 Fail
        let pageControl30 = makePageControl("CTRL-PART-30-FAIL")
        addCase("30  Page control, visible text not linked", [visibleText("Welcome tour"), pageControl30])

        // CTRL-PART-31-PASS → BB40051 Validate
        let searchBar31 = makeSearchBar("CTRL-PART-31-PASS", placeholder: "Search orders")
        searchBar31.searchTextField.accessibilityLabel = "Search orders"
        addCase("31  Search bar, name matches", [searchBar31])

        // CTRL-PART-32-FAIL → BB40121 Fail
        let searchBar32 = makeSearchBar("CTRL-PART-32-FAIL", placeholder: "Search orders")
        searchBar32.searchTextField.accessibilityLabel = "Filter list"
        addCase("32  Search bar, different name", [searchBar32])

        // CTRL-PART-33-PASS → BB40051 Validate
        let searchField33 = makeSystemSearchField("CTRL-PART-33-PASS")
        searchField33.accessibilityLabel = "Find a branch"
        addCase("33  System search field, name matches", [visibleText("Find a branch"), searchField33])

        // CTRL-PART-34-FAIL → BB40311 Fail
        let searchField34 = makeSystemSearchField("CTRL-PART-34-FAIL")
        addCase("34  System search field, visible text not linked", [visibleText("Find a branch"), searchField34])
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
        let icon = UIImageView(image: ICPartialDrawnIcon.magnifier())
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

    private func makeRating(_ id: String) -> ICPartialStarRatingControl {
        let control = ICPartialStarRatingControl()
        control.accessibilityIdentifier = id
        control.addTarget(self, action: #selector(ratingChanged), for: .valueChanged)
        return control
    }

    private func makeCheckbox(_ id: String, text: String? = nil) -> ICPartialCheckboxControl {
        let control = ICPartialCheckboxControl(text: text)
        control.accessibilityIdentifier = id
        control.addTarget(self, action: #selector(settingChanged), for: .valueChanged)
        return control
    }

    private func makeWheelPicker(_ id: String) -> ICPartialWheelPicker {
        let picker = ICPartialWheelPicker()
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

    private func makeDial(_ id: String) -> ICPartialDialControl {
        let control = ICPartialDialControl()
        control.accessibilityIdentifier = id
        control.addTarget(self, action: #selector(dialChanged), for: .valueChanged)
        return control
    }

    private func makeSignaturePad(_ id: String) -> ICPartialSignaturePadControl {
        let control = ICPartialSignaturePadControl()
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
private final class ICPartialStarRatingControl: UIControl {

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
            icon.image = ICPartialDrawnIcon.star(filled: index < rating)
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
private final class ICPartialCheckboxControl: UIControl {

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
        icon.image = ICPartialDrawnIcon.box(checked: isOn)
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
private final class ICPartialWheelPicker: UIPickerView, UIPickerViewDataSource, UIPickerViewAccessibilityDelegate {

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
private final class ICPartialDialControl: UIControl {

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
private final class ICPartialSignaturePadControl: UIControl {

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

private enum ICPartialDrawnIcon {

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
