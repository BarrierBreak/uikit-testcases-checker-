//
//  AccessibleImageDescriptionPassViewController.swift
//  A11yInspect test fixture: image descriptions (UIKit), Pass tier
//

import UIKit

/// WCAG 1.1.1 Non-text Content (A)
///
/// Every case is correct. The scanner should only ask for a check (Validate).
///
///  IMG-PASS-01  Plain image view with an accurate label → BB40045 (Validate)
///  IMG-PASS-02  Accurate label set as an attributed label → BB40045 (Validate)
///  IMG-PASS-03  Accurate label set on the UIImage instead of the view → BB40045 (Validate)
///  IMG-PASS-04  Label gives the figures shown in the bars → BB40045 (Validate)
///  IMG-PASS-05  Label gives the state shown → BB40045 (Validate)
///  IMG-PASS-06  Picture of text, label repeats the text → BB40045 (Validate)
///  IMG-PASS-07  Custom drawn view with the image trait → BB40045 (Validate)
///  IMG-PASS-08  Animated image view, label describes the animation → BB40045 (Validate)
///  IMG-PASS-09  UIImageView subclass that returns its own label → BB40045 (Validate)
///  IMG-PASS-10  Divider hidden with isAccessibilityElement = false → BB40044 (Validate)
///  IMG-PASS-11  Dot pattern hidden by a container with accessibilityElementsHidden → BB40044 (Validate)
///  IMG-PASS-12  Corner shape, never exposed (UIImageView default) → BB40044 (Validate)
///  IMG-PASS-13  Envelope repeats the text beside it, so it is hidden → BB40044 (Validate)
///  IMG-PASS-14  Shape inside a card that VoiceOver reads as one element → BB40044 (Validate)
///
/// Expected counts:
///  BB40044 Verify if the image is decorative (Validate): 5
///  BB40045 Verify if the image has an accurate textual description (Validate): 9
///  BB40126 Non-descriptive Textual description provided for image (Fail): 0
///  Total: 14
final class AccessibleImageDescriptionPassViewController: UIViewController {

