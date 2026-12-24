//
//  AccessibleImageDescriptionFailViewController.swift
//  A11yInspect test fixture: image descriptions (UIKit), Fail tier
//

import UIKit

/// WCAG 1.1.1 Non-text Content (A)
///
/// Every case is wrong. Some the scanner can fail by itself, others it can only ask about.
///
///  IMG-FAIL-01  Label is only the generic word "Image" → BB40126 (Fail) + BB40045 (Validate)
///  IMG-FAIL-02  Generic word "Photo", set as an attributed label → BB40126 (Fail) + BB40045 (Validate)
///  IMG-FAIL-03  Generic word "Icon", set on the UIImage instead of the view → BB40126 (Fail) + BB40045 (Validate)
///  IMG-FAIL-04  Generic word plus a number, "Picture 1" → BB40126 (Fail) + BB40045 (Validate)
///  IMG-FAIL-05  Label is a file name, "IMG_0042.png" → BB40126 (Fail) + BB40045 (Validate)
///  IMG-FAIL-06  Label is an asset name, "flag_jp_2x" → BB40126 (Fail) + BB40045 (Validate)
///  IMG-FAIL-07  Placeholder never replaced, "Alt text" → BB40126 (Fail) + BB40045 (Validate)
///  IMG-FAIL-08  Custom drawn view with the image trait, label "Graphic" → BB40126 (Fail) + BB40045 (Validate)
///  IMG-FAIL-09  Animated image view, label "Animation" → BB40126 (Fail) + BB40045 (Validate)
///  IMG-FAIL-10  UIImageView subclass that returns "Thumbnail" → BB40126 (Fail) + BB40045 (Validate)
///  IMG-FAIL-11  Red light is lit, label says green → BB40045 (Validate)
///  IMG-FAIL-12  Sales rise, label says they fall → BB40045 (Validate)
///  IMG-FAIL-13  Battery shows 20%, label says full → BB40045 (Validate)
///  IMG-FAIL-14  Road closed sign hidden with isAccessibilityElement = false → BB40044 (Validate)
///  IMG-FAIL-15  Sales figures hidden by a container with accessibilityElementsHidden → BB40044 (Validate)
///  IMG-FAIL-16  Banner with text, never exposed (UIImageView default) → BB40044 (Validate)
///
/// Expected counts:
///  BB40044 Verify if the image is decorative (Validate): 3
///  BB40045 Verify if the image has an accurate textual description (Validate): 13
///  BB40126 Non-descriptive Textual description provided for image (Fail): 10
///  Total: 26
final class AccessibleImageDescriptionFailViewController: UIViewController {

