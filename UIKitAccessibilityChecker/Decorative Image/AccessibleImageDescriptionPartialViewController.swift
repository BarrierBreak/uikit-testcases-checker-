//
//  AccessibleImageDescriptionPartialViewController.swift
//  A11yInspect test fixture: image descriptions (UIKit), Partial tier
//

import UIKit

/// WCAG 1.1.1 Non-text Content (A)
///
/// Odd cases pass, even cases fail. Each pair uses the same picture.
///
///  IMG-PART-01-PASS  Label describes the picture → BB40045 (Validate)
///  IMG-PART-02-FAIL  Same picture, label "Image" → BB40126 (Fail) + BB40045 (Validate)
///  IMG-PART-03-PASS  Label describes the picture → BB40045 (Validate)
///  IMG-PART-04-FAIL  Same picture, label "IMG_0042.png" → BB40126 (Fail) + BB40045 (Validate)
///  IMG-PART-05-PASS  Drawn view with an accurate label → BB40045 (Validate)
///  IMG-PART-06-FAIL  Same drawn view, label "Graphic" → BB40126 (Fail) + BB40045 (Validate)
///  IMG-PART-07-PASS  Label matches the lit lamp → BB40045 (Validate)
///  IMG-PART-08-FAIL  Same picture, label says green. A person should fail it → BB40045 (Validate)
///  IMG-PART-09-PASS  Sign is exposed with its text as the label → BB40045 (Validate)
///  IMG-PART-10-FAIL  Same sign hidden as decorative. A person should fail it → BB40044 (Validate)
///  IMG-PART-11-PASS  Divider is hidden → BB40044 (Validate)
///  IMG-PART-12-FAIL  Same divider exposed with the label "Spacer" → BB40126 (Fail) + BB40045 (Validate)
///
/// Expected counts:
///  BB40044 Verify if the image is decorative (Validate): 2
///  BB40045 Verify if the image has an accurate textual description (Validate): 10
///  BB40126 Non-descriptive Textual description provided for image (Fail): 4
///  Total: 16
final class AccessibleImageDescriptionPartialViewController: UIViewController {