    private let stack = UIStackView()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Image Description (Pass)"
        view.backgroundColor = .systemBackground
        setUpLayout()
        addCases()
    }

    // MARK: - Cases

    private func addCases() {
        // MARK: Accurate descriptions

        // IMG-PASS-01 → BB40045 (Validate)
        // Plain image view with an accurate label.
        let case01 = UIImageView(image: ImageArt.house())
        case01.isAccessibilityElement = true
        case01.accessibilityLabel = "House with a red roof and a blue door"
        case01.accessibilityIdentifier = "IMG-PASS-01"
        addCase("01. Plain image view with an accurate label", picture: case01, content: case01)

        // IMG-PASS-02 → BB40045 (Validate)
        // Accurate label set as an attributed label.
        let case02 = UIImageView(image: ImageArt.mountains())
        case02.isAccessibilityElement = true
        case02.accessibilityAttributedLabel = NSAttributedString(string: "Two snow-capped mountains")
        case02.accessibilityIdentifier = "IMG-PASS-02"
        addCase("02. Accurate label set as an attributed label", picture: case02, content: case02)

        // IMG-PASS-03 → BB40045 (Validate)
        // Accurate label set on the UIImage instead of the view.
        let picture03 = ImageArt.snowman()
        picture03.accessibilityLabel = "Snowman wearing a black hat"
        let case03 = UIImageView(image: picture03)
        case03.isAccessibilityElement = true
        case03.accessibilityIdentifier = "IMG-PASS-03"
        addCase("03. Accurate label set on the UIImage instead of the view", picture: case03, content: case03)

        // IMG-PASS-04 → BB40045 (Validate)
        // Label gives the figures shown in the bars.
        let case04 = UIImageView(image: ImageArt.salesBars())
        case04.isAccessibilityElement = true
        case04.accessibilityLabel = "Sales rise from 10 in January to 20 in February and 30 in March"
        case04.accessibilityIdentifier = "IMG-PASS-04"
        addCase("04. Label gives the figures shown in the bars", picture: case04, content: case04)

        // IMG-PASS-05 → BB40045 (Validate)
        // Label gives the state shown.
        let case05 = UIImageView(image: ImageArt.redTrafficLight())
        case05.isAccessibilityElement = true
        case05.accessibilityLabel = "Traffic light showing red"
        case05.accessibilityIdentifier = "IMG-PASS-05"
        addCase("05. Label gives the state shown", picture: case05, content: case05)

        // IMG-PASS-06 → BB40045 (Validate)
        // Picture of text, label repeats the text.
        let case06 = UIImageView(image: ImageArt.saleBanner())
        case06.isAccessibilityElement = true
        case06.accessibilityLabel = "Sale ends Friday"
        case06.accessibilityIdentifier = "IMG-PASS-06"
        addCase("06. Picture of text, label repeats the text", picture: case06, content: case06)

        // IMG-PASS-07 → BB40045 (Validate)
        // Custom drawn view with the image trait.
        let case07 = DrawnPictureView(picture: ImageArt.fish())
        case07.isAccessibilityElement = true
        case07.accessibilityTraits = .image
        case07.accessibilityLabel = "Orange fish facing left"
        case07.accessibilityIdentifier = "IMG-PASS-07"
        addCase("07. Custom drawn view with the image trait", picture: case07, content: case07)

        // IMG-PASS-08 → BB40045 (Validate)
        // Animated image view, label describes the animation.
        let case08 = UIImageView(image: ImageArt.battery(level: 100))
        case08.animationImages = [20, 60, 100].map { ImageArt.battery(level: $0) }
        case08.animationDuration = 3
        case08.animationRepeatCount = 1 // plays once, so XCUITest does not wait for it forever
        case08.isAccessibilityElement = true
        case08.accessibilityLabel = "Battery charging from 20 to 100 percent"
        case08.startAnimating()
        case08.accessibilityIdentifier = "IMG-PASS-08"
        addCase("08. Animated image view, label describes the animation", picture: case08, content: case08)

        // IMG-PASS-09 → BB40045 (Validate)
        // UIImageView subclass that returns its own label.
        let case09 = SelfLabelledImageView(image: ImageArt.japanFlag())
        case09.accessibilityIdentifier = "IMG-PASS-09"
        addCase("09. UIImageView subclass that returns its own label", picture: case09, content: case09)

        // MARK: Decorative pictures, correctly hidden

        // IMG-PASS-10 → BB40044 (Validate)
        // Divider hidden with isAccessibilityElement = false.
        let case10 = UIImageView(image: ImageArt.wave())
        case10.isAccessibilityElement = false
        case10.accessibilityIdentifier = "IMG-PASS-10"
        addCase("10. Divider hidden with isAccessibilityElement = false", picture: case10, content: case10)

        // IMG-PASS-11 → BB40044 (Validate)
        // Dot pattern hidden by a container with accessibilityElementsHidden.
        let case11 = UIImageView(image: ImageArt.dots())
        case11.isAccessibilityElement = true
        let container11 = UIStackView(arrangedSubviews: [case11])
        container11.accessibilityElementsHidden = true
        case11.accessibilityIdentifier = "IMG-PASS-11"
        addCase("11. Dot pattern hidden by a container with accessibilityElementsHidden", picture: case11, content: container11)

        // IMG-PASS-12 → BB40044 (Validate)
        // Corner shape, never exposed (UIImageView default).
        let case12 = UIImageView(image: ImageArt.corner())
        case12.accessibilityIdentifier = "IMG-PASS-12"
        addCase("12. Corner shape, never exposed (UIImageView default)", picture: case12, content: case12)

        // IMG-PASS-13 → BB40044 (Validate)
        // Envelope repeats the text beside it, so it is hidden.
        let case13 = UIImageView(image: ImageArt.envelope())
        case13.isAccessibilityElement = false
        let row13 = makeRow(case13, text: "Email support")
        case13.accessibilityIdentifier = "IMG-PASS-13"
        addCase("13. Envelope repeats the text beside it, so it is hidden", picture: case13, content: row13)

        // IMG-PASS-14 → BB40044 (Validate)
        // Shape inside a card that VoiceOver reads as one element.
        let case14 = UIImageView(image: ImageArt.diamond())
        case14.isAccessibilityElement = false
        let row14 = makeRow(case14, text: "Premium plan, 499 rupees a month")
        row14.isAccessibilityElement = true
        row14.accessibilityLabel = "Premium plan, 499 rupees a month"
        case14.accessibilityIdentifier = "IMG-PASS-14"
        addCase("14. Shape inside a card that VoiceOver reads as one element", picture: case14, content: row14)
    }

    // MARK: - Layout

    private func setUpLayout() {
        let scrollView = UIScrollView()
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)

        stack.axis = .vertical
        stack.alignment = .leading
        stack.spacing = 24
        stack.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(stack)

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            stack.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor, constant: 20),
            stack.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor, constant: 20),
            stack.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor, constant: -20),
            stack.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor, constant: -20),
            stack.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor, constant: -40)
        ])
    }

    /// Adds a caption (hidden from VoiceOver) with the case below it.
    private func addCase(_ caption: String, picture: UIView, content: UIView) {
        picture.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            picture.widthAnchor.constraint(equalToConstant: 120),
            picture.heightAnchor.constraint(equalToConstant: 80)
        ])

        let captionLabel = UILabel()
        captionLabel.text = caption
        captionLabel.font = .preferredFont(forTextStyle: .footnote)
        captionLabel.adjustsFontForContentSizeCategory = true
        captionLabel.numberOfLines = 0
        captionLabel.isAccessibilityElement = false

        let group = UIStackView(arrangedSubviews: [captionLabel, content])
        group.axis = .vertical
        group.alignment = .leading
        group.spacing = 8
        stack.addArrangedSubview(group)
    }

    private func makeRow(_ picture: UIView, text: String) -> UIStackView {
        let label = UILabel()
        label.text = text
        label.font = .preferredFont(forTextStyle: .body)
        label.adjustsFontForContentSizeCategory = true
        label.numberOfLines = 0

        let row = UIStackView(arrangedSubviews: [picture, label])
        row.axis = .horizontal
        row.alignment = .center
        row.spacing = 12
        return row
    }
}

