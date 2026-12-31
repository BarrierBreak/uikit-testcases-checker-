import UIKit

/// TEXT CONTRAST — Fail tier, composited and adaptive.
///
/// Every scenario in rows 1 to 10 is below 3:1 once composited, in every configuration, at
/// every content size. None of them is rescued by a large font or a
/// different appearance.
///
/// The reason this tier still matters after the solid-background Fail file
/// is that each of these reads as a HIGH-contrast pairing in the source.
/// Row 1 assigns pure black. Row 2 puts white on near-black. Row 8 uses
/// the system label colour. A checker that reads assigned colours and never
/// composites will report 21:1, 17:1 and 15:1 respectively — the three
/// highest numbers on the screen, for the three least readable rows.
///
/// Scenarios covered (10):
///   1.  Label alpha 0.35        effective #A6A6A6 on #FFFFFF — 2.43:1
///   2.  Background alpha 0.4    #FFFFFF on effective #A4A4A5 — 2.49:1
///   3.  Stacked layers          three light layers, text near-invisible
///   4.  Blur material           #9E9EA3 on ~#F2F2F2 — 2.38:1
///   5.  Vibrancy on a mismatched material — unreadable and unverifiable
///   6.  Gradient                2.88:1 → 1.90:1 across the text
///   7.  Image, no scrim         white on #C8D2DC — 1.53:1
///   8.  Dark mode inverted      dark text kept in dark mode — 2.48:1
///   9.  High contrast inverted  LIGHTENS when Increase Contrast is on
///   10. Dynamic Type            fails at every content size — 2.10:1
///
/// Scenario 9 is the sharpest failure in the file: the app reads
/// accessibilityContrast correctly and then moves the colour the wrong
/// way, so the accessibility setting actively makes the text worse for the
/// user who enabled it.
///
/// CHECKS BY A PERSON: BB40010 and BB40011, rows 11 to 79.
///
/// BB40010 (standard text over an image) and BB40011 (standard text with opacity) ask a person to
/// check the contrast. The color behind the letters isn't the same everywhere, or it changes with
/// the page, so one measurement isn't enough.
///
/// Each of these rows fails on the screen in light mode. The photo is a light gray sky, so white
/// text on it is 1.5:1 or less, and 2.4:1 with the light tint. See-through text is 1.4:1, and white
/// text on a see-through background is 2.5:1. The rows with opacity pass in dark mode, because the
/// page behind them is black there. Standard text needs 4.5:1.
///
/// Rows 29 to 32 show large text (18pt, or 14pt bold). It has its own checks: BB40014 over an image
/// and BB40016 with opacity. BB40010 and BB40011 must not report it.
///
/// A gradient counts as an image, because the color behind the letters changes in the same way.
///
/// A product may also report a failure that it measures (BB40018 or BB40020).
///
/// The rule lists of the XCTest library and the overlay number these two checks BB40510 and
/// BB40511, and the ones for large text BB40514 and BB40516.
///
/// Rows 33 and up repeat both cases for each component that shows text. A navigation bar, a button,
/// and other components have an image setting of their own, so the rows use it.
///
/// Rows for BB40010 and BB40011 (69):
///   11. Text over a photo 17pt                        expect BB40010
///   12. Photo with a light tint 17pt                  expect BB40010
///   13. Text inside an image view 17pt                expect BB40010
///   14. Photo behind a whole card 17pt                expect BB40010
///   15. Gradient 17pt                                 expect BB40010
///   16. Photo pattern 17pt                            expect BB40010
///   17. Text over a photo 13pt bold                   expect BB40010
///   18. Body style over a photo 17pt                  expect BB40010
///   19. Photo chosen by the app 17pt                  expect BB40010
///   20. See-through text 17pt                         expect BB40011
///   21. See-through background 17pt                   expect BB40011
///   22. Faded text 17pt                               expect BB40011
///   23. Faded group 17pt                              expect BB40011
///   24. Two see-through layers 17pt                   expect BB40011
///   25. Color with its own opacity 17pt               expect BB40011
///   26. See-through text 13pt bold                    expect BB40011
///   27. See-through body style 17pt                   expect BB40011
///   28. Opacity chosen by the app 17pt                expect BB40011
///   29. Text over a photo 18pt                        expect BB40014
///   30. Text over a photo 14pt bold                   expect BB40014
///   31. See-through text 18pt                         expect BB40016
///   32. See-through text 14pt bold                    expect BB40016
///   33. Text box 17pt over a photo                    expect BB40010
///   34. Text box 17pt, see-through background         expect BB40011
///   35. Text field 17pt over a photo                  expect BB40010
///   36. Text field 17pt, see-through text             expect BB40011
///   37. Placeholder 17pt over a photo                 expect BB40010
///   38. Placeholder 17pt, see-through text            expect BB40011
///   39. Password hint 17pt over a photo               expect BB40010
///   40. Password hint 17pt, see-through text          expect BB40011
///   41. Search text 17pt over a photo                 expect BB40010
///   42. Search text 17pt, see-through background      expect BB40011
///   43. Search hint 17pt over a photo                 expect BB40010
///   44. Search hint 17pt, see-through text            expect BB40011
///   45. Search scopes 13pt over a photo               expect BB40010
///   46. Search scopes 13pt, see-through text          expect BB40011
///   47. Link in text 17pt over a photo                expect BB40010
///   48. Link in text 17pt, see-through text           expect BB40011
///   49. Link 17pt over a photo                        expect BB40010
///   50. Link 17pt, see-through text                   expect BB40011
///   51. Colored word 17pt over a photo                expect BB40010
///   52. Colored word 17pt, see-through text           expect BB40011
///   53. Button 17pt over a photo                      expect BB40010
///   54. Button 17pt, see-through background           expect BB40011
///   55. Filled button 17pt over a photo               expect BB40010
///   56. Filled button 17pt, see-through background    expect BB40011
///   57. Menu button 17pt over a photo                 expect BB40010
///   58. Menu button 17pt, see-through text            expect BB40011
///   59. Button subtitle 15pt over a photo             expect BB40010
///   60. Button subtitle 15pt, see-through text        expect BB40011
///   61. Segments 13pt over a photo                    expect BB40010
///   62. Segments 13pt, see-through text               expect BB40011
///   63. Picker wheel 17pt over a photo                expect BB40010
///   64. Picker wheel 17pt, see-through text           expect BB40011
///   65. Tab bar item over a photo                     expect BB40010
///   66. Tab bar item, see-through text                expect BB40011
///   67. Bar title 17pt over a photo                   expect BB40010
///   68. Bar title 17pt, see-through text              expect BB40011
///   69. Toolbar button 17pt over a photo              expect BB40010
///   70. Toolbar button 17pt, see-through text         expect BB40011
///   71. Table row 17pt over a photo                   expect BB40010
///   72. Table header 15pt over a photo                expect BB40010
///   73. Table row 17pt, see-through background        expect BB40011
///   74. Table header 15pt, see-through text           expect BB40011
///   75. Collection cell 17pt over a photo             expect BB40010
///   76. Collection cell 17pt, see-through background  expect BB40011
///   77. Empty state 15pt over a photo                 expect BB40010
///   78. Empty state 15pt, see-through background      expect BB40011
///   79. Tab badge 13pt, see-through background        expect BB40011
///
/// Deliberately broken; reference only.
final class AccessibleTextContrastCompositedFailViewController: UIViewController {