    private let stack = UIStackView()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Image Description (Partial)"
        view.backgroundColor = .systemBackground
        setUpLayout()
        addCases()
    }

    // MARK: - Cases

    private func addCases() {
        // MARK: Generic word

        // IMG-PART-01-PASS → BB40045 (Validate)
        // Label describes the picture.
        let case01 = UIImageView(image: ImageArt.sun())
        case01.isAccessibilityElement = true
        case01.accessibilityLabel = "Yellow sun in a blue sky"
        case01.accessibilityIdentifier = "IMG-PART-01-PASS"
        addCase("01. Label describes the picture", picture: case01, content: case01)

        // IMG-PART-02-FAIL → BB40126 (Fail) + BB40045 (Validate)
        // Same picture, label "Image".
        let case02 = UIImageView(image: ImageArt.sun())
        case02.isAccessibilityElement = true
        case02.accessibilityLabel = "Image"
        case02.accessibilityIdentifier = "IMG-PART-02-FAIL"
        addCase("02. Same picture, label 'Image'", picture: case02, content: case02)

        // MARK: File name

        // IMG-PART-03-PASS → BB40045 (Validate)
        // Label describes the picture.
        let case03 = UIImageView(image: ImageArt.house())
        case03.isAccessibilityElement = true
        case03.accessibilityLabel = "House with a red roof and a blue door"
        case03.accessibilityIdentifier = "IMG-PART-03-PASS"
        addCase("03. Label describes the picture", picture: case03, content: case03)

        // IMG-PART-04-FAIL → BB40126 (Fail) + BB40045 (Validate)
        // Same picture, label "IMG_0042.png".
        let case04 = UIImageView(image: ImageArt.house())
        case04.isAccessibilityElement = true
        case04.accessibilityLabel = "IMG_0042.png"
        case04.accessibilityIdentifier = "IMG-PART-04-FAIL"
        addCase("04. Same picture, label 'IMG_0042.png'", picture: case04, content: case04)

        // MARK: Custom drawn view

        // IMG-PART-05-PASS → BB40045 (Validate)
        // Drawn view with an accurate label.
        let case05 = DrawnPictureView(picture: ImageArt.fish())
        case05.isAccessibilityElement = true
        case05.accessibilityTraits = .image
        case05.accessibilityLabel = "Orange fish facing left"
        case05.accessibilityIdentifier = "IMG-PART-05-PASS"
        addCase("05. Drawn view with an accurate label", picture: case05, content: case05)

        // IMG-PART-06-FAIL → BB40126 (Fail) + BB40045 (Validate)
        // Same drawn view, label "Graphic".
        let case06 = DrawnPictureView(picture: ImageArt.fish())
        case06.isAccessibilityElement = true
        case06.accessibilityTraits = .image
        case06.accessibilityLabel = "Graphic"
        case06.accessibilityIdentifier = "IMG-PART-06-FAIL"
        addCase("06. Same drawn view, label 'Graphic'", picture: case06, content: case06)

        // MARK: Accuracy

        // IMG-PART-07-PASS → BB40045 (Validate)
        // Label matches the lit lamp.
        let case07 = UIImageView(image: ImageArt.redTrafficLight())
        case07.isAccessibilityElement = true
        case07.accessibilityLabel = "Traffic light showing red"
        case07.accessibilityIdentifier = "IMG-PART-07-PASS"
        addCase("07. Label matches the lit lamp", picture: case07, content: case07)

        // IMG-PART-08-FAIL → BB40045 (Validate)
        // Same picture, label says green. A person should fail it.
        let case08 = UIImageView(image: ImageArt.redTrafficLight())
        case08.isAccessibilityElement = true
        case08.accessibilityLabel = "Traffic light showing green"
        case08.accessibilityIdentifier = "IMG-PART-08-FAIL"
        addCase("08. Same picture, label says green. A person should fail it", picture: case08, content: case08)

        // MARK: Meaningful picture

        // IMG-PART-09-PASS → BB40045 (Validate)
        // Sign is exposed with its text as the label.
        let case09 = UIImageView(image: ImageArt.warning())
        case09.isAccessibilityElement = true
        case09.accessibilityLabel = "Road closed"
        case09.accessibilityIdentifier = "IMG-PART-09-PASS"
        addCase("09. Sign is exposed with its text as the label", picture: case09, content: case09)

        // IMG-PART-10-FAIL → BB40044 (Validate)
        // Same sign hidden as decorative. A person should fail it.
        let case10 = UIImageView(image: ImageArt.warning())
        case10.isAccessibilityElement = false
        case10.accessibilityIdentifier = "IMG-PART-10-FAIL"
        addCase("10. Same sign hidden as decorative. A person should fail it", picture: case10, content: case10)

        // MARK: Decorative picture

        // IMG-PART-11-PASS → BB40044 (Validate)
        // Divider is hidden.
        let case11 = UIImageView(image: ImageArt.wave())
        case11.isAccessibilityElement = false
        case11.accessibilityIdentifier = "IMG-PART-11-PASS"
        addCase("11. Divider is hidden", picture: case11, content: case11)

        // IMG-PART-12-FAIL → BB40126 (Fail) + BB40045 (Validate)
        // Same divider exposed with the label "Spacer".
        let case12 = UIImageView(image: ImageArt.wave())
        case12.isAccessibilityElement = true
        case12.accessibilityLabel = "Spacer"
        case12.accessibilityIdentifier = "IMG-PART-12-FAIL"
        addCase("12. Same divider exposed with the label 'Spacer'", picture: case12, content: case12)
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

    /// Traffic light with only the red lamp lit
    static func redTrafficLight() -> UIImage {
        picture {
            fill(.black, UIBezierPath(roundedRect: CGRect(x: 45, y: 2, width: 30, height: 76), cornerRadius: 6))
            fill(.systemRed, UIBezierPath(ovalIn: CGRect(x: 50, y: 7, width: 20, height: 20)))
            fill(.darkGray, UIBezierPath(ovalIn: CGRect(x: 50, y: 30, width: 20, height: 20)))
            fill(.darkGray, UIBezierPath(ovalIn: CGRect(x: 50, y: 53, width: 20, height: 20)))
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

    /// Decorative divider
    static func wave() -> UIImage {
        picture {
            fill(.systemTeal, UIBezierPath(roundedRect: CGRect(x: 0, y: 37, width: 120, height: 6), cornerRadius: 3))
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