// MARK: - Custom drawn picture (not a UIImageView)

private final class DrawnPictureView: UIView {

    private let picture: UIImage

    init(picture: UIImage) {
        self.picture = picture
        super.init(frame: .zero)
        isOpaque = false
        contentMode = .redraw
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func draw(_ rect: CGRect) {
        picture.draw(in: bounds)
    }
}

// MARK: - Image view that supplies its own label

private final class SelfLabelledImageView: UIImageView {

    override var isAccessibilityElement: Bool {
        get { true }
        set { }
    }

    override var accessibilityLabel: String? {
        get { "Flag of Japan" }
        set { }
    }
}

// MARK: - Pictures
// Drawn in code, so no picture has an asset name or an SF Symbol name that iOS could read out.

private enum ImageArt {

    /// House with a red roof and a blue door
    static func house() -> UIImage {
        picture {
            fill(.systemGray4, UIBezierPath(rect: CGRect(x: 35, y: 38, width: 50, height: 38)))
            fill(.systemRed, polygon([(28, 38), (60, 8), (92, 38)]))
            fill(.systemBlue, UIBezierPath(rect: CGRect(x: 53, y: 52, width: 14, height: 24)))
        }
    }

    /// Two mountains with snow on top
    static func mountains() -> UIImage {
        picture(background: .systemTeal) {
            fill(.systemGray, polygon([(5, 76), (40, 16), (75, 76)]))
            fill(.systemGray, polygon([(50, 76), (82, 26), (115, 76)]))
            fill(.white, polygon([(40, 16), (50, 33), (30, 33)]))
            fill(.white, polygon([(82, 26), (91, 40), (73, 40)]))
        }
    }

    /// Snowman with a black hat
    static func snowman() -> UIImage {
        picture(background: .systemTeal) {
            fill(.white, UIBezierPath(ovalIn: CGRect(x: 40, y: 40, width: 40, height: 38)))
            fill(.white, UIBezierPath(ovalIn: CGRect(x: 47, y: 18, width: 26, height: 26)))
            fill(.black, UIBezierPath(rect: CGRect(x: 44, y: 17, width: 32, height: 3)))
            fill(.black, UIBezierPath(rect: CGRect(x: 50, y: 4, width: 20, height: 14)))
        }
    }

    /// Bars for January (10), February (20) and March (30)
    static func salesBars() -> UIImage {
        picture(background: .white) {
            fill(.systemBlue, UIBezierPath(rect: CGRect(x: 14, y: 46, width: 24, height: 16)))
            fill(.systemBlue, UIBezierPath(rect: CGRect(x: 48, y: 30, width: 24, height: 32)))
            fill(.systemBlue, UIBezierPath(rect: CGRect(x: 82, y: 14, width: 24, height: 48)))
            text("10", x: 19, y: 32, size: 11)
            text("20", x: 53, y: 16, size: 11)
            text("30", x: 87, y: 0, size: 11)
            text("Jan", x: 16, y: 64, size: 11)
            text("Feb", x: 50, y: 64, size: 11)
            text("Mar", x: 84, y: 64, size: 11)
        }
    }

