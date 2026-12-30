import UIKit

/// INTERACTIVE CONTROL NAME: Pass tier (UIKit).
///
/// Switches, sliders, text inputs, search, pickers and custom controls,
/// plus controls that only UIKit has: page control, search bar, system search field.
/// No tabs, buttons or links. WCAG 4.1.2 Name, Role, Value; 2.5.3 Label in Name.
///
/// Expected:
///   BB40051  Verify if accessible name specified for interactive control is descriptive (Validate) × 21
///
/// CTRL-PASS-01  Switch, name from its own text: visible "Dark mode", name "Dark mode" → BB40051 Validate
/// CTRL-PASS-02  Switch, name set with a label: visible "Update apps automatically", name "Update apps automatically" → BB40051 Validate
/// CTRL-PASS-03  Slider, name set with a label: visible "Text size", name "Text size" → BB40051 Validate
/// CTRL-PASS-04  Slider, name starts with visible text: visible "Volume", name "Volume, media" → BB40051 Validate
/// CTRL-PASS-05  Slider, other naming method: visible "Map zoom", name "Map zoom" → BB40051 Validate
/// CTRL-PASS-06  Slider, drawn icon, name set: visible none, name "Screen brightness" → BB40051 Validate
/// CTRL-PASS-07  Text field, name set: visible "Order reference", name "Order reference" → BB40051 Validate
/// CTRL-PASS-08  Text field, name adds required: visible "Table number", name "Table number, required" → BB40051 Validate
/// CTRL-PASS-09  Secure field, name set: visible "Voucher PIN", name "Voucher PIN" → BB40051 Validate
/// CTRL-PASS-10  Text area, name set: visible "Delivery notes", name "Delivery notes" → BB40051 Validate
/// CTRL-PASS-11  Search field, name matches placeholder: visible "Search products", name "Search products" → BB40051 Validate
/// CTRL-PASS-12  Star rating, name set: visible "Rate your stay", name "Rate your stay" → BB40051 Validate
/// CTRL-PASS-13  Custom checkbox, name set: visible "Gift wrap", name "Gift wrap" → BB40051 Validate
/// CTRL-PASS-14  Custom checkbox, name adds detail: visible "Keep me updated", name "Keep me updated by email" → BB40051 Validate
/// CTRL-PASS-15  Wheel picker, name set: visible "Shirt size", name "Shirt size" → BB40051 Validate
/// CTRL-PASS-16  Wheel date picker, name set: visible "Pickup time", name "Pickup time" → BB40051 Validate
/// CTRL-PASS-17  Custom dial, name set: visible "Room temperature", name "Room temperature" → BB40051 Validate
/// CTRL-PASS-18  Signature pad, name set: visible "Sign here", name "Sign here with your finger" → BB40051 Validate
/// CTRL-PASS-19  Page control, name set: visible "Welcome tour", name "Welcome tour" → BB40051 Validate
/// CTRL-PASS-20  Search bar, name set: visible "Search orders", name "Search orders" → BB40051 Validate
/// CTRL-PASS-21  System search field, name set: visible "Find a store", name "Find a store" → BB40051 Validate
final class AccessibleInteractiveControlPassViewController: UIViewController, UITextFieldDelegate, UISearchBarDelegate {