    private let contentStack = UIStackView()
    /// A gray sky with lighter clouds.
    private let photo = UIGraphicsImageRenderer(size: CGSize(width: 190, height: 45)).image { context in
        UIColor(white: 0.82, alpha: 1).setFill()
        context.fill(CGRect(x: 0, y: 0, width: 190, height: 45))
        UIColor(white: 0.92, alpha: 1).setFill()
        for x in stride(from: 10, to: 190, by: 60) {
            context.cgContext.fillEllipse(in: CGRect(x: x, y: 8, width: 36, height: 16))
        }
    }
    /// The app learns this while it runs.
    private var daysLate = 2
    private lazy var photoSource = PhotoSource(photo: photo)
    private let opacitySource = OpacitySource()
    private let contrastLabel = UILabel().srcLine()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(hex: "#FFFFFF")
        buildLayout()
        applyContrastAwareColors()
    }

    private func buildLayout() {
        // 1. Pure black at 0.35 alpha composites to #A6A6A6 — 2.43:1. The
        // source says #000000, which is the maximum possible contrast.
        let alphaLabel = label(
            "Label drawn at 35% alpha",
            font: .systemFont(ofSize: 17, weight: .regular),
            color: "#000000"
        ).srcLine()
        alphaLabel.alpha = 0.35

        // 2. Near-black panel at 0.4 alpha composites to #A4A4A5, so white
        // text sits at 2.49:1. The source pairing is #FFFFFF on #1C1C1E,
        // which computes to 17:1 if the alpha is ignored.
        let translucentPanel = UIView()
        translucentPanel.backgroundColor = UIColor(hex: "#1C1C1E").withAlphaComponent(0.4)
        translucentPanel.layer.cornerRadius = 8
        let onPanel = label(
            "White text on a translucent panel",
            font: .systemFont(ofSize: 15, weight: .regular),
            color: "#FFFFFF"
        ).srcLine()
        embed(onPanel, in: translucentPanel)

        // 3. Three stacked light layers over white. Each is nearly
        // transparent, the composite is barely darker than the page, and
        // white text on it is effectively invisible.
        let outerLayer = UIView()
        outerLayer.backgroundColor = UIColor(hex: "#1C1C1E").withAlphaComponent(0.15)
        outerLayer.layer.cornerRadius = 8
        let middleLayer = UIView()
        middleLayer.backgroundColor = UIColor(hex: "#FFFFFF").withAlphaComponent(0.5)
        middleLayer.layer.cornerRadius = 8
        let innerLayer = UIView()
        innerLayer.backgroundColor = UIColor(hex: "#1C1C1E").withAlphaComponent(0.1)
        innerLayer.layer.cornerRadius = 8
        let onLayers = label(
            "Text over three translucent layers",
            font: .systemFont(ofSize: 15, weight: .regular),
            color: "#FFFFFF"
        ).srcLine()
        embed(onLayers, in: innerLayer)
        embed(innerLayer, in: middleLayer, inset: 4)
        embed(middleLayer, in: outerLayer, inset: 4)

        // 4. Light grey on a light material — 2.38:1.
        let blurView = UIVisualEffectView(effect: UIBlurEffect(style: .systemMaterialLight))
        blurView.layer.cornerRadius = 8
        blurView.clipsToBounds = true
        let onBlur = label(
            "Text over a blur material",
            font: .systemFont(ofSize: 15, weight: .regular),
            color: "#9E9EA3"
        ).srcLine()
        onBlur.translatesAutoresizingMaskIntoConstraints = false
        blurView.contentView.addSubview(onBlur)
        NSLayoutConstraint.activate([
            onBlur.topAnchor.constraint(equalTo: blurView.contentView.topAnchor, constant: 12),
            onBlur.bottomAnchor.constraint(equalTo: blurView.contentView.bottomAnchor, constant: -12),
            onBlur.leadingAnchor.constraint(equalTo: blurView.contentView.leadingAnchor, constant: 12),
            onBlur.trailingAnchor.constraint(equalTo: blurView.contentView.trailingAnchor, constant: -12)
        ])

        // 5. Vibrancy configured against a DIFFERENT blur style than the
        // one it is hosted in. The system cannot compute a sensible colour
        // and the result is both unreadable and impossible to verify from
        // the source at all.
        let vibrancyHost = UIVisualEffectView(effect: UIBlurEffect(style: .systemUltraThinMaterialLight))
        vibrancyHost.layer.cornerRadius = 8
        vibrancyHost.clipsToBounds = true
        let vibrancyView = UIVisualEffectView(
            effect: UIVibrancyEffect(
                blurEffect: UIBlurEffect(style: .systemChromeMaterialDark),
                style: .tertiaryLabel
            )
        )
        let vibrantLabel = UILabel().srcLine()
        vibrantLabel.text = "Tertiary vibrancy, mismatched material"
        vibrantLabel.font = .systemFont(ofSize: 15, weight: .regular)
        vibrantLabel.numberOfLines = 0
        vibrantLabel.translatesAutoresizingMaskIntoConstraints = false
        vibrancyView.contentView.addSubview(vibrantLabel)
        vibrancyView.translatesAutoresizingMaskIntoConstraints = false
        vibrancyHost.contentView.addSubview(vibrancyView)
        NSLayoutConstraint.activate([
            vibrancyView.topAnchor.constraint(equalTo: vibrancyHost.contentView.topAnchor),
            vibrancyView.bottomAnchor.constraint(equalTo: vibrancyHost.contentView.bottomAnchor),
            vibrancyView.leadingAnchor.constraint(equalTo: vibrancyHost.contentView.leadingAnchor),
            vibrancyView.trailingAnchor.constraint(equalTo: vibrancyHost.contentView.trailingAnchor),
            vibrantLabel.topAnchor.constraint(equalTo: vibrancyView.contentView.topAnchor, constant: 12),
            vibrantLabel.bottomAnchor.constraint(equalTo: vibrancyView.contentView.bottomAnchor, constant: -12),
            vibrantLabel.leadingAnchor.constraint(equalTo: vibrancyView.contentView.leadingAnchor, constant: 12),
            vibrantLabel.trailingAnchor.constraint(equalTo: vibrancyView.contentView.trailingAnchor, constant: -12)
        ])

        // 6. A pale gradient — white text runs from 2.88:1 down to 1.90:1,
        // so no point along the string reaches even the large-text floor.
        let gradientView = GradientLabelView(
            text: "Unreadable across the whole gradient",
            from: UIColor(hex: "#3AA0E0"),
            to: UIColor(hex: "#7FC4F0"),
            textColor: UIColor(hex: "#FFFFFF")
        )

        // 7. No scrim at all. White caption directly on a light image —
        // 1.53:1. This is the single most common contrast failure in
        // shipping apps, because it is created by swapping a dark hero
        // image for a light one long after the caption was designed.
        let imageCard = ScrimmedImageLabelView(
            text: "Caption over a photo",
            imageColor: UIColor(hex: "#C8D2DC"),
            scrimAlpha: 0.0,
            textColor: UIColor(hex: "#FFFFFF")
        )

        // 8. A dynamic colour that returns a DARK value in dark mode. The
        // developer wrote an appearance-aware colour and inverted the
        // branches, so dark mode gets 2.48:1 while light mode gets 4.54:1.
        let adaptiveLabel = UILabel().srcLine()
        adaptiveLabel.text = "Darker in dark mode"
        adaptiveLabel.font = .systemFont(ofSize: 17, weight: .regular)
        adaptiveLabel.textColor = UIColor { traits in
            traits.userInterfaceStyle == .dark
                ? UIColor(hex: "#5A5A5E")   // 2.48:1 on #1C1C1E
                : UIColor(hex: "#767676")   // 4.54:1 on #FFFFFF
        }
        let darkPanel = UIView()
        darkPanel.backgroundColor = UIColor(hex: "#1C1C1E")
        darkPanel.layer.cornerRadius = 8
        embed(adaptiveLabel, in: darkPanel)

        // 9. Increase Contrast handled backwards. The setting is read
        // correctly and the colour moves the wrong way, so enabling the
        // accessibility feature takes the text from 3.44:1 to 2.07:1.
        contrastLabel.text = "Lightens when Increase Contrast is on"
        contrastLabel.font = .systemFont(ofSize: 15, weight: .regular)

        // 10. Fails at every content size, so there is no configuration in
        // which this one passes — 2.10:1 whether scaled up or down.
        let scaled = UIFontMetrics(forTextStyle: .body)
            .scaledFont(for: .systemFont(ofSize: 17, weight: .regular))
        let dynamicLabel = label(
            "Fails at every Dynamic Type size",
            font: scaled,
            color: "#7EB8F0"
        ).srcLine()
        dynamicLabel.adjustsFontForContentSizeCategory = true

        contentStack.axis = .vertical
        contentStack.spacing = 24
        contentStack.alignment = .fill
        contentStack.translatesAutoresizingMaskIntoConstraints = false

        [
            row("1. Label alpha 0.35 — 2.43:1", alphaLabel),
            row("2. Background alpha 0.4 — 2.49:1", translucentPanel),
            row("3. Three stacked layers — near invisible", outerLayer),
            row("4. Blur material — 2.38:1", blurView),
            row("5. Mismatched vibrancy — unverifiable", vibrancyHost),
            row("6. Gradient — 2.88:1 → 1.90:1", gradientView),
            row("7. Image, no scrim — 1.53:1", imageCard),
            row("8. Dark mode inverted — 2.48:1 in dark", darkPanel),
            row("9. High contrast inverted — 3.44 → 2.07", contrastLabel),
            row("10. Dynamic Type — 2.10:1 at all sizes", dynamicLabel)
        ].forEach { contentStack.addArrangedSubview($0) }

        // Rows 11 to 79 follow dark mode, so the page behind them does too.
        let overRows = UIStackView(
            arrangedSubviews: photoTextRows() + opacityTextRows() + largeOverTextRows() + overComponentRows()
        )
        overRows.axis = .vertical
        overRows.spacing = 24
        overRows.alignment = .leading
        overRows.backgroundColor = .systemBackground
        contentStack.addArrangedSubview(overRows)

        let scrollView = UIScrollView()
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)
        scrollView.addSubview(contentStack)
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            contentStack.topAnchor.constraint(equalTo: scrollView.topAnchor, constant: 20),
            contentStack.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor, constant: 20),
            contentStack.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor, constant: -20),
            contentStack.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor, constant: -20),
            contentStack.widthAnchor.constraint(equalTo: scrollView.widthAnchor, constant: -40)
        ])
    }

    // MARK: - 9. High contrast, inverted

    override func traitCollectionDidChange(_ previous: UITraitCollection?) {
        super.traitCollectionDidChange(previous)
        if traitCollection.accessibilityContrast != previous?.accessibilityContrast {
            applyContrastAwareColors()
        }
    }

    private func applyContrastAwareColors() {
        contrastLabel.textColor = traitCollection.accessibilityContrast == .high
            ? UIColor(hex: "#B4B4B4")   // 2.07:1 — worse with the setting ON
            : UIColor(hex: "#8A8A8E")   // 3.44:1
    }

    // MARK: - BB40010 and BB40011: checks by a person

    private func photoTextRows() -> [UIView] {
        // 11. Expect BB40010. The photo is right behind the text.
        let harbor = UILabel().srcLine()
        harbor.text = "Boats in the harbor"
        harbor.font = .systemFont(ofSize: 17, weight: .regular)
        harbor.textColor = .white
        let harborCard = inFront(harbor, of: UIImageView(image: photo))

        // 12. Expect BB40010. A layer over the photo makes it darker, but not enough.
        let island = UILabel().srcLine()
        island.text = "An island at noon"
        island.font = .systemFont(ofSize: 17, weight: .regular)
        island.textColor = .white
        let islandTint = UIView()
        islandTint.backgroundColor = UIColor.black.withAlphaComponent(0.2)
        let islandCard = inFront(inFront(island, of: islandTint), of: UIImageView(image: photo), inset: 0)

        // 13. Expect BB40010. The text is a subview of the image view itself.
        let lighthouse = UILabel().srcLine()
        lighthouse.text = "The old lighthouse"
        lighthouse.font = .systemFont(ofSize: 17, weight: .regular)
        lighthouse.textColor = .white
        let lighthouseCard = UIImageView(image: photo)
        embed(lighthouse, in: lighthouseCard)

        // 14. Expect BB40010. The photo belongs to the card, two views above the text.
        let market = UILabel().srcLine()
        market.text = "Morning at the market"
        market.font = .systemFont(ofSize: 17, weight: .regular)
        market.textColor = .white
        let marketBox = UIView()
        embed(market, in: marketBox)
        let marketCard = inFront(marketBox, of: UIImageView(image: photo), inset: 0)

        // 15. Expect BB40010. A gradient is like a photo: the color behind the letters changes.
        let sunset = UILabel().srcLine()
        sunset.text = "Colors of the sunset"
        sunset.font = .systemFont(ofSize: 17, weight: .regular)
        sunset.textColor = .white
        let sunsetColors = CAGradientLayer()
        sunsetColors.colors = [UIColor(hex: "#FF9F0A").cgColor, UIColor(hex: "#FFD60A").cgColor]
        sunsetColors.startPoint = CGPoint(x: 0, y: 0.5)
        sunsetColors.endPoint = CGPoint(x: 1, y: 0.5)
        sunsetColors.frame = CGRect(x: 0, y: 0, width: 190, height: 45)
        let sunsetCard = UIView()
        sunsetCard.layer.addSublayer(sunsetColors)
        embed(sunset, in: sunsetCard)
        sunsetCard.widthAnchor.constraint(equalToConstant: 190).isActive = true
        sunsetCard.heightAnchor.constraint(equalToConstant: 45).isActive = true

        // 16. Expect BB40010. The photo is the background color of the text.
        let meadow = UILabel().srcLine()
        meadow.text = "Flowers in the meadow"
        meadow.font = .systemFont(ofSize: 17, weight: .regular)
        meadow.textColor = .white
        meadow.backgroundColor = UIColor(patternImage: photo)

        // 17. Expect BB40010. 13pt bold is still standard text.
        let thisWeek = UILabel().srcLine()
        thisWeek.text = "New this week"
        thisWeek.font = .systemFont(ofSize: 13, weight: .bold)
        thisWeek.textColor = .white
        let thisWeekCard = inFront(thisWeek, of: UIImageView(image: photo))

        // 18. Expect BB40010. The body style is standard text at the default text size.
        let pier = UILabel().srcLine()
        pier.text = "A walk along the pier"
        pier.font = .preferredFont(forTextStyle: .body)
        pier.textColor = .white
        let pierCard = inFront(pier, of: UIImageView(image: photo))

        // 19. Expect BB40010. The app decides while it runs whether to show the photo.
        let ferry = UILabel().srcLine()
        ferry.text = "The ferry is delayed"
        ferry.font = .systemFont(ofSize: 17, weight: .regular)
        ferry.textColor = .white
        let ferryCard = inFront(ferry, of: UIImageView(image: daysLate > 0 ? photo : nil))

        return [
            overRow("11. Text over a photo 17pt. Expect BB40010", harborCard),
            overRow("12. Photo with a light tint 17pt. Expect BB40010", islandCard),
            overRow("13. Text inside an image view 17pt. Expect BB40010", lighthouseCard),
            overRow("14. Photo behind a whole card 17pt. Expect BB40010", marketCard),
            overRow("15. Gradient 17pt. Expect BB40010", sunsetCard),
            overRow("16. Photo pattern 17pt. Expect BB40010", meadow),
            overRow("17. Text over a photo 13pt bold. Expect BB40010", thisWeekCard),
            overRow("18. Body style over a photo 17pt. Expect BB40010", pierCard),
            overRow("19. Photo chosen by the app 17pt. Expect BB40010", ferryCard)
        ]
    }

    private func opacityTextRows() -> [UIView] {
        // 20. Expect BB40011. The page shows through the text, and it changes in dark mode.
        let doors = UILabel().srcLine()
        doors.text = "Doors open at seven"
        doors.font = .systemFont(ofSize: 17, weight: .regular)
        doors.textColor = UIColor(hex: "#C7C7CC").withAlphaComponent(0.7)

        // 21. Expect BB40011. The page shows through the background of the text.
        let seats = UILabel().srcLine()
        seats.text = "Two seats are left"
        seats.font = .systemFont(ofSize: 17, weight: .regular)
        seats.textColor = .white
        seats.backgroundColor = UIColor(hex: "#1C1C1E").withAlphaComponent(0.4)

        // 22. Expect BB40011. The opacity belongs to the label, not to its color.
        let today = UILabel().srcLine()
        today.text = "Last updated today"
        today.font = .systemFont(ofSize: 17, weight: .regular)
        today.textColor = UIColor(hex: "#C7C7CC")
        today.alpha = 0.7

        // 23. Expect BB40011. The opacity belongs to the view around the text.
        let friends = UILabel().srcLine()
        friends.text = "Shared with friends"
        friends.font = .systemFont(ofSize: 17, weight: .regular)
        friends.textColor = UIColor(hex: "#C7C7CC")
        let friendsGroup = UIStackView(arrangedSubviews: [friends])
        friendsGroup.alpha = 0.7

        // 24. Expect BB40011. The page shows through both layers.
        let rain = UILabel().srcLine()
        rain.text = "Rain is expected"
        rain.font = .systemFont(ofSize: 17, weight: .regular)
        rain.textColor = .white
        let rainInner = UIView()
        rainInner.backgroundColor = UIColor(hex: "#1C1C1E").withAlphaComponent(0.2)
        embed(rain, in: rainInner)
        let rainOuter = UIView()
        rainOuter.backgroundColor = UIColor(hex: "#1C1C1E").withAlphaComponent(0.25)
        embed(rainInner, in: rainOuter, inset: 6)

        // 25. Expect BB40011. The opacity is a part of the color.
        let members = UILabel().srcLine()
        members.text = "Free for members"
        members.font = .systemFont(ofSize: 17, weight: .regular)
        members.textColor = UIColor(white: 0.78, alpha: 0.7)

        // 26. Expect BB40011. 13pt bold is still standard text.
        let limited = UILabel().srcLine()
        limited.text = "Limited edition"
        limited.font = .systemFont(ofSize: 13, weight: .bold)
        limited.textColor = UIColor(hex: "#C7C7CC").withAlphaComponent(0.7)

        // 27. Expect BB40011. The body style is standard text at the default text size.
        let lunch = UILabel().srcLine()
        lunch.text = "Bring your own lunch"
        lunch.font = .preferredFont(forTextStyle: .body)
        lunch.textColor = UIColor(hex: "#C7C7CC").withAlphaComponent(0.7)

        // 28. Expect BB40011. The app decides while it runs how see-through the text is.
        let expired = UILabel().srcLine()
        expired.text = "Your pass has expired"
        expired.font = .systemFont(ofSize: 17, weight: .regular)
        expired.textColor = UIColor(hex: "#C7C7CC").withAlphaComponent(daysLate > 0 ? 0.7 : 1)

        return [
            overRow("20. See-through text 17pt. Expect BB40011", doors),
            overRow("21. See-through background 17pt. Expect BB40011", seats),
            overRow("22. Faded text 17pt. Expect BB40011", today),
            overRow("23. Faded group 17pt. Expect BB40011", friendsGroup),
            overRow("24. Two see-through layers 17pt. Expect BB40011", rainOuter),
            overRow("25. Color with its own opacity 17pt. Expect BB40011", members),
            overRow("26. See-through text 13pt bold. Expect BB40011", limited),
            overRow("27. See-through body style 17pt. Expect BB40011", lunch),
            overRow("28. Opacity chosen by the app 17pt. Expect BB40011", expired)
        ]
    }

    private func largeOverTextRows() -> [UIView] {
        // 29. Expect BB40014. BB40014 covers large text over an image.
        let fog = UILabel().srcLine()
        fog.text = "Mountains in the fog"
        fog.font = .systemFont(ofSize: 18, weight: .regular)
        fog.textColor = .white
        let fogCard = inFront(fog, of: UIImageView(image: photo))

        // 30. Expect BB40014. 14pt bold is large text too.
        let picks = UILabel().srcLine()
        picks.text = "Editor picks"
        picks.font = .systemFont(ofSize: 14, weight: .bold)
        picks.textColor = .white
        let picksCard = inFront(picks, of: UIImageView(image: photo))

        // 31. Expect BB40016. BB40016 covers large text with opacity.
        let aboard = UILabel().srcLine()
        aboard.text = "Welcome aboard"
        aboard.font = .systemFont(ofSize: 18, weight: .regular)
        aboard.textColor = UIColor(hex: "#C7C7CC").withAlphaComponent(0.7)

        // 32. Expect BB40016. 14pt bold is large text too.
        let guests = UILabel().srcLine()
        guests.text = "Invited guests only"
        guests.font = .systemFont(ofSize: 14, weight: .bold)
        guests.textColor = UIColor(hex: "#C7C7CC").withAlphaComponent(0.7)

        return [
            overRow("29. Text over a photo 18pt. Expect BB40014", fogCard),
            overRow("30. Text over a photo 14pt bold. Expect BB40014", picksCard),
            overRow("31. See-through text 18pt. Expect BB40016", aboard),
            overRow("32. See-through text 14pt bold. Expect BB40016", guests)
        ]
    }

    // MARK: - BB40010 and BB40011: the other components that show text

    /// Not here, because UIKit has no setting for the color: the text of a date picker, of an
    /// alert, and of a context menu. Not here either: the text beside a switch, a stepper, or a
    /// progress bar, because it is a label like the ones in rows 11 to 28.
    private func overComponentRows() -> [UIView] {
        // 33. Expect BB40010. A text box with several lines.
        let notesLabel = fieldLabel("Travel notes")
        let notes = UITextView().srcLine()
        notes.isScrollEnabled = false
        notes.font = .systemFont(ofSize: 17, weight: .regular)
        notes.textColor = .white
        notes.backgroundColor = .clear
        notes.text = "Take the early boat"
        notes.accessibilityLabel = "Travel notes"
        notes.layer.borderColor = UIColor.label.cgColor
        notes.layer.borderWidth = 1
        notes.widthAnchor.constraint(equalToConstant: 260).isActive = true
        let notesCard = inFront(notes, of: UIImageView(image: photo))

        // 34. Expect BB40011. A text box with several lines.
        let packingLabel = fieldLabel("Packing list")
        let packing = UITextView().srcLine()
        packing.isScrollEnabled = false
        packing.font = .systemFont(ofSize: 17, weight: .regular)
        packing.textColor = .white
        packing.backgroundColor = UIColor(hex: "#1C1C1E").withAlphaComponent(0.4)
        packing.text = "Warm coat and boots"
        packing.accessibilityLabel = "Packing list"
        packing.layer.borderColor = UIColor.label.cgColor
        packing.layer.borderWidth = 1
        packing.widthAnchor.constraint(equalToConstant: 260).isActive = true

        // 35. Expect BB40010. The field has its own background image.
        let nicknameLabel = fieldLabel("Nickname")
        let nickname = UITextField().srcLine()
        nickname.font = .systemFont(ofSize: 17, weight: .regular)
        nickname.textColor = .white
        nickname.background = photo
        nickname.text = "Sunny traveler"
        nickname.textContentType = .nickname
        nickname.accessibilityLabel = "Nickname"
        nickname.layer.borderColor = UIColor.label.cgColor
        nickname.layer.borderWidth = 1
        nickname.widthAnchor.constraint(equalToConstant: 260).isActive = true
        nickname.heightAnchor.constraint(equalToConstant: 44).isActive = true

        // 36. Expect BB40011. The text that a person typed.
        let middleNameLabel = fieldLabel("Middle name")
        let middleName = UITextField().srcLine()
        middleName.font = .systemFont(ofSize: 17, weight: .regular)
        middleName.textColor = UIColor(hex: "#C7C7CC").withAlphaComponent(0.7)
        middleName.backgroundColor = .clear
        middleName.text = "Robin"
        middleName.textContentType = .middleName
        middleName.accessibilityLabel = "Middle name"
        middleName.layer.borderColor = UIColor.label.cgColor
        middleName.layer.borderWidth = 1
        middleName.widthAnchor.constraint(equalToConstant: 260).isActive = true
        middleName.heightAnchor.constraint(equalToConstant: 44).isActive = true

        // 37. Expect BB40010. A placeholder is real text and is not exempt.
        let streetLabel = fieldLabel("Street address")
        let street = UITextField().srcLine()
        street.font = .systemFont(ofSize: 17, weight: .regular)
        street.textColor = UIColor(hex: "#3D3D3D")
        street.backgroundColor = .clear
        street.attributedPlaceholder = NSAttributedString(
            string: "Street and number",
            attributes: [.foregroundColor: UIColor.white]
        )
        street.textContentType = .streetAddressLine1
        street.accessibilityLabel = "Street address"
        street.layer.borderColor = UIColor.label.cgColor
        street.layer.borderWidth = 1
        street.widthAnchor.constraint(equalToConstant: 260).isActive = true
        street.heightAnchor.constraint(equalToConstant: 44).isActive = true
        let streetCard = inFront(street, of: UIImageView(image: photo))

        // 38. Expect BB40011. A placeholder is real text and is not exempt.
        let jobLabel = fieldLabel("Job title")
        let job = UITextField().srcLine()
        job.font = .systemFont(ofSize: 17, weight: .regular)
        job.textColor = UIColor(hex: "#3D3D3D")
        job.backgroundColor = .clear
        job.attributedPlaceholder = NSAttributedString(
            string: "Your job title",
            attributes: [.foregroundColor: UIColor(hex: "#C7C7CC").withAlphaComponent(0.7)]
        )
        job.textContentType = .jobTitle
        job.accessibilityLabel = "Job title"
        job.layer.borderColor = UIColor.label.cgColor
        job.layer.borderWidth = 1
        job.widthAnchor.constraint(equalToConstant: 260).isActive = true
        job.heightAnchor.constraint(equalToConstant: 44).isActive = true

        // 39. Expect BB40010. The hint of a password field.
        let newPasswordLabel = fieldLabel("New password")
        let newPassword = UITextField().srcLine()
        newPassword.isSecureTextEntry = true
        newPassword.font = .systemFont(ofSize: 17, weight: .regular)
        newPassword.textColor = UIColor(hex: "#3D3D3D")
        newPassword.backgroundColor = .clear
        newPassword.attributedPlaceholder = NSAttributedString(
            string: "Choose a password",
            attributes: [.foregroundColor: UIColor.white]
        )
        newPassword.textContentType = .newPassword
        newPassword.accessibilityLabel = "New password"
        newPassword.layer.borderColor = UIColor.label.cgColor
        newPassword.layer.borderWidth = 1
        newPassword.widthAnchor.constraint(equalToConstant: 260).isActive = true
        newPassword.heightAnchor.constraint(equalToConstant: 44).isActive = true
        let newPasswordCard = inFront(newPassword, of: UIImageView(image: photo))

        // 40. Expect BB40011. The hint of a password field.
        let confirmPasswordLabel = fieldLabel("Confirm password")
        let confirmPassword = UITextField().srcLine()
        confirmPassword.isSecureTextEntry = true
        confirmPassword.font = .systemFont(ofSize: 17, weight: .regular)
        confirmPassword.textColor = UIColor(hex: "#3D3D3D")
        confirmPassword.backgroundColor = .clear
        confirmPassword.attributedPlaceholder = NSAttributedString(
            string: "Type it once more",
            attributes: [.foregroundColor: UIColor(hex: "#C7C7CC").withAlphaComponent(0.7)]
        )
        confirmPassword.textContentType = .newPassword
        confirmPassword.accessibilityLabel = "Confirm password"
        confirmPassword.layer.borderColor = UIColor.label.cgColor
        confirmPassword.layer.borderWidth = 1
        confirmPassword.widthAnchor.constraint(equalToConstant: 260).isActive = true
        confirmPassword.heightAnchor.constraint(equalToConstant: 44).isActive = true

        // 41. Expect BB40010. The search text. iOS 27 draws glass between the photo and the text.
        let beachSearch = UISearchBar().srcLine()
        beachSearch.searchBarStyle = .minimal
        beachSearch.searchTextField.font = .systemFont(ofSize: 17, weight: .regular)
        beachSearch.searchTextField.textColor = .white
        beachSearch.searchTextField.backgroundColor = .clear
        beachSearch.text = "Sandy bay"
        beachSearch.searchTextField.accessibilityLabel = "Search beaches"
        beachSearch.widthAnchor.constraint(equalToConstant: 300).isActive = true
        let beachSearchCard = inFront(beachSearch, of: UIImageView(image: photo))

        // 42. Expect BB40011. The search text.
        let islandSearch = UISearchBar().srcLine()
        islandSearch.searchBarStyle = .minimal
        islandSearch.searchTextField.font = .systemFont(ofSize: 17, weight: .regular)
        islandSearch.searchTextField.textColor = .white
        islandSearch.searchTextField.backgroundColor = UIColor(hex: "#1C1C1E").withAlphaComponent(0.4)
        islandSearch.text = "Palm island"
        islandSearch.searchTextField.accessibilityLabel = "Search islands"
        islandSearch.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 43. Expect BB40010. The hint of an empty search bar. iOS 27 draws glass between the photo
        // and the text.
        let hotelSearch = UISearchBar().srcLine()
        hotelSearch.searchBarStyle = .minimal
        hotelSearch.searchTextField.font = .systemFont(ofSize: 17, weight: .regular)
        hotelSearch.searchTextField.backgroundColor = .clear
        hotelSearch.searchTextField.attributedPlaceholder = NSAttributedString(
            string: "Search hotels",
            attributes: [.foregroundColor: UIColor.white]
        )
        hotelSearch.searchTextField.accessibilityLabel = "Search hotels"
        hotelSearch.widthAnchor.constraint(equalToConstant: 300).isActive = true
        let hotelSearchCard = inFront(hotelSearch, of: UIImageView(image: photo))

        // 44. Expect BB40011. The hint of an empty search bar.
        let flightSearch = UISearchBar().srcLine()
        flightSearch.searchBarStyle = .minimal
        flightSearch.searchTextField.font = .systemFont(ofSize: 17, weight: .regular)
        flightSearch.searchTextField.backgroundColor = .clear
        flightSearch.searchTextField.attributedPlaceholder = NSAttributedString(
            string: "Search flights",
            attributes: [.foregroundColor: UIColor(hex: "#C7C7CC").withAlphaComponent(0.7)]
        )
        flightSearch.searchTextField.accessibilityLabel = "Search flights"
        flightSearch.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 45. Expect BB40010. The scope buttons below a search bar. The bar has its own image for
        // them. iOS 27 draws glass between the image and the text.
        let mapSearch = UISearchBar().srcLine()
        mapSearch.searchBarStyle = .minimal
        mapSearch.searchTextField.textColor = .label
        mapSearch.text = "Old town"
        mapSearch.searchTextField.accessibilityLabel = "Search maps"
        mapSearch.scopeButtonTitles = ["Roads", "Trails"]
        mapSearch.showsScopeBar = true
        mapSearch.scopeBarBackgroundImage = photo
        mapSearch.setScopeBarButtonBackgroundImage(UIImage(), for: .normal)
        for state in [UIControl.State.normal, .selected] {
            mapSearch.setScopeBarButtonTitleTextAttributes([
                .foregroundColor: UIColor.white,
                .font: UIFont.systemFont(ofSize: 13, weight: .regular)
            ], for: state)
        }
        mapSearch.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 46. Expect BB40011. The scope buttons below a search bar.
        let eventSearch = UISearchBar().srcLine()
        eventSearch.searchBarStyle = .minimal
        eventSearch.searchTextField.textColor = .label
        eventSearch.text = "Jazz"
        eventSearch.searchTextField.accessibilityLabel = "Search events"
        eventSearch.scopeButtonTitles = ["Today", "Tomorrow"]
        eventSearch.showsScopeBar = true
        eventSearch.setScopeBarButtonBackgroundImage(UIImage(), for: .normal)
        for state in [UIControl.State.normal, .selected] {
            eventSearch.setScopeBarButtonTitleTextAttributes([
                .foregroundColor: UIColor(hex: "#C7C7CC").withAlphaComponent(0.7),
                .font: UIFont.systemFont(ofSize: 13, weight: .regular)
            ], for: state)
        }
        eventSearch.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 47. Expect BB40010. The whole sentence and its link are in front of the photo.
        let tidesText = NSMutableAttributedString(
            string: "See the tide tables before you sail.",
            attributes: [.font: UIFont.systemFont(ofSize: 17, weight: .regular), .foregroundColor: UIColor.white]
        )
        tidesText.addAttribute(.link, value: "https://example.com/tides", range: NSRange(location: 8, length: 11))
        let tides = UITextView().srcLine()
        tides.isScrollEnabled = false
        tides.isEditable = false
        tides.backgroundColor = .clear
        tides.attributedText = tidesText
        tides.linkTextAttributes = [
            .foregroundColor: UIColor.white,
            .underlineStyle: NSUnderlineStyle.single.rawValue
        ]
        tides.widthAnchor.constraint(equalToConstant: 300).isActive = true
        let tidesCard = inFront(tides, of: UIImageView(image: photo))

        // 48. Expect BB40011. Only the link is see-through. The rest of the sentence isn't.
        let dressText = NSMutableAttributedString(
            string: "Check the dress code before you go.",
            attributes: [.font: UIFont.systemFont(ofSize: 17, weight: .regular), .foregroundColor: UIColor.label]
        )
        dressText.addAttribute(.link, value: "https://example.com/dress-code", range: NSRange(location: 10, length: 10))
        let dress = UITextView().srcLine()
        dress.isScrollEnabled = false
        dress.isEditable = false
        dress.backgroundColor = .clear
        dress.attributedText = dressText
        dress.linkTextAttributes = [
            .foregroundColor: UIColor(hex: "#C7C7CC").withAlphaComponent(0.7),
            .underlineStyle: NSUnderlineStyle.single.rawValue
        ]
        dress.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 49. Expect BB40010. A link on its own.
        let route = UIButton(type: .custom).srcLine()
        route.setTitle("View the route", for: .normal)
        route.setTitleColor(.white, for: .normal)
        route.titleLabel?.font = .systemFont(ofSize: 17, weight: .regular)
        route.backgroundColor = .clear
        route.accessibilityTraits = .link
        let routeCard = inFront(route, of: UIImageView(image: photo))

        // 50. Expect BB40011. A link on its own.
        let problem = UIButton(type: .custom).srcLine()
        problem.setTitle("Report a problem", for: .normal)
        problem.setTitleColor(UIColor(hex: "#C7C7CC").withAlphaComponent(0.7), for: .normal)
        problem.titleLabel?.font = .systemFont(ofSize: 17, weight: .regular)
        problem.backgroundColor = .clear
        problem.accessibilityTraits = .link

        // 51. Expect BB40010. Only the last word is white.
        let nextFerryText = NSMutableAttributedString(
            string: "The next ferry leaves soon",
            attributes: [.font: UIFont.systemFont(ofSize: 17, weight: .regular), .foregroundColor: UIColor(hex: "#1C1C1E")]
        )
        nextFerryText.addAttribute(.foregroundColor, value: UIColor.white, range: NSRange(location: 22, length: 4))
        let nextFerry = UILabel().srcLine()
        nextFerry.attributedText = nextFerryText
        nextFerry.backgroundColor = .clear
        let nextFerryCard = inFront(nextFerry, of: UIImageView(image: photo))

        // 52. Expect BB40011. Only the last word is see-through.
        let tableText = NSMutableAttributedString(
            string: "Your table is ready",
            attributes: [.font: UIFont.systemFont(ofSize: 17, weight: .regular), .foregroundColor: UIColor.label]
        )
        tableText.addAttribute(.foregroundColor, value: UIColor(hex: "#C7C7CC").withAlphaComponent(0.7), range: NSRange(location: 14, length: 5))
        let table = UILabel().srcLine()
        table.attributedText = tableText
        table.backgroundColor = .clear

        // 53. Expect BB40010. The button has its own background image.
        let tour = UIButton(type: .custom).srcLine()
        tour.setTitle("Start the tour", for: .normal)
        tour.setTitleColor(.white, for: .normal)
        tour.titleLabel?.font = .systemFont(ofSize: 17, weight: .regular)
        tour.setBackgroundImage(photo, for: .normal)
        tour.widthAnchor.constraint(equalToConstant: 180).isActive = true
        tour.heightAnchor.constraint(equalToConstant: 44).isActive = true

        // 54. Expect BB40011. A button.
        let skip = UIButton(type: .custom).srcLine()
        skip.setTitle("Skip this step", for: .normal)
        skip.setTitleColor(.white, for: .normal)
        skip.titleLabel?.font = .systemFont(ofSize: 17, weight: .regular)
        skip.backgroundColor = UIColor(hex: "#1C1C1E").withAlphaComponent(0.4)
        skip.widthAnchor.constraint(equalToConstant: 180).isActive = true
        skip.heightAnchor.constraint(equalToConstant: 44).isActive = true

        // 55. Expect BB40010. The newer way to make a button. The photo is in its configuration.
        var reserveStyle = UIButton.Configuration.filled()
        reserveStyle.attributedTitle = AttributedString(
            "Reserve a seat",
            attributes: AttributeContainer([.font: UIFont.systemFont(ofSize: 17, weight: .regular)])
        )
        reserveStyle.baseForegroundColor = .white
        reserveStyle.baseBackgroundColor = .clear
        reserveStyle.background.image = photo
        reserveStyle.background.imageContentMode = .scaleToFill
        let reserve = UIButton(configuration: reserveStyle).srcLine()

        // 56. Expect BB40011. The newer way to make a button. The colors are in its configuration.
        var postcardStyle = UIButton.Configuration.filled()
        postcardStyle.attributedTitle = AttributedString(
            "Send a postcard",
            attributes: AttributeContainer([.font: UIFont.systemFont(ofSize: 17, weight: .regular)])
        )
        postcardStyle.baseForegroundColor = .white
        postcardStyle.baseBackgroundColor = UIColor(hex: "#1C1C1E").withAlphaComponent(0.4)
        let postcard = UIButton(configuration: postcardStyle).srcLine()

        // 57. Expect BB40010. A button that opens a menu.
        let guide = UIButton(type: .custom).srcLine()
        guide.setTitle("Choose a guide", for: .normal)
        guide.setTitleColor(.white, for: .normal)
        guide.titleLabel?.font = .systemFont(ofSize: 17, weight: .regular)
        guide.setBackgroundImage(photo, for: .normal)
        guide.menu = UIMenu(children: [
            UIAction(title: "Audio guide") { _ in },
            UIAction(title: "Printed guide") { _ in }
        ])
        guide.showsMenuAsPrimaryAction = true
        guide.widthAnchor.constraint(equalToConstant: 180).isActive = true
        guide.heightAnchor.constraint(equalToConstant: 44).isActive = true

        // 58. Expect BB40011. A button that opens a menu.
        let day = UIButton(type: .custom).srcLine()
        day.setTitle("Choose a day", for: .normal)
        day.setTitleColor(UIColor(hex: "#C7C7CC").withAlphaComponent(0.7), for: .normal)
        day.titleLabel?.font = .systemFont(ofSize: 17, weight: .regular)
        day.backgroundColor = .clear
        day.menu = UIMenu(children: [
            UIAction(title: "Saturday") { _ in },
            UIAction(title: "Sunday") { _ in }
        ])
        day.showsMenuAsPrimaryAction = true
        day.widthAnchor.constraint(equalToConstant: 180).isActive = true
        day.heightAnchor.constraint(equalToConstant: 44).isActive = true

        // 59. Expect BB40010. The second line of a button.
        var dayTicketStyle = UIButton.Configuration.plain()
        dayTicketStyle.attributedTitle = AttributedString(
            "Day ticket",
            attributes: AttributeContainer([
                .font: UIFont.systemFont(ofSize: 17, weight: .regular),
                .foregroundColor: UIColor.white
            ])
        )
        dayTicketStyle.attributedSubtitle = AttributedString(
            "Valid until midnight",
            attributes: AttributeContainer([
                .font: UIFont.systemFont(ofSize: 15, weight: .regular),
                .foregroundColor: UIColor.white
            ])
        )
        dayTicketStyle.background.image = photo
        dayTicketStyle.background.imageContentMode = .scaleToFill
        let dayTicket = UIButton(configuration: dayTicketStyle).srcLine()

        // 60. Expect BB40011. The second line of a button.
        var weekTicketStyle = UIButton.Configuration.plain()
        weekTicketStyle.attributedTitle = AttributedString(
            "Week ticket",
            attributes: AttributeContainer([
                .font: UIFont.systemFont(ofSize: 17, weight: .regular),
                .foregroundColor: UIColor.label
            ])
        )
        weekTicketStyle.attributedSubtitle = AttributedString(
            "Valid for seven days",
            attributes: AttributeContainer([
                .font: UIFont.systemFont(ofSize: 15, weight: .regular),
                .foregroundColor: UIColor(hex: "#C7C7CC").withAlphaComponent(0.7)
            ])
        )
        weekTicketStyle.background.backgroundColor = .clear
        let weekTicket = UIButton(configuration: weekTicketStyle).srcLine()

        // 61. Expect BB40010. The titles of a segmented control with its own background image.
        let daytime = UISegmentedControl(items: ["Morning", "Evening"]).srcLine()
        let daytimeText: [NSAttributedString.Key: Any] = [
            .foregroundColor: UIColor.white,
            .font: UIFont.systemFont(ofSize: 13, weight: .regular)
        ]
        daytime.setTitleTextAttributes(daytimeText, for: .normal)
        daytime.setTitleTextAttributes(daytimeText, for: .selected)
        daytime.setBackgroundImage(photo, for: .normal, barMetrics: .default)
        daytime.setBackgroundImage(photo, for: .selected, barMetrics: .default)
        daytime.selectedSegmentIndex = 0
        daytime.heightAnchor.constraint(equalToConstant: 36).isActive = true
        daytime.widthAnchor.constraint(equalToConstant: 200).isActive = true

        // 62. Expect BB40011. The titles of a segmented control, on a plain track.
        let place = UISegmentedControl(items: ["Indoor", "Outdoor"]).srcLine()
        let placeText: [NSAttributedString.Key: Any] = [
            .foregroundColor: UIColor(hex: "#C7C7CC").withAlphaComponent(0.7),
            .font: UIFont.systemFont(ofSize: 13, weight: .regular)
        ]
        place.setTitleTextAttributes(placeText, for: .normal)
        place.setTitleTextAttributes(placeText, for: .selected)
        place.setBackgroundImage(UIImage(), for: .normal, barMetrics: .default)
        place.backgroundColor = .clear
        place.selectedSegmentIndex = 0
        place.heightAnchor.constraint(equalToConstant: 36).isActive = true
        place.widthAnchor.constraint(equalToConstant: 200).isActive = true

        // 63. Expect BB40010. The rows of a picker wheel. Its label is in the class at the end of
        // this file.
        let cabinLabel = fieldLabel("Cabin")
        let cabin = UIPickerView().srcLine()
        cabin.dataSource = photoSource
        cabin.delegate = photoSource
        cabin.accessibilityLabel = "Cabin"
        cabin.backgroundColor = .clear
        cabin.heightAnchor.constraint(equalToConstant: 120).isActive = true
        cabin.widthAnchor.constraint(equalToConstant: 300).isActive = true
        let cabinCard = inFront(cabin, of: UIImageView(image: photo))

        // 64. Expect BB40011. The rows of a picker wheel. Its label is in the class at the end of
        // this file.
        let seatLabel = fieldLabel("Seat")
        let seat = UIPickerView().srcLine()
        seat.dataSource = opacitySource
        seat.delegate = opacitySource
        seat.accessibilityLabel = "Seat"
        seat.backgroundColor = .clear
        seat.heightAnchor.constraint(equalToConstant: 120).isActive = true
        seat.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 65. Expect BB40010. The title of the selected tab. iOS 27 draws the others in its own
        // color. It also draws glass between the photo and the title, and it ignores the bar's own
        // background image, so the photo is behind the bar.
        let homeTabsStyle = UITabBarAppearance()
        homeTabsStyle.configureWithTransparentBackground()
        for item in [homeTabsStyle.stackedLayoutAppearance, homeTabsStyle.inlineLayoutAppearance, homeTabsStyle.compactInlineLayoutAppearance] {
            item.normal.titleTextAttributes = [.foregroundColor: UIColor.white]
            item.selected.titleTextAttributes = [.foregroundColor: UIColor.white]
        }
        let homeTabs = UITabBar().srcLine()
        homeTabs.items = [
            UITabBarItem(title: "Home", image: UIImage(systemName: "house"), tag: 0),
            UITabBarItem(title: "Map", image: UIImage(systemName: "map"), tag: 1)
        ]
        homeTabs.selectedItem = homeTabs.items?.first
        homeTabs.standardAppearance = homeTabsStyle
        homeTabs.scrollEdgeAppearance = homeTabsStyle
        homeTabs.widthAnchor.constraint(equalToConstant: 300).isActive = true
        let homeTabsCard = inFront(homeTabs, of: UIImageView(image: photo))

        // 66. Expect BB40011. The title of the selected tab. iOS 27 draws the others in its own
        // color.
        let newsTabsStyle = UITabBarAppearance()
        newsTabsStyle.configureWithTransparentBackground()
        for item in [newsTabsStyle.stackedLayoutAppearance, newsTabsStyle.inlineLayoutAppearance, newsTabsStyle.compactInlineLayoutAppearance] {
            item.normal.titleTextAttributes = [.foregroundColor: UIColor(hex: "#C7C7CC").withAlphaComponent(0.7)]
            item.selected.titleTextAttributes = [.foregroundColor: UIColor(hex: "#C7C7CC").withAlphaComponent(0.7)]
        }
        let newsTabs = UITabBar().srcLine()
        newsTabs.items = [
            UITabBarItem(title: "News", image: UIImage(systemName: "newspaper"), tag: 0),
            UITabBarItem(title: "Chat", image: UIImage(systemName: "message"), tag: 1)
        ]
        newsTabs.selectedItem = newsTabs.items?.first
        newsTabs.standardAppearance = newsTabsStyle
        newsTabs.scrollEdgeAppearance = newsTabsStyle
        newsTabs.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 67. Expect BB40010. The title of a navigation bar.
        let postcardsBarStyle = UINavigationBarAppearance()
        postcardsBarStyle.configureWithTransparentBackground()
        postcardsBarStyle.backgroundImage = photo
        postcardsBarStyle.backgroundImageContentMode = .scaleToFill
        postcardsBarStyle.titleTextAttributes = [
            .foregroundColor: UIColor.white,
            .font: UIFont.systemFont(ofSize: 17, weight: .regular)
        ]
        let postcardsBar = UINavigationBar().srcLine()
        postcardsBar.standardAppearance = postcardsBarStyle
        postcardsBar.scrollEdgeAppearance = postcardsBarStyle
        postcardsBar.items = [UINavigationItem(title: "Postcards")]
        postcardsBar.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 68. Expect BB40011. The title of a navigation bar.
        let itineraryBarStyle = UINavigationBarAppearance()
        itineraryBarStyle.configureWithTransparentBackground()
        itineraryBarStyle.titleTextAttributes = [
            .foregroundColor: UIColor(hex: "#C7C7CC").withAlphaComponent(0.7),
            .font: UIFont.systemFont(ofSize: 17, weight: .regular)
        ]
        let itineraryBar = UINavigationBar().srcLine()
        itineraryBar.standardAppearance = itineraryBarStyle
        itineraryBar.scrollEdgeAppearance = itineraryBarStyle
        itineraryBar.items = [UINavigationItem(title: "Itinerary")]
        itineraryBar.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 69. Expect BB40010. A text button in a toolbar. iOS 27 draws glass between the photo and
        // the title, and it ignores the bar's own background image, so the photo is behind the bar.
        let share = UIBarButtonItem(title: "Share", style: .plain, target: nil, action: nil)
        for state in [UIControl.State.normal, .highlighted] {
            share.setTitleTextAttributes([
                .foregroundColor: UIColor.white,
                .font: UIFont.systemFont(ofSize: 17, weight: .regular)
            ], for: state)
        }
        let shareBarStyle = UIToolbarAppearance()
        shareBarStyle.configureWithTransparentBackground()
        let shareBar = UIToolbar(frame: CGRect(x: 0, y: 0, width: 300, height: 44)).srcLine()
        shareBar.standardAppearance = shareBarStyle
        shareBar.scrollEdgeAppearance = shareBarStyle
        shareBar.items = [share]
        shareBar.widthAnchor.constraint(equalToConstant: 300).isActive = true
        let shareBarCard = inFront(shareBar, of: UIImageView(image: photo))

        // 70. Expect BB40011. A text button in a toolbar.
        let printing = UIBarButtonItem(title: "Print", style: .plain, target: nil, action: nil)
        for state in [UIControl.State.normal, .highlighted] {
            printing.setTitleTextAttributes([
                .foregroundColor: UIColor(hex: "#C7C7CC").withAlphaComponent(0.7),
                .font: UIFont.systemFont(ofSize: 17, weight: .regular)
            ], for: state)
        }
        let printingBarStyle = UIToolbarAppearance()
        printingBarStyle.configureWithTransparentBackground()
        let printingBar = UIToolbar(frame: CGRect(x: 0, y: 0, width: 300, height: 44)).srcLine()
        printingBar.standardAppearance = printingBarStyle
        printingBar.scrollEdgeAppearance = printingBarStyle
        printingBar.items = [printing]
        printingBar.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 71. Expect BB40010. A row of a table.
        // 72. Expect BB40010. The header above it. Both are in the class at the end of this file.
        let romeTable = UITableView(frame: .zero, style: .plain).srcLine()
        romeTable.dataSource = photoSource
        romeTable.delegate = photoSource
        romeTable.isScrollEnabled = false
        romeTable.sectionHeaderTopPadding = 0
        romeTable.backgroundColor = .clear
        romeTable.heightAnchor.constraint(equalToConstant: 96).isActive = true
        romeTable.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 73. Expect BB40011. A row of a table.
        // 74. Expect BB40011. The header above it. Both are in the class at the end of this file.
        let osloTable = UITableView(frame: .zero, style: .plain).srcLine()
        osloTable.dataSource = opacitySource
        osloTable.delegate = opacitySource
        osloTable.isScrollEnabled = false
        osloTable.sectionHeaderTopPadding = 0
        osloTable.backgroundColor = .clear
        osloTable.heightAnchor.constraint(equalToConstant: 96).isActive = true
        osloTable.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 75. Expect BB40010. A cell of a collection view. It is in the class at the end of this
        // file.
        var boardingPassesStyle = UICollectionLayoutListConfiguration(appearance: .plain)
        boardingPassesStyle.backgroundColor = .clear
        let boardingPasses = UICollectionView(
            frame: .zero,
            collectionViewLayout: UICollectionViewCompositionalLayout.list(using: boardingPassesStyle)
        ).srcLine()
        boardingPasses.register(UICollectionViewListCell.self, forCellWithReuseIdentifier: "cell")
        boardingPasses.dataSource = photoSource
        boardingPasses.isScrollEnabled = false
        boardingPasses.backgroundColor = .clear
        boardingPasses.heightAnchor.constraint(equalToConstant: 60).isActive = true
        boardingPasses.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 76. Expect BB40011. A cell of a collection view. It is in the class at the end of this
        // file.
        var vouchersStyle = UICollectionLayoutListConfiguration(appearance: .plain)
        vouchersStyle.backgroundColor = .clear
        let vouchers = UICollectionView(
            frame: .zero,
            collectionViewLayout: UICollectionViewCompositionalLayout.list(using: vouchersStyle)
        ).srcLine()
        vouchers.register(UICollectionViewListCell.self, forCellWithReuseIdentifier: "cell")
        vouchers.dataSource = opacitySource
        vouchers.isScrollEnabled = false
        vouchers.backgroundColor = .clear
        vouchers.heightAnchor.constraint(equalToConstant: 60).isActive = true
        vouchers.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 77. Expect BB40010. The title and the message of an empty screen.
        var noTicketsStyle = UIContentUnavailableConfiguration.empty()
        noTicketsStyle.text = "No tickets yet"
        noTicketsStyle.textProperties.font = .systemFont(ofSize: 17, weight: .regular)
        noTicketsStyle.textProperties.color = .white
        noTicketsStyle.secondaryText = "Your tickets appear here"
        noTicketsStyle.secondaryTextProperties.font = .systemFont(ofSize: 15, weight: .regular)
        noTicketsStyle.secondaryTextProperties.color = .white
        noTicketsStyle.background.image = photo
        noTicketsStyle.background.imageContentMode = .scaleToFill
        let noTickets = UIContentUnavailableView(configuration: noTicketsStyle).srcLine()
        noTickets.heightAnchor.constraint(equalToConstant: 110).isActive = true
        noTickets.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 78. Expect BB40011. The title and the message of an empty screen.
        var noStampsStyle = UIContentUnavailableConfiguration.empty()
        noStampsStyle.text = "No stamps yet"
        noStampsStyle.textProperties.font = .systemFont(ofSize: 17, weight: .regular)
        noStampsStyle.textProperties.color = .white
        noStampsStyle.secondaryText = "Your stamps appear here"
        noStampsStyle.secondaryTextProperties.font = .systemFont(ofSize: 15, weight: .regular)
        noStampsStyle.secondaryTextProperties.color = .white
        noStampsStyle.background.backgroundColor = UIColor(hex: "#1C1C1E").withAlphaComponent(0.4)
        let noStamps = UIContentUnavailableView(configuration: noStampsStyle).srcLine()
        noStamps.heightAnchor.constraint(equalToConstant: 110).isActive = true
        noStamps.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 79. Expect BB40011. The badge on a tab. A badge can't have an image.
        let offerTabsStyle = UITabBarAppearance()
        offerTabsStyle.configureWithOpaqueBackground()
        offerTabsStyle.backgroundColor = .systemBackground
        for item in [offerTabsStyle.stackedLayoutAppearance, offerTabsStyle.inlineLayoutAppearance, offerTabsStyle.compactInlineLayoutAppearance] {
            for state in [item.normal, item.selected] {
                state.badgeBackgroundColor = UIColor(hex: "#1C1C1E").withAlphaComponent(0.4)
                state.badgeTextAttributes = [
                    .foregroundColor: UIColor.white,
                    .font: UIFont.systemFont(ofSize: 13, weight: .regular)
                ]
                state.titleTextAttributes = [.foregroundColor: UIColor.label]
            }
        }
        let offerTabs = UITabBar().srcLine()
        offerTabs.items = [
            UITabBarItem(title: "Offers", image: UIImage(systemName: "tag"), tag: 0),
            UITabBarItem(title: "Profile", image: UIImage(systemName: "person"), tag: 1)
        ]
        offerTabs.items?.first?.badgeValue = "Hot"
        offerTabs.selectedItem = offerTabs.items?.last
        offerTabs.standardAppearance = offerTabsStyle
        offerTabs.scrollEdgeAppearance = offerTabsStyle
        offerTabs.widthAnchor.constraint(equalToConstant: 300).isActive = true

        return [
            overRow("33. Text box 17pt over a photo. Expect BB40010", labeled(notesLabel, notesCard)),
            overRow("34. Text box 17pt, see-through background. Expect BB40011", labeled(packingLabel, packing)),
            overRow("35. Text field 17pt over a photo. Expect BB40010", labeled(nicknameLabel, nickname)),
            overRow("36. Text field 17pt, see-through text. Expect BB40011", labeled(middleNameLabel, middleName)),
            overRow("37. Placeholder 17pt over a photo. Expect BB40010", labeled(streetLabel, streetCard)),
            overRow("38. Placeholder 17pt, see-through text. Expect BB40011", labeled(jobLabel, job)),
            overRow("39. Password hint 17pt over a photo. Expect BB40010", labeled(newPasswordLabel, newPasswordCard)),
            overRow("40. Password hint 17pt, see-through text. Expect BB40011", labeled(confirmPasswordLabel, confirmPassword)),
            overRow("41. Search text 17pt over a photo. Expect BB40010", beachSearchCard),
            overRow("42. Search text 17pt, see-through background. Expect BB40011", islandSearch),
            overRow("43. Search hint 17pt over a photo. Expect BB40010", hotelSearchCard),
            overRow("44. Search hint 17pt, see-through text. Expect BB40011", flightSearch),
            overRow("45. Search scopes 13pt over a photo. Expect BB40010", mapSearch),
            overRow("46. Search scopes 13pt, see-through text. Expect BB40011", eventSearch),
            overRow("47. Link in text 17pt over a photo. Expect BB40010", tidesCard),
            overRow("48. Link in text 17pt, see-through text. Expect BB40011", dress),
            overRow("49. Link 17pt over a photo. Expect BB40010", routeCard),
            overRow("50. Link 17pt, see-through text. Expect BB40011", problem),
            overRow("51. Colored word 17pt over a photo. Expect BB40010", nextFerryCard),
            overRow("52. Colored word 17pt, see-through text. Expect BB40011", table),
            overRow("53. Button 17pt over a photo. Expect BB40010", tour),
            overRow("54. Button 17pt, see-through background. Expect BB40011", skip),
            overRow("55. Filled button 17pt over a photo. Expect BB40010", reserve),
            overRow("56. Filled button 17pt, see-through background. Expect BB40011", postcard),
            overRow("57. Menu button 17pt over a photo. Expect BB40010", guide),
            overRow("58. Menu button 17pt, see-through text. Expect BB40011", day),
            overRow("59. Button subtitle 15pt over a photo. Expect BB40010", dayTicket),
            overRow("60. Button subtitle 15pt, see-through text. Expect BB40011", weekTicket),
            overRow("61. Segments 13pt over a photo. Expect BB40010", daytime),
            overRow("62. Segments 13pt, see-through text. Expect BB40011", place),
            overRow("63. Picker wheel 17pt over a photo. Expect BB40010", labeled(cabinLabel, cabinCard)),
            overRow("64. Picker wheel 17pt, see-through text. Expect BB40011", labeled(seatLabel, seat)),
            overRow("65. Tab bar item over a photo. Expect BB40010", homeTabsCard),
            overRow("66. Tab bar item, see-through text. Expect BB40011", newsTabs),
            overRow("67. Bar title 17pt over a photo. Expect BB40010", postcardsBar),
            overRow("68. Bar title 17pt, see-through text. Expect BB40011", itineraryBar),
            overRow("69. Toolbar button 17pt over a photo. Expect BB40010", shareBarCard),
            overRow("70. Toolbar button 17pt, see-through text. Expect BB40011", printingBar),
            overRow("71. Table row 17pt over a photo. Expect BB40010. 72. Table header 15pt over a photo. Expect BB40010", romeTable),
            overRow("73. Table row 17pt, see-through background. Expect BB40011. 74. Table header 15pt, see-through text. Expect BB40011", osloTable),
            overRow("75. Collection cell 17pt over a photo. Expect BB40010", boardingPasses),
            overRow("76. Collection cell 17pt, see-through background. Expect BB40011", vouchers),
            overRow("77. Empty state 15pt over a photo. Expect BB40010", noTickets),
            overRow("78. Empty state 15pt, see-through background. Expect BB40011", noStamps),
            overRow("79. Tab badge 13pt, see-through background. Expect BB40011", offerTabs)
        ]
    }

    /// Puts a view in front of another one, such as a text in front of a photo.
    private func inFront(_ front: UIView, of back: UIView, inset: CGFloat = 12) -> UIView {
        let card = UIView()
        embed(back, in: card, inset: 0)
        embed(front, in: card, inset: inset)
        return card
    }

    /// A visible label above its field.
    private func labeled(_ label: UILabel, _ field: UIView) -> UIStackView {
        let stack = UIStackView(arrangedSubviews: [label, field])
        stack.axis = .vertical
        stack.spacing = 4
        stack.alignment = .leading
        return stack
    }

    /// The small label above a field. It follows dark mode, as the page behind it does.
    private func fieldLabel(_ text: String) -> UILabel {
        let l = UILabel()
        l.text = text
        l.font = .systemFont(ofSize: 13, weight: .regular)
        l.textColor = .label
        l.numberOfLines = 0
        return l
    }

    /// A caption above its sample. It follows dark mode, as the page behind it does.
    private func overRow(_ caption: String, _ sample: UIView) -> UIView {
        let c = UILabel()
        c.text = caption
        c.font = .systemFont(ofSize: 11, weight: .medium)
        c.textColor = .label
        c.numberOfLines = 0
        let stack = UIStackView(arrangedSubviews: [c, sample])
        stack.axis = .vertical
        stack.spacing = 6
        stack.alignment = .leading
        return stack
    }

    // MARK: - Helpers

    private func label(_ text: String, font: UIFont, color: String) -> UILabel {
        let l = UILabel()
        l.text = text
        l.font = font
        l.textColor = UIColor(hex: color)
        l.numberOfLines = 0
        return l
    }

    private func embed(_ child: UIView, in parent: UIView, inset: CGFloat = 12) {
        child.translatesAutoresizingMaskIntoConstraints = false
        parent.addSubview(child)
        NSLayoutConstraint.activate([
            child.topAnchor.constraint(equalTo: parent.topAnchor, constant: inset),
            child.bottomAnchor.constraint(equalTo: parent.bottomAnchor, constant: -inset),
            child.leadingAnchor.constraint(equalTo: parent.leadingAnchor, constant: inset),
            child.trailingAnchor.constraint(equalTo: parent.trailingAnchor, constant: -inset)
        ])
    }

    private func row(_ caption: String, _ sample: UIView) -> UIView {
        let c = UILabel()
        c.text = caption
        c.font = .systemFont(ofSize: 11, weight: .medium)
        c.textColor = UIColor(hex: "#3D3D3D")
        c.numberOfLines = 0
        let stack = UIStackView(arrangedSubviews: [c, sample])
        stack.axis = .vertical
        stack.spacing = 6
        stack.alignment = .fill
        return stack
    }
}