    private let stack = UIStackView()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Image Description (Fail)"
        view.backgroundColor = .systemBackground
        setUpLayout()
        addCases()
    }

    // MARK: - Cases

    private func addCases() {
        // MARK: A label that says nothing (scanner should fail it)

        // IMG-FAIL-01 → BB40126 (Fail) + BB40045 (Validate)
        // Label is only the generic word "Image".
        let case01 = UIImageView(image: ImageArt.sun())
        case01.isAccessibilityElement = true
        case01.accessibilityLabel = "Image"
        case01.accessibilityIdentifier = "IMG-FAIL-01"
        addCase("01. Label is only the generic word 'Image'", picture: case01, content: case01)

        // IMG-FAIL-02 → BB40126 (Fail) + BB40045 (Validate)
        // Generic word "Photo", set as an attributed label.
        let case02 = UIImageView(image: ImageArt.mountains())
        case02.isAccessibilityElement = true
        case02.accessibilityAttributedLabel = NSAttributedString(string: "Photo")
        case02.accessibilityIdentifier = "IMG-FAIL-02"
        addCase("02. Generic word 'Photo', set as an attributed label", picture: case02, content: case02)

        // IMG-FAIL-03 → BB40126 (Fail) + BB40045 (Validate)
        // Generic word "Icon", set on the UIImage instead of the view.
        let picture03 = ImageArt.snowman()
        picture03.accessibilityLabel = "Icon"
        let case03 = UIImageView(image: picture03)
        case03.isAccessibilityElement = true
        case03.accessibilityIdentifier = "IMG-FAIL-03"
        addCase("03. Generic word 'Icon', set on the UIImage instead of the view", picture: case03, content: case03)

        // IMG-FAIL-04 → BB40126 (Fail) + BB40045 (Validate)
        // Generic word plus a number, "Picture 1".
        let case04 = UIImageView(image: ImageArt.house())
        case04.isAccessibilityElement = true
        case04.accessibilityLabel = "Picture 1"
        case04.accessibilityIdentifier = "IMG-FAIL-04"
        addCase("04. Generic word plus a number, 'Picture 1'", picture: case04, content: case04)

        // IMG-FAIL-05 → BB40126 (Fail) + BB40045 (Validate)
        // Label is a file name, "IMG_0042.png".
        let case05 = UIImageView(image: ImageArt.fish())
        case05.isAccessibilityElement = true
        case05.accessibilityLabel = "IMG_0042.png"
        case05.accessibilityIdentifier = "IMG-FAIL-05"
        addCase("05. Label is a file name, 'IMG_0042.png'", picture: case05, content: case05)

        // IMG-FAIL-06 → BB40126 (Fail) + BB40045 (Validate)
        // Label is an asset name, "flag_jp_2x".
        let case06 = UIImageView(image: ImageArt.japanFlag())
        case06.isAccessibilityElement = true
        case06.accessibilityLabel = "flag_jp_2x"
        case06.accessibilityIdentifier = "IMG-FAIL-06"
        addCase("06. Label is an asset name, 'flag_jp_2x'", picture: case06, content: case06)

        // IMG-FAIL-07 → BB40126 (Fail) + BB40045 (Validate)
        // Placeholder never replaced, "Alt text".
        let case07 = UIImageView(image: ImageArt.envelope())
        case07.isAccessibilityElement = true
        case07.accessibilityLabel = "Alt text"
        case07.accessibilityIdentifier = "IMG-FAIL-07"
        addCase("07. Placeholder never replaced, 'Alt text'", picture: case07, content: case07)

        // IMG-FAIL-08 → BB40126 (Fail) + BB40045 (Validate)
        // Custom drawn view with the image trait, label "Graphic".
        let case08 = DrawnPictureView(picture: ImageArt.diamond())
        case08.isAccessibilityElement = true
        case08.accessibilityTraits = .image
        case08.accessibilityLabel = "Graphic"
        case08.accessibilityIdentifier = "IMG-FAIL-08"
        addCase("08. Custom drawn view with the image trait, label 'Graphic'", picture: case08, content: case08)

        // IMG-FAIL-09 → BB40126 (Fail) + BB40045 (Validate)
        // Animated image view, label "Animation".
        let case09 = UIImageView(image: ImageArt.battery(level: 100))
        case09.animationImages = [20, 60, 100].map { ImageArt.battery(level: $0) }
        case09.animationDuration = 3
        case09.animationRepeatCount = 1 // plays once, so XCUITest does not wait for it forever
        case09.isAccessibilityElement = true
        case09.accessibilityLabel = "Animation"
        case09.startAnimating()
        case09.accessibilityIdentifier = "IMG-FAIL-09"
        addCase("09. Animated image view, label 'Animation'", picture: case09, content: case09)

        // IMG-FAIL-10 → BB40126 (Fail) + BB40045 (Validate)
        // UIImageView subclass that returns "Thumbnail".
        let case10 = SelfLabelledImageView(image: ImageArt.corner())
        case10.accessibilityIdentifier = "IMG-FAIL-10"
        addCase("10. UIImageView subclass that returns 'Thumbnail'", picture: case10, content: case10)

        // MARK: A label that is wrong (scanner asks, a person should fail it)

        // IMG-FAIL-11 → BB40045 (Validate)
        // Red light is lit, label says green.
        let case11 = UIImageView(image: ImageArt.redTrafficLight())
        case11.isAccessibilityElement = true
        case11.accessibilityLabel = "Traffic light showing green"
        case11.accessibilityIdentifier = "IMG-FAIL-11"
        addCase("11. Red light is lit, label says green", picture: case11, content: case11)

        // IMG-FAIL-12 → BB40045 (Validate)
        // Sales rise, label says they fall.
        let case12 = UIImageView(image: ImageArt.salesBars())
        case12.isAccessibilityElement = true
        case12.accessibilityLabel = "Sales fall from 30 in January to 10 in March"
        case12.accessibilityIdentifier = "IMG-FAIL-12"
        addCase("12. Sales rise, label says they fall", picture: case12, content: case12)

        // IMG-FAIL-13 → BB40045 (Validate)
        // Battery shows 20%, label says full.
        let case13 = UIImageView(image: ImageArt.battery(level: 20))
        case13.isAccessibilityElement = true
        case13.accessibilityLabel = "Battery full"
        case13.accessibilityIdentifier = "IMG-FAIL-13"
        addCase("13. Battery shows 20%, label says full", picture: case13, content: case13)

        // MARK: A meaningful picture hidden as decorative (scanner asks, a person should fail it)

        // IMG-FAIL-14 → BB40044 (Validate)
        // Road closed sign hidden with isAccessibilityElement = false.
        let case14 = UIImageView(image: ImageArt.warning())
        case14.isAccessibilityElement = false
        case14.accessibilityIdentifier = "IMG-FAIL-14"
        addCase("14. Road closed sign hidden with isAccessibilityElement = false", picture: case14, content: case14)

        // IMG-FAIL-15 → BB40044 (Validate)
        // Sales figures hidden by a container with accessibilityElementsHidden.
        let case15 = UIImageView(image: ImageArt.salesBars())
        case15.isAccessibilityElement = true
        let container15 = UIStackView(arrangedSubviews: [case15])
        container15.accessibilityElementsHidden = true
        case15.accessibilityIdentifier = "IMG-FAIL-15"
        addCase("15. Sales figures hidden by a container with accessibilityElementsHidden", picture: case15, content: container15)

        // IMG-FAIL-16 → BB40044 (Validate)
        // Banner with text, never exposed (UIImageView default).
        let case16 = UIImageView(image: ImageArt.saleBanner())
        case16.accessibilityIdentifier = "IMG-FAIL-16"
        addCase("16. Banner with text, never exposed (UIImageView default)", picture: case16, content: case16)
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
        get { "Thumbnail" }
        set { }
    }
}