    /// Traffic light with only the red lamp lit
    static func redTrafficLight() -> UIImage {
        picture {
            fill(.black, UIBezierPath(roundedRect: CGRect(x: 45, y: 2, width: 30, height: 76), cornerRadius: 6))
            fill(.systemRed, UIBezierPath(ovalIn: CGRect(x: 50, y: 7, width: 20, height: 20)))
            fill(.darkGray, UIBezierPath(ovalIn: CGRect(x: 50, y: 30, width: 20, height: 20)))
            fill(.darkGray, UIBezierPath(ovalIn: CGRect(x: 50, y: 53, width: 20, height: 20)))
        }
    }

    /// Banner with the words "Sale ends Friday"
    static func saleBanner() -> UIImage {
        picture(background: .systemYellow) {
            text("Sale ends", x: 22, y: 18, size: 16)
            text("Friday", x: 36, y: 40, size: 16)
        }
    }

    /// Orange fish facing left
    static func fish() -> UIImage {
        picture(background: .systemTeal) {
            fill(.systemOrange, UIBezierPath(ovalIn: CGRect(x: 18, y: 22, width: 64, height: 36)))
            fill(.systemOrange, polygon([(76, 40), (104, 20), (104, 60)]))
            fill(.black, UIBezierPath(ovalIn: CGRect(x: 30, y: 33, width: 6, height: 6)))
        }
    }

    /// Battery filled to `level` percent, with the number written on it
    static func battery(level: Int) -> UIImage {
        picture(background: .white) {
            fill(.darkGray, UIBezierPath(rect: CGRect(x: 14, y: 18, width: 84, height: 44)))
            fill(.white, UIBezierPath(rect: CGRect(x: 17, y: 21, width: 78, height: 38)))
            fill(.darkGray, UIBezierPath(rect: CGRect(x: 98, y: 32, width: 6, height: 16)))
            fill(level <= 20 ? .systemRed : .systemGreen,
                 UIBezierPath(rect: CGRect(x: 17, y: 21, width: CGFloat(level) * 0.78, height: 38)))
            text("\(level)%", x: 42, y: 31, size: 15)
        }
    }

    /// Flag of Japan
    static func japanFlag() -> UIImage {
        picture(background: .white) {
            fill(.systemRed, UIBezierPath(ovalIn: CGRect(x: 38, y: 18, width: 44, height: 44)))
        }
    }

    /// Decorative divider
    static func wave() -> UIImage {
        picture {
            fill(.systemTeal, UIBezierPath(roundedRect: CGRect(x: 0, y: 37, width: 120, height: 6), cornerRadius: 3))
        }
    }

    /// Decorative dot pattern
    static func dots() -> UIImage {
        picture {
            for column in 0..<6 {
                for row in 0..<4 {
                    fill(.systemIndigo, UIBezierPath(ovalIn: CGRect(x: column * 20 + 6, y: row * 20 + 6, width: 8, height: 8)))
                }
            }
        }
    }

    /// Decorative corner shape
    static func corner() -> UIImage {
        picture {
            fill(.systemPink, polygon([(0, 0), (70, 0), (0, 70)]))
        }
    }

    /// Envelope
    static func envelope() -> UIImage {
        picture {
            fill(.systemBlue, UIBezierPath(rect: CGRect(x: 25, y: 18, width: 70, height: 46)))
            fill(.systemGray5, polygon([(25, 18), (95, 18), (60, 44)]))
        }
    }

    /// Diamond shape
    static func diamond() -> UIImage {
        picture {
            fill(.systemPurple, polygon([(60, 8), (92, 40), (60, 72), (28, 40)]))
        }
    }

    private static func picture(background: UIColor = .clear, _ drawing: () -> Void) -> UIImage {
        let size = CGSize(width: 120, height: 80)
        return UIGraphicsImageRenderer(size: size).image { _ in
            fill(background, UIBezierPath(rect: CGRect(origin: .zero, size: size)))
            drawing()
        }
    }

    private static func fill(_ color: UIColor, _ path: UIBezierPath) {
        color.setFill()
        path.fill()
    }

    private static func polygon(_ points: [(CGFloat, CGFloat)]) -> UIBezierPath {
        let path = UIBezierPath()
        for (index, point) in points.enumerated() {
            let position = CGPoint(x: point.0, y: point.1)
            if index == 0 { path.move(to: position) } else { path.addLine(to: position) }
        }
        path.close()
        return path
    }

    private static func text(_ string: String, x: CGFloat, y: CGFloat, size: CGFloat) {
        (string as NSString).draw(at: CGPoint(x: x, y: y), withAttributes: [
            .font: UIFont.boldSystemFont(ofSize: size),
            .foregroundColor: UIColor.black
        ])
    }
}