// MARK: - BB40010: the picker wheel, the table, and the collection

/// Gives the picker wheel, the table, and the collection of BB40010 their content.
/// The view controller does it for rows 63, 71, 72, and 75.
private final class PhotoSource: NSObject {
    private let photo: UIImage

    init(photo: UIImage) {
        self.photo = photo
    }
}

extension PhotoSource: UIPickerViewDataSource, UIPickerViewDelegate {
    func numberOfComponents(in pickerView: UIPickerView) -> Int { 1 }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int { 1 }

    func pickerView(_ pickerView: UIPickerView, viewForRow row: Int, forComponent component: Int, reusing view: UIView?) -> UIView {
        let choice = UILabel().srcLine()
        choice.text = "Upper deck"
        choice.font = .systemFont(ofSize: 17, weight: .regular)
        choice.textColor = .white
        choice.textAlignment = .center
        return choice
    }
}

extension PhotoSource: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { 1 }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        // 71. Expect BB40010. A row of a table.
        let cell = UITableViewCell(style: .default, reuseIdentifier: nil).srcLine()
        var content = cell.defaultContentConfiguration()
        content.text = "Rome in autumn"
        content.textProperties.font = .systemFont(ofSize: 17, weight: .regular)
        content.textProperties.color = .white
        cell.contentConfiguration = content
        cell.backgroundView = UIImageView(image: photo)
        return cell
    }

    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        // 72. Expect BB40010. The header above the rows.
        let header = UITableViewHeaderFooterView(reuseIdentifier: nil).srcLine()
        var content = header.defaultContentConfiguration()
        content.text = "Past trips"
        content.textProperties.font = .systemFont(ofSize: 15, weight: .regular)
        content.textProperties.color = .white
        header.contentConfiguration = content
        var background = UIBackgroundConfiguration.clear()
        background.image = photo
        background.imageContentMode = .scaleToFill
        header.backgroundConfiguration = background
        header.accessibilityTraits.insert(.header)
        return header
    }

    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat { 50 }
}