// MARK: - Pictures
// Drawn in code, so no picture has an asset name or an SF Symbol name that iOS could read out.

private enum ImageArt {

    /// Yellow sun in a blue sky
    static func sun() -> UIImage {
        picture {
            fill(.systemBlue, UIBezierPath(rect: CGRect(x: 0, y: 0, width: 120, height: 80)))
            fill(.systemYellow, UIBezierPath(ovalIn: CGRect(x: 40, y: 20, width: 40, height: 40)))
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

    /// House with a red roof and a blue door
    static func house() -> UIImage {
        picture {
            fill(.systemGray4, UIBezierPath(rect: CGRect(x: 35, y: 38, width: 50, height: 38)))
            fill(.systemRed, polygon([(28, 38), (60, 8), (92, 38)]))
            fill(.systemBlue, UIBezierPath(rect: CGRect(x: 53, y: 52, width: 14, height: 24)))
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

    /// Flag of Japan
    static func japanFlag() -> UIImage {
        picture(background: .white) {
            fill(.systemRed, UIBezierPath(ovalIn: CGRect(x: 38, y: 18, width: 44, height: 44)))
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

    /// Decorative corner shape
    static func corner() -> UIImage {
        picture {
            fill(.systemPink, polygon([(0, 0), (70, 0), (0, 70)]))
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

    /// Yellow road sign with the words "Road closed"
    static func warning() -> UIImage {
        picture {
            fill(.black, UIBezierPath(rect: CGRect(x: 4, y: 14, width: 112, height: 52)))
            fill(.systemYellow, UIBezierPath(rect: CGRect(x: 7, y: 17, width: 106, height: 46)))
            text("Road closed", x: 16, y: 30, size: 15)
        }
    }

    /// Banner with the words "Sale ends Friday"
    static func saleBanner() -> UIImage {
        picture(background: .systemYellow) {
            text("Sale ends", x: 22, y: 18, size: 16)
            text("Friday", x: 36, y: 40, size: 16)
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