    private let stack = UIStackView()
    private let toast = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Control names: pass"
        view.backgroundColor = .systemBackground
        buildLayout()
        addCases1()
        addCases2()
        addCases3()
    }

    // MARK: - Cases, part 1

    private func addCases1() {
        // CTRL-PASS-01 → BB40051 Validate
        let toggle01 = makeSwitch("CTRL-PASS-01")
        toggle01.accessibilityLabel = "Dark mode"
        addCase("01  Switch, name from its own text", [visibleText("Dark mode"), toggle01])

        // CTRL-PASS-02 → BB40051 Validate
        let toggle02 = makeSwitch("CTRL-PASS-02")
        toggle02.accessibilityLabel = "Update apps automatically"
        addCase("02  Switch, name set with a label", [visibleText("Update apps automatically"), toggle02])

        // CTRL-PASS-03 → BB40051 Validate
        let slider03 = makeSlider("CTRL-PASS-03")
        slider03.accessibilityLabel = "Text size"
        addCase("03  Slider, name set with a label", [visibleText("Text size"), slider03])

        // CTRL-PASS-04 → BB40051 Validate
        let slider04 = makeSlider("CTRL-PASS-04")
        slider04.accessibilityLabel = "Volume, media"
        addCase("04  Slider, name starts with visible text", [visibleText("Volume"), slider04])

        // CTRL-PASS-05 → BB40051 Validate
        let slider05 = makeSlider("CTRL-PASS-05")
        slider05.accessibilityAttributedLabel = NSAttributedString(string: "Map zoom")
        addCase("05  Slider, other naming method", [visibleText("Map zoom"), slider05])

        // CTRL-PASS-06 → BB40051 Validate
        let slider06 = makeSlider("CTRL-PASS-06")
        slider06.accessibilityLabel = "Screen brightness"
        addCase("06  Slider, drawn icon, name set", [ringIcon(), slider06])

        // CTRL-PASS-07 → BB40051 Validate
        let field07 = makeField("CTRL-PASS-07")
        field07.accessibilityLabel = "Order reference"
        addCase("07  Text field, name set", [visibleText("Order reference"), field07])
    }

    // MARK: - Cases, part 2

    private func addCases2() {
        // CTRL-PASS-08 → BB40051 Validate
        let field08 = makeField("CTRL-PASS-08")
        field08.accessibilityLabel = "Table number, required"
        addCase("08  Text field, name adds required", [visibleText("Table number"), field08])

        // CTRL-PASS-09 → BB40051 Validate
        let field09 = makeField("CTRL-PASS-09", secure: true)
        field09.accessibilityLabel = "Voucher PIN"
        addCase("09  Secure field, name set", [visibleText("Voucher PIN"), field09])

        // CTRL-PASS-10 → BB40051 Validate
        let textArea10 = makeTextArea("CTRL-PASS-10")
        textArea10.accessibilityLabel = "Delivery notes"
        addCase("10  Text area, name set", [visibleText("Delivery notes"), textArea10])

        // CTRL-PASS-11 → BB40051 Validate
        let search11 = makeSearchField("CTRL-PASS-11", placeholder: "Search products")
        search11.accessibilityLabel = "Search products"
        addCase("11  Search field, name matches placeholder", [search11])

        // CTRL-PASS-12 → BB40051 Validate
        let rating12 = makeRating("CTRL-PASS-12")
        rating12.accessibilityLabel = "Rate your stay"
        addCase("12  Star rating, name set", [visibleText("Rate your stay"), rating12])

        // CTRL-PASS-13 → BB40051 Validate
        let checkbox13 = makeCheckbox("CTRL-PASS-13", text: "Gift wrap")
        checkbox13.accessibilityLabel = "Gift wrap"
        addCase("13  Custom checkbox, name set", [checkbox13])

        // CTRL-PASS-14 → BB40051 Validate
        let checkbox14 = makeCheckbox("CTRL-PASS-14", text: "Keep me updated")
        checkbox14.accessibilityLabel = "Keep me updated by email"
        addCase("14  Custom checkbox, name adds detail", [checkbox14])
    }

    // MARK: - Cases, part 3

    private func addCases3() {
        // CTRL-PASS-15 → BB40051 Validate
        let wheel15 = makeWheelPicker("CTRL-PASS-15")
        wheel15.accessibilityLabel = "Shirt size"
        addCase("15  Wheel picker, name set", [visibleText("Shirt size"), wheel15])

        // CTRL-PASS-16 → BB40051 Validate
        let datePicker16 = makeDateWheels("CTRL-PASS-16")
        datePicker16.accessibilityLabel = "Pickup time"
        addCase("16  Wheel date picker, name set", [visibleText("Pickup time"), datePicker16])

        // CTRL-PASS-17 → BB40051 Validate
        let dial17 = makeDial("CTRL-PASS-17")
        dial17.accessibilityLabel = "Room temperature"
        addCase("17  Custom dial, name set", [visibleText("Room temperature"), dial17])

        // CTRL-PASS-18 → BB40051 Validate
        let pad18 = makeSignaturePad("CTRL-PASS-18")
        pad18.accessibilityLabel = "Sign here with your finger"
        addCase("18  Signature pad, name set", [visibleText("Sign here"), pad18])

        // CTRL-PASS-19 → BB40051 Validate
        let pageControl19 = makePageControl("CTRL-PASS-19")
        pageControl19.accessibilityLabel = "Welcome tour"
        addCase("19  Page control, name set", [visibleText("Welcome tour"), pageControl19])

        // CTRL-PASS-20 → BB40051 Validate
        let searchBar20 = makeSearchBar("CTRL-PASS-20", placeholder: "Search orders")
        searchBar20.searchTextField.accessibilityLabel = "Search orders"
        addCase("20  Search bar, name set", [searchBar20])

        // CTRL-PASS-21 → BB40051 Validate
        let searchField21 = makeSystemSearchField("CTRL-PASS-21")
        searchField21.accessibilityLabel = "Find a store"
        addCase("21  System search field, name set", [visibleText("Find a store"), searchField21])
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
        let icon = UIImageView(image: ICPassDrawnIcon.magnifier())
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

    private func makeRating(_ id: String) -> ICPassStarRatingControl {
        let control = ICPassStarRatingControl()
        control.accessibilityIdentifier = id
        control.addTarget(self, action: #selector(ratingChanged), for: .valueChanged)
        return control
    }

    private func makeCheckbox(_ id: String, text: String? = nil) -> ICPassCheckboxControl {
        let control = ICPassCheckboxControl(text: text)
        control.accessibilityIdentifier = id
        control.addTarget(self, action: #selector(settingChanged), for: .valueChanged)
        return control
    }

    private func makeWheelPicker(_ id: String) -> ICPassWheelPicker {
        let picker = ICPassWheelPicker()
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

    private func makeDial(_ id: String) -> ICPassDialControl {
        let control = ICPassDialControl()
        control.accessibilityIdentifier = id
        control.addTarget(self, action: #selector(dialChanged), for: .valueChanged)
        return control
    }

    private func makeSignaturePad(_ id: String) -> ICPassSignaturePadControl {
        let control = ICPassSignaturePadControl()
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

    private func ringIcon() -> UIImageView {
        let icon = UIImageView(image: ICPassDrawnIcon.ring())
        icon.tintColor = .label
        icon.isAccessibilityElement = false
        return icon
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
private final class ICPassStarRatingControl: UIControl {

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
            icon.image = ICPassDrawnIcon.star(filled: index < rating)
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
private final class ICPassCheckboxControl: UIControl {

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
        icon.image = ICPassDrawnIcon.box(checked: isOn)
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
private final class ICPassWheelPicker: UIPickerView, UIPickerViewDataSource, UIPickerViewAccessibilityDelegate {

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
private final class ICPassDialControl: UIControl {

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
private final class ICPassSignaturePadControl: UIControl {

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

private enum ICPassDrawnIcon {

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

    static func ring() -> UIImage {
        draw(24) { _ in
            let path = UIBezierPath(ovalIn: CGRect(x: 3, y: 3, width: 18, height: 18))
            path.lineWidth = 3
            path.stroke()
        }
    }

    private static func draw(_ side: CGFloat, _ actions: (UIGraphicsImageRendererContext) -> Void) -> UIImage {
        UIGraphicsImageRenderer(size: CGSize(width: side, height: side))
            .image(actions: actions)
            .withRenderingMode(.alwaysTemplate)
    }
}