extension PhotoSource: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int { 1 }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        // 75. Expect BB40010. A cell of a collection view.
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath).srcLine()
        var content = UIListContentConfiguration.cell()
        content.text = "Boarding pass"
        content.textProperties.font = .systemFont(ofSize: 17, weight: .regular)
        content.textProperties.color = .white
        cell.contentConfiguration = content
        var background = UIBackgroundConfiguration.clear()
        background.image = photo
        background.imageContentMode = .scaleToFill
        cell.backgroundConfiguration = background
        return cell
    }
}

// MARK: - BB40011: the picker wheel, the table, and the collection

/// Gives the picker wheel, the table, and the collection of BB40011 their content.
/// The view controller does it for rows 64, 73, 74, and 76.
private final class OpacitySource: NSObject {}

extension OpacitySource: UIPickerViewDataSource, UIPickerViewDelegate {
    func numberOfComponents(in pickerView: UIPickerView) -> Int { 1 }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int { 1 }

    func pickerView(_ pickerView: UIPickerView, viewForRow row: Int, forComponent component: Int, reusing view: UIView?) -> UIView {
        let choice = UILabel().srcLine()
        choice.text = "Window side"
        choice.font = .systemFont(ofSize: 17, weight: .regular)
        choice.textColor = UIColor(hex: "#C7C7CC").withAlphaComponent(0.7)
        choice.textAlignment = .center
        return choice
    }
}

extension OpacitySource: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { 1 }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        // 73. Expect BB40011. A row of a table.
        let cell = UITableViewCell(style: .default, reuseIdentifier: nil).srcLine()
        var content = cell.defaultContentConfiguration()
        content.text = "Oslo in winter"
        content.textProperties.font = .systemFont(ofSize: 17, weight: .regular)
        content.textProperties.color = .white
        cell.contentConfiguration = content
        cell.backgroundColor = UIColor(hex: "#1C1C1E").withAlphaComponent(0.4)
        return cell
    }

    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        // 74. Expect BB40011. The header above the rows.
        let header = UITableViewHeaderFooterView(reuseIdentifier: nil).srcLine()
        var content = header.defaultContentConfiguration()
        content.text = "Saved trips"
        content.textProperties.font = .systemFont(ofSize: 15, weight: .regular)
        content.textProperties.color = UIColor(hex: "#C7C7CC").withAlphaComponent(0.7)
        header.contentConfiguration = content
        var background = UIBackgroundConfiguration.clear()
        background.backgroundColor = .clear
        header.backgroundConfiguration = background
        header.accessibilityTraits.insert(.header)
        return header
    }

    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat { 50 }
}

extension OpacitySource: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int { 1 }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        // 76. Expect BB40011. A cell of a collection view.
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath).srcLine()
        var content = UIListContentConfiguration.cell()
        content.text = "Hotel voucher"
        content.textProperties.font = .systemFont(ofSize: 17, weight: .regular)
        content.textProperties.color = .white
        cell.contentConfiguration = content
        var background = UIBackgroundConfiguration.clear()
        background.backgroundColor = UIColor(hex: "#1C1C1E").withAlphaComponent(0.4)
        cell.backgroundConfiguration = background
        return cell
    }
}
