import UIKit

/// TEXT CONTRAST — Pass tier, composited and adaptive.
///
/// The solid-background files test arithmetic on two known colours. This
/// file tests the harder half of the problem: cases where neither the text
/// colour nor the background colour used in the calculation is the one
/// written in the source.
///
/// Four things break the naive two-colour comparison:
///
///   • ALPHA. A label at 0.6 alpha is not its assigned colour. The
///     effective colour is the alpha composite of the label over whatever
///     is behind it, and that composite is what the ratio must use.
///   • LAYERING. Translucent views stack. The effective background is the
///     result of compositing every layer down to an opaque one, which may
///     be several views up the hierarchy.
///   • VARIABILITY. Gradients, images and blur give text a background that
///     differs across the text's own bounding box. The ratio must be
///     computed at the WORST point under the glyphs, not at the centre or
///     the average.
///   • ADAPTATION. Dark mode, the high-contrast setting and Dynamic Type
///     each change the inputs at runtime, so a ratio verified once in one
///     configuration proves nothing about the others.
///
/// Scenarios covered (10), all passing AA in every configuration:
///   1.  Label alpha 0.6         effective #666666 on #FFFFFF — 5.74:1
///   2.  Background alpha 0.85   #FFFFFF on effective #3E3E40 — 10.67:1
///   3.  Two stacked layers      #FFFFFF on effective #3E3E40 — 10.67:1
///   4.  Blur material           #3D3D3D on ~#F2F2F2 — 9.70:1
///   5.  Vibrancy label          opaque label instead — 9.70:1
///   6.  Gradient background     white on #0B5FA5 → #1E6B36 — 6.54:1 worst
///   7.  Text over an image      white on scrimmed #5A5E63 — 6.53:1 worst
///   8.  Dark mode variant       #595959 light / #C7C7CC dark — 7.00 / 10.10
///   9.  High-contrast trait     #595959 normal / #3D3D3D high — 7.00 / 10.86
///   10. Dynamic Type boundary   sized so it passes as NORMAL text — 5.74:1
///
/// Scenario 10 is the one most likely to be missed. An 18pt label is large
/// text and only needs 3:1 — but at the xSmall content size a scaled 18pt
/// font renders smaller than 18pt and becomes normal text needing 4.5:1.
/// The safe approach, used here, is to meet the normal-text threshold so
/// the text is compliant at every content size.
///
/// CHECKS BY A PERSON: BB40010 and BB40011, rows 11 to 79.
///
/// BB40010 (standard text over an image) and BB40011 (standard text with opacity) ask a person to
/// check the contrast. No row below needs that check. The code has an image or an opacity value,
/// but the text is in front of a solid color, or the opacity is 1, or WCAG 1.4.3 doesn't apply.
///
/// A check that nobody needs costs time, and people start to ignore the useful ones. An error
/// (BB40018 or BB40020) would be wrong too, because every text passes or doesn't have to.
///
/// The rule lists of the XCTest library and the overlay number these two checks BB40510 and
/// BB40511.
///
/// Rows 33 and up repeat both cases for each component that shows text.
///
/// Rows for BB40010 and BB40011 (69):
///   11. Solid panel over a photo 17pt               expect no result
///   12. Photo under a solid layer 17pt              expect no result
///   13. Text below a photo 17pt                     expect no result
///   14. Solid box on a photo card 17pt              expect no result
///   15. Gradient line below the text 17pt           expect no result
///   16. Photo beside the text 17pt                  expect no result
///   17. Solid badge on a photo 13pt bold            expect no result
///   18. Hidden photo 17pt                           expect no result
///   19. Unavailable button over a photo 17pt        expect no result
///   20. Text at full opacity 17pt                   expect no result
///   21. Background at full opacity 17pt             expect no result
///   22. Invisible text 17pt                         expect no result
///   23. Solid box on a see-through layer 17pt       expect no result
///   24. See-through line below the text 17pt        expect no result
///   25. Color with full opacity 17pt                expect no result
///   26. See-through icon beside the text 13pt bold  expect no result
///   27. See-through shadow 17pt                     expect no result
///   28. Unavailable button at 40% 17pt              expect no result
///   29. Solid panel over a photo 18pt               expect no result
///   30. Solid panel over a photo 14pt bold          expect no result
///   31. Text at full opacity 18pt                   expect no result
///   32. Text at full opacity 14pt bold              expect no result
///   33. Solid text box 17pt over a photo            expect no result
///   34. Text box 17pt at full opacity               expect no result
///   35. Solid text field 17pt over a photo          expect no result
///   36. Text field 17pt at full opacity             expect no result
///   37. Solid placeholder 17pt over a photo         expect no result
///   38. Placeholder 17pt at full opacity            expect no result
///   39. Solid password hint 17pt over a photo       expect no result
///   40. Password hint 17pt at full opacity          expect no result
///   41. Solid search text 17pt over a photo         expect no result
///   42. Search text 17pt at full opacity            expect no result
///   43. Solid search hint 17pt over a photo         expect no result
///   44. Search hint 17pt at full opacity            expect no result
///   45. Solid search scopes 13pt over a photo       expect no result
///   46. Search scopes 13pt at full opacity          expect no result
///   47. Solid link in text 17pt over a photo        expect no result
///   48. Link in text 17pt at full opacity           expect no result
///   49. Solid link 17pt over a photo                expect no result
///   50. Link 17pt at full opacity                   expect no result
///   51. Solid colored word 17pt over a photo        expect no result
///   52. Colored word 17pt at full opacity           expect no result
///   53. Solid button 17pt over a photo              expect no result
///   54. Button 17pt at full opacity                 expect no result
///   55. Solid filled button 17pt over a photo       expect no result
///   56. Filled button 17pt at full opacity          expect no result
///   57. Solid menu button 17pt over a photo         expect no result
///   58. Menu button 17pt at full opacity            expect no result
///   59. Solid button subtitle 15pt over a photo     expect no result
///   60. Button subtitle 15pt at full opacity        expect no result
///   61. Solid segments 13pt over a photo            expect no result
///   62. Segments 13pt at full opacity               expect no result
///   63. Solid picker wheel 17pt over a photo        expect no result
///   64. Picker wheel 17pt at full opacity           expect no result
///   65. Solid tab bar item over a photo             expect no result
///   66. Tab bar item at full opacity                expect no result
///   67. Solid bar title 17pt over a photo           expect no result
///   68. Bar title 17pt at full opacity              expect no result
///   69. Solid toolbar button 17pt over a photo      expect no result
///   70. Toolbar button 17pt at full opacity         expect no result
///   71. Solid table row 17pt over a photo           expect no result
///   72. Solid table header 15pt over a photo        expect no result
///   73. Table row 17pt at full opacity              expect no result
///   74. Table header 15pt at full opacity           expect no result
///   75. Solid collection cell 17pt over a photo     expect no result
///   76. Collection cell 17pt at full opacity        expect no result
///   77. Solid empty state 15pt over a photo         expect no result
///   78. Empty state 15pt at full opacity            expect no result
///   79. Tab badge 13pt at full opacity              expect no result
final class AccessibleTextContrastCompositedPassViewController: UIViewController {

    private let contentStack = UIStackView()
    /// Dark trees in front of a light gray sky.
    private let photo = UIGraphicsImageRenderer(size: CGSize(width: 190, height: 45)).image { context in
        UIColor(white: 0.82, alpha: 1).setFill()
        context.fill(CGRect(x: 0, y: 0, width: 190, height: 45))
        UIColor(white: 0.17, alpha: 1).setFill()
        for x in stride(from: 0, to: 190, by: 20) {
            context.fill(CGRect(x: x, y: 0, width: 10, height: 45))
        }
    }
    private let photoSource = PhotoSource()
    private let opacitySource = OpacitySource()
    private let adaptiveLabel = UILabel().srcLine()
    private let contrastLabel = UILabel().srcLine()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Composited Contrast (Pass)"
        view.backgroundColor = UIColor(hex: "#FFFFFF")
        buildLayout()
        applyContrastAwareColors()
    }

    private func buildLayout() {
        // 1. Label alpha. The assigned colour is pure black, but at 0.6
        // alpha over white the effective colour is #666666. Using the
        // assigned #000000 would report 21:1 and be wrong by a wide
        // margin; the real ratio is 5.74:1, which still passes.
        let alphaLabel = label(
            "Label drawn at 60% alpha",
            font: .systemFont(ofSize: 17, weight: .regular),
            color: "#000000"
        ).srcLine()
        alphaLabel.alpha = 0.6

        // 2. Background alpha. The panel is #1C1C1E at 0.85 over white,
        // compositing to #3E3E40. White text on that is 10.67:1.
        let translucentPanel = UIView()
        translucentPanel.backgroundColor = UIColor(hex: "#1C1C1E").withAlphaComponent(0.85)
        translucentPanel.layer.cornerRadius = 8
        let onPanel = label(
            "White text on a translucent panel",
            font: .systemFont(ofSize: 15, weight: .regular),
            color: "#FFFFFF"
        ).srcLine()
        embed(onPanel, in: translucentPanel)

        // 3. Two stacked translucent layers. Neither layer alone is
        // opaque, so the effective background is the composite of both
        // over the white view behind them. Resolving only one level up
        // gives the wrong answer.
        let outerLayer = UIView()
        outerLayer.backgroundColor = UIColor(hex: "#1C1C1E").withAlphaComponent(0.5)
        outerLayer.layer.cornerRadius = 8
        let innerLayer = UIView()
        innerLayer.backgroundColor = UIColor(hex: "#1C1C1E").withAlphaComponent(0.7)
        innerLayer.layer.cornerRadius = 8
        let onLayers = label(
            "Text over two translucent layers",
            font: .systemFont(ofSize: 15, weight: .regular),
            color: "#FFFFFF"
        ).srcLine()
        embed(onLayers, in: innerLayer)
        embed(innerLayer, in: outerLayer, inset: 6)

        // 4. Blur material. A UIVisualEffectView over a light background
        // resolves to roughly #F2F2F2, so the text colour is chosen
        // against that rather than against the wallpaper behind it. The
        // dark grey used here holds up over any light material.
        let blurView = UIVisualEffectView(effect: UIBlurEffect(style: .systemMaterialLight))
        blurView.layer.cornerRadius = 8
        blurView.clipsToBounds = true
        let onBlur = label(
            "Text over a blur material",
            font: .systemFont(ofSize: 15, weight: .regular),
            color: "#3D3D3D"
        ).srcLine()
        onBlur.translatesAutoresizingMaskIntoConstraints = false
        blurView.contentView.addSubview(onBlur)
        NSLayoutConstraint.activate([
            onBlur.topAnchor.constraint(equalTo: blurView.contentView.topAnchor, constant: 12),
            onBlur.bottomAnchor.constraint(equalTo: blurView.contentView.bottomAnchor, constant: -12),
            onBlur.leadingAnchor.constraint(equalTo: blurView.contentView.leadingAnchor, constant: 12),
            onBlur.trailingAnchor.constraint(equalTo: blurView.contentView.trailingAnchor, constant: -12)
        ])

        // 5. Vibrancy. UIVibrancyEffect deliberately reduces contrast to
        // blend text into its material, which is the opposite of what
        // 1.4.3 requires for primary content. Vibrancy is fine for
        // decorative chrome; here the text that must be read uses a plain
        // opaque colour instead.
        let vibrancyHost = UIVisualEffectView(effect: UIBlurEffect(style: .systemMaterialLight))
        vibrancyHost.layer.cornerRadius = 8
        vibrancyHost.clipsToBounds = true
        let primaryOverMaterial = label(
            "Primary text, no vibrancy applied",
            font: .systemFont(ofSize: 15, weight: .semibold),
            color: "#3D3D3D"
        ).srcLine()
        primaryOverMaterial.translatesAutoresizingMaskIntoConstraints = false
        vibrancyHost.contentView.addSubview(primaryOverMaterial)
        NSLayoutConstraint.activate([
            primaryOverMaterial.topAnchor.constraint(equalTo: vibrancyHost.contentView.topAnchor, constant: 12),
            primaryOverMaterial.bottomAnchor.constraint(equalTo: vibrancyHost.contentView.bottomAnchor, constant: -12),
            primaryOverMaterial.leadingAnchor.constraint(equalTo: vibrancyHost.contentView.leadingAnchor, constant: 12),
            primaryOverMaterial.trailingAnchor.constraint(equalTo: vibrancyHost.contentView.trailingAnchor, constant: -12)
        ])

        // 6. Gradient. Both endpoints are dark enough for white text —
        // 6.57:1 at one end and 6.54:1 at the other — so every point under
        // the glyphs passes. Checking only the midpoint would be luck.
        let gradientView = GradientLabelView(
            text: "White text across a gradient",
            from: UIColor(hex: "#0B5FA5"),
            to: UIColor(hex: "#1E6B36"),
            textColor: UIColor(hex: "#FFFFFF")
        )

        // 7. Text over an image. The image is generated from a known
        // colour so the fixture is deterministic, and a 55% black scrim
        // sits between the image and the text. The scrim is what makes the
        // ratio predictable — without it, contrast depends on whatever
        // photo the user uploaded.
        let imageCard = ScrimmedImageLabelView(
            text: "Caption over a photo",
            imageColor: UIColor(hex: "#C8D2DC"),
            scrimAlpha: 0.55,
            textColor: UIColor(hex: "#FFFFFF")
        )

        // 8. Dark mode. Two explicit colours rather than one fixed value,
        // each verified against its own background: 7.00:1 in light and
        // 10.10:1 in dark. A single hardcoded grey cannot pass both.
        adaptiveLabel.text = "Adapts to light and dark"
        adaptiveLabel.font = .systemFont(ofSize: 17, weight: .regular)
        adaptiveLabel.textColor = UIColor { traits in
            traits.userInterfaceStyle == .dark
                ? UIColor(hex: "#C7C7CC")   // 10.10:1 on #1C1C1E
                : UIColor(hex: "#595959")   // 7.00:1 on #FFFFFF
        }

        // 9. High-contrast trait. When Increase Contrast is on, the system
        // expects content to darken further. This label reads
        // traitCollection.accessibilityContrast and does so.
        contrastLabel.text = "Responds to Increase Contrast"
        contrastLabel.font = .systemFont(ofSize: 15, weight: .regular)

        // 10. Dynamic Type. The font scales, so its rendered size is not
        // the 17pt in the source. This colour meets the NORMAL-text
        // threshold, which holds at every content size — including the
        // small ones where a nominally large font renders under 18pt.
        let scaled = UIFontMetrics(forTextStyle: .body)
            .scaledFont(for: .systemFont(ofSize: 17, weight: .regular))
        let dynamicLabel = label(
            "Scales with Dynamic Type, passes at every size",
            font: scaled,
            color: "#666666"
        ).srcLine()
        dynamicLabel.adjustsFontForContentSizeCategory = true

        contentStack.axis = .vertical
        contentStack.spacing = 24
        contentStack.alignment = .fill
        contentStack.translatesAutoresizingMaskIntoConstraints = false

        [
            row("1. Label alpha 0.6 — 5.74:1", alphaLabel),
            row("2. Background alpha 0.85 — 10.67:1", translucentPanel),
            row("3. Stacked layers — 10.67:1", outerLayer),
            row("4. Blur material — 9.70:1", blurView),
            row("5. No vibrancy on primary text — 9.70:1", vibrancyHost),
            row("6. Gradient — 6.54:1 worst point", gradientView),
            row("7. Image + 55% scrim — 6.53:1 worst point", imageCard),
            row("8. Dark mode — 7.00 light / 10.10 dark", adaptiveLabel),
            row("9. High contrast — 7.00 / 10.86", contrastLabel),
            row("10. Dynamic Type — 5.74:1 at all sizes", dynamicLabel)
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

    // MARK: - 9. High contrast

    override func traitCollectionDidChange(_ previous: UITraitCollection?) {
        super.traitCollectionDidChange(previous)
        if traitCollection.accessibilityContrast != previous?.accessibilityContrast {
            applyContrastAwareColors()
        }
    }

    private func applyContrastAwareColors() {
        contrastLabel.textColor = traitCollection.accessibilityContrast == .high
            ? UIColor(hex: "#3D3D3D")   // 10.86:1
            : UIColor(hex: "#595959")   // 7.00:1
    }

    // MARK: - BB40010 and BB40011: checks by a person

    private func photoTextRows() -> [UIView] {
        // 11. Expect no result. The text has its own solid background, so the photo isn't behind
        // it.
        let harbor = UILabel().srcLine()
        harbor.text = "Boats in the harbor"
        harbor.font = .systemFont(ofSize: 17, weight: .regular)
        harbor.textColor = UIColor(hex: "#1C1C1E")
        harbor.backgroundColor = UIColor(hex: "#FFFFFF")
        let harborCard = inFront(harbor, of: UIImageView(image: photo))

        // 12. Expect no result. A black layer covers the whole photo.
        let island = UILabel().srcLine()
        island.text = "An island at noon"
        island.font = .systemFont(ofSize: 17, weight: .regular)
        island.textColor = .white
        let islandTint = UIView()
        islandTint.backgroundColor = UIColor.black.withAlphaComponent(1)
        let islandCard = inFront(inFront(island, of: islandTint), of: UIImageView(image: photo), inset: 0)

        // 13. Expect no result. The photo ends above the text.
        let lighthouse = UILabel().srcLine()
        lighthouse.text = "The old lighthouse"
        lighthouse.font = .systemFont(ofSize: 17, weight: .regular)
        lighthouse.textColor = UIColor(hex: "#1C1C1E")
        lighthouse.backgroundColor = UIColor(hex: "#FFFFFF")
        let lighthouseCard = UIStackView(arrangedSubviews: [UIImageView(image: photo), lighthouse])
        lighthouseCard.axis = .vertical

        // 14. Expect no result. The photo is behind the card, but the box around the text is solid.
        let market = UILabel().srcLine()
        market.text = "Morning at the market"
        market.font = .systemFont(ofSize: 17, weight: .regular)
        market.textColor = UIColor(hex: "#1C1C1E")
        let marketBox = UIView()
        marketBox.backgroundColor = UIColor(hex: "#FFFFFF")
        embed(market, in: marketBox)
        let marketCard = inFront(marketBox, of: UIImageView(image: photo))

        // 15. Expect no result. The gradient is only a thin line below the text.
        let sunset = UILabel().srcLine()
        sunset.text = "Colors of the sunset"
        sunset.font = .systemFont(ofSize: 17, weight: .regular)
        sunset.textColor = UIColor(hex: "#1C1C1E")
        sunset.backgroundColor = UIColor(hex: "#FFFFFF")
        let sunsetColors = CAGradientLayer()
        sunsetColors.colors = [UIColor(hex: "#5B2C83").cgColor, UIColor(hex: "#F5A9C8").cgColor]
        sunsetColors.frame = CGRect(x: 0, y: 0, width: 300, height: 4)
        let sunsetLine = UIView()
        sunsetLine.layer.addSublayer(sunsetColors)
        sunsetLine.heightAnchor.constraint(equalToConstant: 4).isActive = true
        let sunsetCard = UIStackView(arrangedSubviews: [sunset, sunsetLine])
        sunsetCard.axis = .vertical
        sunsetCard.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 16. Expect no result. The photo is next to the text, not behind it.
        let meadow = UILabel().srcLine()
        meadow.text = "Flowers in the meadow"
        meadow.font = .systemFont(ofSize: 17, weight: .regular)
        meadow.textColor = UIColor(hex: "#1C1C1E")
        meadow.backgroundColor = UIColor(hex: "#FFFFFF")
        let meadowPhoto = UIImageView(image: photo)
        meadowPhoto.widthAnchor.constraint(equalToConstant: 60).isActive = true
        meadowPhoto.heightAnchor.constraint(equalToConstant: 30).isActive = true
        let meadowCard = UIStackView(arrangedSubviews: [meadowPhoto, meadow])
        meadowCard.spacing = 12
        meadowCard.alignment = .center

        // 17. Expect no result. A solid badge on the photo.
        let thisWeek = UILabel().srcLine()
        thisWeek.text = "New this week"
        thisWeek.font = .systemFont(ofSize: 13, weight: .bold)
        thisWeek.textColor = UIColor(hex: "#1C1C1E")
        thisWeek.backgroundColor = UIColor(hex: "#FFFFFF")
        let thisWeekCard = inFront(thisWeek, of: UIImageView(image: photo))

        // 18. Expect no result. The photo is hidden, so the text is on the solid card.
        let pier = UILabel().srcLine()
        pier.text = "A walk along the pier"
        pier.font = .systemFont(ofSize: 17, weight: .regular)
        pier.textColor = UIColor(hex: "#1C1C1E")
        let pierPhoto = UIImageView(image: photo)
        pierPhoto.isHidden = true
        let pierCard = inFront(pier, of: pierPhoto)
        pierCard.backgroundColor = UIColor(hex: "#FFFFFF")

        // 19. Expect no result. WCAG 1.4.3 doesn't apply to a button that nobody can use.
        let ticket = UIButton(type: .custom).srcLine()
        ticket.setTitle("Buy a ticket", for: .normal)
        ticket.setTitleColor(.white, for: .normal)
        ticket.titleLabel?.font = .systemFont(ofSize: 17, weight: .regular)
        ticket.setBackgroundImage(photo, for: .normal)
        ticket.isEnabled = false

        return [
            overRow("11. Solid panel over a photo 17pt. Expect no result", harborCard),
            overRow("12. Photo under a solid layer 17pt. Expect no result", islandCard),
            overRow("13. Text below a photo 17pt. Expect no result", lighthouseCard),
            overRow("14. Solid box on a photo card 17pt. Expect no result", marketCard),
            overRow("15. Gradient line below the text 17pt. Expect no result", sunsetCard),
            overRow("16. Photo beside the text 17pt. Expect no result", meadowCard),
            overRow("17. Solid badge on a photo 13pt bold. Expect no result", thisWeekCard),
            overRow("18. Hidden photo 17pt. Expect no result", pierCard),
            overRow("19. Unavailable button over a photo 17pt. Expect no result", ticket)
        ]
    }

    private func opacityTextRows() -> [UIView] {
        // 20. Expect no result. The opacity is 1, so nothing shows through.
        let doors = UILabel().srcLine()
        doors.text = "Doors open at seven"
        doors.font = .systemFont(ofSize: 17, weight: .regular)
        doors.textColor = UIColor(hex: "#3D3D3D").withAlphaComponent(1)
        doors.backgroundColor = UIColor(hex: "#FFFFFF")

        // 21. Expect no result. The opacity of the background is 1.
        let seats = UILabel().srcLine()
        seats.text = "Two seats are left"
        seats.font = .systemFont(ofSize: 17, weight: .regular)
        seats.textColor = .white
        seats.backgroundColor = UIColor(hex: "#1C1C1E").withAlphaComponent(1)

        // 22. Expect no result. The text isn't shown at all, so there is nothing to read.
        let today = UILabel().srcLine()
        today.text = "Last updated today"
        today.font = .systemFont(ofSize: 17, weight: .regular)
        today.textColor = UIColor(hex: "#3D3D3D")
        today.alpha = 0

        // 23. Expect no result. The layer is see-through, but the box around the text is solid.
        let friends = UILabel().srcLine()
        friends.text = "Shared with friends"
        friends.font = .systemFont(ofSize: 17, weight: .regular)
        friends.textColor = UIColor(hex: "#1C1C1E")
        let friendsBox = UIView()
        friendsBox.backgroundColor = UIColor(hex: "#FFFFFF")
        embed(friends, in: friendsBox)
        let friendsLayer = UIView()
        friendsLayer.backgroundColor = UIColor(hex: "#1C1C1E").withAlphaComponent(0.3)
        embed(friendsBox, in: friendsLayer)

        // 24. Expect no result. Only the line is see-through. It isn't behind the text.
        let rain = UILabel().srcLine()
        rain.text = "Rain is expected"
        rain.font = .systemFont(ofSize: 17, weight: .regular)
        rain.textColor = UIColor(hex: "#1C1C1E")
        rain.backgroundColor = UIColor(hex: "#FFFFFF")
        let rainLine = UIView()
        rainLine.backgroundColor = UIColor(hex: "#1C1C1E").withAlphaComponent(0.3)
        rainLine.heightAnchor.constraint(equalToConstant: 2).isActive = true
        let rainCard = UIStackView(arrangedSubviews: [rain, rainLine])
        rainCard.axis = .vertical

        // 25. Expect no result. The color has an opacity value, but it is 1.
        let members = UILabel().srcLine()
        members.text = "Free for members"
        members.font = .systemFont(ofSize: 17, weight: .regular)
        members.textColor = UIColor(white: 0.24, alpha: 1)
        members.backgroundColor = UIColor(hex: "#FFFFFF")

        // 26. Expect no result. Only the icon is see-through.
        let limited = UILabel().srcLine()
        limited.text = "Limited edition"
        limited.font = .systemFont(ofSize: 13, weight: .bold)
        limited.textColor = UIColor(hex: "#1C1C1E")
        limited.backgroundColor = UIColor(hex: "#FFFFFF")
        let limitedIcon = UIImageView(image: UIImage(systemName: "star"))
        limitedIcon.tintColor = UIColor(hex: "#1C1C1E")
        limitedIcon.alpha = 0.4
        let limitedCard = UIStackView(arrangedSubviews: [limitedIcon, limited])
        limitedCard.spacing = 8

        // 27. Expect no result. Only the shadow around the box is see-through.
        let lunch = UILabel().srcLine()
        lunch.text = "Bring your own lunch"
        lunch.font = .preferredFont(forTextStyle: .body)
        lunch.textColor = UIColor(hex: "#1C1C1E")
        let lunchBox = UIView()
        lunchBox.backgroundColor = UIColor(hex: "#FFFFFF")
        lunchBox.layer.shadowOpacity = 0.3
        lunchBox.layer.shadowRadius = 3
        embed(lunch, in: lunchBox)

        // 28. Expect no result. WCAG 1.4.3 doesn't apply to a button that nobody can use.
        let checkout = UIButton(type: .custom).srcLine()
        checkout.setTitle("Continue to payment", for: .normal)
        checkout.setTitleColor(.white, for: .normal)
        checkout.titleLabel?.font = .systemFont(ofSize: 17, weight: .regular)
        checkout.backgroundColor = UIColor(hex: "#1C1C1E")
        checkout.alpha = 0.4
        checkout.isEnabled = false

        return [
            overRow("20. Text at full opacity 17pt. Expect no result", doors),
            overRow("21. Background at full opacity 17pt. Expect no result", seats),
            overRow("22. Invisible text 17pt. Expect no result", today),
            overRow("23. Solid box on a see-through layer 17pt. Expect no result", friendsLayer),
            overRow("24. See-through line below the text 17pt. Expect no result", rainCard),
            overRow("25. Color with full opacity 17pt. Expect no result", members),
            overRow("26. See-through icon beside the text 13pt bold. Expect no result", limitedCard),
            overRow("27. See-through shadow 17pt. Expect no result", lunchBox),
            overRow("28. Unavailable button at 40% 17pt. Expect no result", checkout)
        ]
    }

    private func largeOverTextRows() -> [UIView] {
        // 29. Expect no result. Large text on its own solid background.
        let fog = UILabel().srcLine()
        fog.text = "Mountains in the fog"
        fog.font = .systemFont(ofSize: 18, weight: .regular)
        fog.textColor = UIColor(hex: "#1C1C1E")
        fog.backgroundColor = UIColor(hex: "#FFFFFF")
        let fogCard = inFront(fog, of: UIImageView(image: photo))

        // 30. Expect no result. 14pt bold is large text too.
        let picks = UILabel().srcLine()
        picks.text = "Editor picks"
        picks.font = .systemFont(ofSize: 14, weight: .bold)
        picks.textColor = UIColor(hex: "#1C1C1E")
        picks.backgroundColor = UIColor(hex: "#FFFFFF")
        let picksCard = inFront(picks, of: UIImageView(image: photo))

        // 31. Expect no result. Large text without any opacity.
        let aboard = UILabel().srcLine()
        aboard.text = "Welcome aboard"
        aboard.font = .systemFont(ofSize: 18, weight: .regular)
        aboard.textColor = UIColor(hex: "#3D3D3D").withAlphaComponent(1)
        aboard.backgroundColor = UIColor(hex: "#FFFFFF")

        // 32. Expect no result. The same at 14pt bold.
        let guests = UILabel().srcLine()
        guests.text = "Invited guests only"
        guests.font = .systemFont(ofSize: 14, weight: .bold)
        guests.textColor = UIColor(hex: "#3D3D3D").withAlphaComponent(1)
        guests.backgroundColor = UIColor(hex: "#FFFFFF")

        return [
            overRow("29. Solid panel over a photo 18pt. Expect no result", fogCard),
            overRow("30. Solid panel over a photo 14pt bold. Expect no result", picksCard),
            overRow("31. Text at full opacity 18pt. Expect no result", aboard),
            overRow("32. Text at full opacity 14pt bold. Expect no result", guests)
        ]
    }

    // MARK: - BB40010 and BB40011: the other components that show text

    /// Not here, because UIKit has no setting for the color: the text of a date picker, of an
    /// alert, and of a context menu. Not here either: the text beside a switch, a stepper, or a
    /// progress bar, because it is a label like the ones in rows 11 to 28.
    private func overComponentRows() -> [UIView] {
        // 33. Expect no result. A text box with several lines.
        let notesLabel = fieldLabel("Travel notes")
        let notes = UITextView().srcLine()
        notes.isScrollEnabled = false
        notes.font = .systemFont(ofSize: 17, weight: .regular)
        notes.textColor = UIColor(hex: "#1C1C1E")
        notes.backgroundColor = UIColor(hex: "#FFFFFF")
        notes.text = "Take the early boat"
        notes.accessibilityLabel = "Travel notes"
        notes.layer.borderColor = UIColor.label.cgColor
        notes.layer.borderWidth = 1
        notes.widthAnchor.constraint(equalToConstant: 260).isActive = true
        let notesCard = inFront(notes, of: UIImageView(image: photo))

        // 34. Expect no result. A text box with several lines.
        let packingLabel = fieldLabel("Packing list")
        let packing = UITextView().srcLine()
        packing.isScrollEnabled = false
        packing.font = .systemFont(ofSize: 17, weight: .regular)
        packing.textColor = .white
        packing.backgroundColor = UIColor(hex: "#1C1C1E").withAlphaComponent(1)
        packing.text = "Warm coat and boots"
        packing.accessibilityLabel = "Packing list"
        packing.layer.borderColor = UIColor.label.cgColor
        packing.layer.borderWidth = 1
        packing.widthAnchor.constraint(equalToConstant: 260).isActive = true

        // 35. Expect no result. The text that a person typed.
        let nicknameLabel = fieldLabel("Nickname")
        let nickname = UITextField().srcLine()
        nickname.font = .systemFont(ofSize: 17, weight: .regular)
        nickname.textColor = UIColor(hex: "#1C1C1E")
        nickname.backgroundColor = UIColor(hex: "#FFFFFF")
        nickname.text = "Sunny traveler"
        nickname.textContentType = .nickname
        nickname.accessibilityLabel = "Nickname"
        nickname.layer.borderColor = UIColor.label.cgColor
        nickname.layer.borderWidth = 1
        nickname.widthAnchor.constraint(equalToConstant: 260).isActive = true
        nickname.heightAnchor.constraint(equalToConstant: 44).isActive = true
        let nicknameCard = inFront(nickname, of: UIImageView(image: photo))

        // 36. Expect no result. The text that a person typed.
        let middleNameLabel = fieldLabel("Middle name")
        let middleName = UITextField().srcLine()
        middleName.font = .systemFont(ofSize: 17, weight: .regular)
        middleName.textColor = UIColor(hex: "#3D3D3D").withAlphaComponent(1)
        middleName.backgroundColor = UIColor(hex: "#FFFFFF")
        middleName.text = "Robin"
        middleName.textContentType = .middleName
        middleName.accessibilityLabel = "Middle name"
        middleName.layer.borderColor = UIColor.label.cgColor
        middleName.layer.borderWidth = 1
        middleName.widthAnchor.constraint(equalToConstant: 260).isActive = true
        middleName.heightAnchor.constraint(equalToConstant: 44).isActive = true

        // 37. Expect no result. A placeholder is real text and is not exempt.
        let streetLabel = fieldLabel("Street address")
        let street = UITextField().srcLine()
        street.font = .systemFont(ofSize: 17, weight: .regular)
        street.textColor = UIColor(hex: "#3D3D3D")
        street.backgroundColor = UIColor(hex: "#FFFFFF")
        street.attributedPlaceholder = NSAttributedString(
            string: "Street and number",
            attributes: [.foregroundColor: UIColor(hex: "#1C1C1E")]
        )
        street.textContentType = .streetAddressLine1
        street.accessibilityLabel = "Street address"
        street.layer.borderColor = UIColor.label.cgColor
        street.layer.borderWidth = 1
        street.widthAnchor.constraint(equalToConstant: 260).isActive = true
        street.heightAnchor.constraint(equalToConstant: 44).isActive = true
        let streetCard = inFront(street, of: UIImageView(image: photo))

        // 38. Expect no result. A placeholder is real text and is not exempt.
        let jobLabel = fieldLabel("Job title")
        let job = UITextField().srcLine()
        job.font = .systemFont(ofSize: 17, weight: .regular)
        job.textColor = UIColor(hex: "#3D3D3D")
        job.backgroundColor = UIColor(hex: "#FFFFFF")
        job.attributedPlaceholder = NSAttributedString(
            string: "Your job title",
            attributes: [.foregroundColor: UIColor(hex: "#3D3D3D").withAlphaComponent(1)]
        )
        job.textContentType = .jobTitle
        job.accessibilityLabel = "Job title"
        job.layer.borderColor = UIColor.label.cgColor
        job.layer.borderWidth = 1
        job.widthAnchor.constraint(equalToConstant: 260).isActive = true
        job.heightAnchor.constraint(equalToConstant: 44).isActive = true

        // 39. Expect no result. The hint of a password field.
        let newPasswordLabel = fieldLabel("New password")
        let newPassword = UITextField().srcLine()
        newPassword.isSecureTextEntry = true
        newPassword.font = .systemFont(ofSize: 17, weight: .regular)
        newPassword.textColor = UIColor(hex: "#3D3D3D")
        newPassword.backgroundColor = UIColor(hex: "#FFFFFF")
        newPassword.attributedPlaceholder = NSAttributedString(
            string: "Choose a password",
            attributes: [.foregroundColor: UIColor(hex: "#1C1C1E")]
        )
        newPassword.textContentType = .newPassword
        newPassword.accessibilityLabel = "New password"
        newPassword.layer.borderColor = UIColor.label.cgColor
        newPassword.layer.borderWidth = 1
        newPassword.widthAnchor.constraint(equalToConstant: 260).isActive = true
        newPassword.heightAnchor.constraint(equalToConstant: 44).isActive = true
        let newPasswordCard = inFront(newPassword, of: UIImageView(image: photo))

        // 40. Expect no result. The hint of a password field.
        let confirmPasswordLabel = fieldLabel("Confirm password")
        let confirmPassword = UITextField().srcLine()
        confirmPassword.isSecureTextEntry = true
        confirmPassword.font = .systemFont(ofSize: 17, weight: .regular)
        confirmPassword.textColor = UIColor(hex: "#3D3D3D")
        confirmPassword.backgroundColor = UIColor(hex: "#FFFFFF")
        confirmPassword.attributedPlaceholder = NSAttributedString(
            string: "Type it once more",
            attributes: [.foregroundColor: UIColor(hex: "#3D3D3D").withAlphaComponent(1)]
        )
        confirmPassword.textContentType = .newPassword
        confirmPassword.accessibilityLabel = "Confirm password"
        confirmPassword.layer.borderColor = UIColor.label.cgColor
        confirmPassword.layer.borderWidth = 1
        confirmPassword.widthAnchor.constraint(equalToConstant: 260).isActive = true
        confirmPassword.heightAnchor.constraint(equalToConstant: 44).isActive = true

        // 41. Expect no result. The search text.
        let beachSearch = UISearchBar().srcLine()
        beachSearch.searchBarStyle = .minimal
        beachSearch.searchTextField.font = .systemFont(ofSize: 17, weight: .regular)
        beachSearch.searchTextField.textColor = .label
        beachSearch.searchTextField.backgroundColor = .systemBackground
        beachSearch.text = "Sandy bay"
        beachSearch.searchTextField.accessibilityLabel = "Search beaches"
        beachSearch.widthAnchor.constraint(equalToConstant: 300).isActive = true
        let beachSearchCard = inFront(beachSearch, of: UIImageView(image: photo))

        // 42. Expect no result. The search text.
        let islandSearch = UISearchBar().srcLine()
        islandSearch.searchBarStyle = .minimal
        islandSearch.searchTextField.font = .systemFont(ofSize: 17, weight: .regular)
        islandSearch.searchTextField.textColor = .label
        islandSearch.searchTextField.backgroundColor = UIColor.systemBackground.withAlphaComponent(1)
        islandSearch.text = "Palm island"
        islandSearch.searchTextField.accessibilityLabel = "Search islands"
        islandSearch.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 43. Expect no result. The hint of an empty search bar.
        let hotelSearch = UISearchBar().srcLine()
        hotelSearch.searchBarStyle = .minimal
        hotelSearch.searchTextField.font = .systemFont(ofSize: 17, weight: .regular)
        hotelSearch.searchTextField.backgroundColor = .systemBackground
        hotelSearch.searchTextField.attributedPlaceholder = NSAttributedString(
            string: "Search hotels",
            attributes: [.foregroundColor: UIColor.label]
        )
        hotelSearch.searchTextField.accessibilityLabel = "Search hotels"
        hotelSearch.widthAnchor.constraint(equalToConstant: 300).isActive = true
        let hotelSearchCard = inFront(hotelSearch, of: UIImageView(image: photo))

        // 44. Expect no result. The hint of an empty search bar.
        let flightSearch = UISearchBar().srcLine()
        flightSearch.searchBarStyle = .minimal
        flightSearch.searchTextField.font = .systemFont(ofSize: 17, weight: .regular)
        flightSearch.searchTextField.backgroundColor = .systemBackground
        flightSearch.searchTextField.attributedPlaceholder = NSAttributedString(
            string: "Search flights",
            attributes: [.foregroundColor: UIColor.label.withAlphaComponent(1)]
        )
        flightSearch.searchTextField.accessibilityLabel = "Search flights"
        flightSearch.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 45. Expect no result. The scope buttons below a search bar.
        let mapSearch = UISearchBar().srcLine()
        mapSearch.searchBarStyle = .minimal
        mapSearch.searchTextField.textColor = .label
        mapSearch.text = "Old town"
        mapSearch.searchTextField.accessibilityLabel = "Search maps"
        mapSearch.scopeButtonTitles = ["Roads", "Trails"]
        mapSearch.showsScopeBar = true
        mapSearch.backgroundColor = .systemBackground
        mapSearch.setScopeBarButtonBackgroundImage(UIImage(), for: .normal)
        for state in [UIControl.State.normal, .selected] {
            mapSearch.setScopeBarButtonTitleTextAttributes([
                .foregroundColor: UIColor.label,
                .font: UIFont.systemFont(ofSize: 13, weight: .regular)
            ], for: state)
        }
        mapSearch.widthAnchor.constraint(equalToConstant: 300).isActive = true
        let mapSearchCard = inFront(mapSearch, of: UIImageView(image: photo))

        // 46. Expect no result. The scope buttons below a search bar.
        let eventSearch = UISearchBar().srcLine()
        eventSearch.searchBarStyle = .minimal
        eventSearch.searchTextField.textColor = .label
        eventSearch.text = "Jazz"
        eventSearch.searchTextField.accessibilityLabel = "Search events"
        eventSearch.scopeButtonTitles = ["Today", "Tomorrow"]
        eventSearch.showsScopeBar = true
        eventSearch.backgroundColor = .systemBackground
        eventSearch.setScopeBarButtonBackgroundImage(UIImage(), for: .normal)
        for state in [UIControl.State.normal, .selected] {
            eventSearch.setScopeBarButtonTitleTextAttributes([
                .foregroundColor: UIColor.label.withAlphaComponent(1),
                .font: UIFont.systemFont(ofSize: 13, weight: .regular)
            ], for: state)
        }
        eventSearch.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 47. Expect no result. A sentence with a link.
        let tidesText = NSMutableAttributedString(
            string: "See the tide tables before you sail.",
            attributes: [.font: UIFont.systemFont(ofSize: 17, weight: .regular), .foregroundColor: UIColor(hex: "#1C1C1E")]
        )
        tidesText.addAttribute(.link, value: "https://example.com/tides", range: NSRange(location: 8, length: 11))
        let tides = UITextView().srcLine()
        tides.isScrollEnabled = false
        tides.isEditable = false
        tides.backgroundColor = UIColor(hex: "#FFFFFF")
        tides.attributedText = tidesText
        tides.linkTextAttributes = [
            .foregroundColor: UIColor(hex: "#1C1C1E"),
            .underlineStyle: NSUnderlineStyle.single.rawValue
        ]
        tides.widthAnchor.constraint(equalToConstant: 300).isActive = true
        let tidesCard = inFront(tides, of: UIImageView(image: photo))

        // 48. Expect no result. A sentence with a link.
        let dressText = NSMutableAttributedString(
            string: "Check the dress code before you go.",
            attributes: [.font: UIFont.systemFont(ofSize: 17, weight: .regular), .foregroundColor: UIColor(hex: "#3D3D3D")]
        )
        dressText.addAttribute(.link, value: "https://example.com/dress-code", range: NSRange(location: 10, length: 10))
        let dress = UITextView().srcLine()
        dress.isScrollEnabled = false
        dress.isEditable = false
        dress.backgroundColor = UIColor(hex: "#FFFFFF")
        dress.attributedText = dressText
        dress.linkTextAttributes = [
            .foregroundColor: UIColor(hex: "#3D3D3D").withAlphaComponent(1),
            .underlineStyle: NSUnderlineStyle.single.rawValue
        ]
        dress.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 49. Expect no result. A link on its own.
        let route = UIButton(type: .custom).srcLine()
        route.setTitle("View the route", for: .normal)
        route.setTitleColor(UIColor(hex: "#1C1C1E"), for: .normal)
        route.titleLabel?.font = .systemFont(ofSize: 17, weight: .regular)
        route.backgroundColor = UIColor(hex: "#FFFFFF")
        route.accessibilityTraits = .link
        let routeCard = inFront(route, of: UIImageView(image: photo))

        // 50. Expect no result. A link on its own.
        let problem = UIButton(type: .custom).srcLine()
        problem.setTitle("Report a problem", for: .normal)
        problem.setTitleColor(UIColor(hex: "#3D3D3D").withAlphaComponent(1), for: .normal)
        problem.titleLabel?.font = .systemFont(ofSize: 17, weight: .regular)
        problem.backgroundColor = UIColor(hex: "#FFFFFF")
        problem.accessibilityTraits = .link

        // 51. Expect no result. The last word has its own color.
        let nextFerryText = NSMutableAttributedString(
            string: "The next ferry leaves soon",
            attributes: [.font: UIFont.systemFont(ofSize: 17, weight: .regular), .foregroundColor: UIColor(hex: "#1C1C1E")]
        )
        nextFerryText.addAttribute(.foregroundColor, value: UIColor(hex: "#3D3D3D"), range: NSRange(location: 22, length: 4))
        let nextFerry = UILabel().srcLine()
        nextFerry.attributedText = nextFerryText
        nextFerry.backgroundColor = UIColor(hex: "#FFFFFF")
        let nextFerryCard = inFront(nextFerry, of: UIImageView(image: photo))

        // 52. Expect no result. The last word has its own color.
        let tableText = NSMutableAttributedString(
            string: "Your table is ready",
            attributes: [.font: UIFont.systemFont(ofSize: 17, weight: .regular), .foregroundColor: UIColor(hex: "#3D3D3D")]
        )
        tableText.addAttribute(.foregroundColor, value: UIColor(hex: "#3D3D3D").withAlphaComponent(1), range: NSRange(location: 14, length: 5))
        let table = UILabel().srcLine()
        table.attributedText = tableText
        table.backgroundColor = UIColor(hex: "#FFFFFF")

        // 53. Expect no result. A button.
        let tour = UIButton(type: .custom).srcLine()
        tour.setTitle("Start the tour", for: .normal)
        tour.setTitleColor(UIColor(hex: "#1C1C1E"), for: .normal)
        tour.titleLabel?.font = .systemFont(ofSize: 17, weight: .regular)
        tour.backgroundColor = UIColor(hex: "#FFFFFF")
        tour.widthAnchor.constraint(equalToConstant: 180).isActive = true
        tour.heightAnchor.constraint(equalToConstant: 44).isActive = true
        let tourCard = inFront(tour, of: UIImageView(image: photo))

        // 54. Expect no result. A button.
        let skip = UIButton(type: .custom).srcLine()
        skip.setTitle("Skip this step", for: .normal)
        skip.setTitleColor(.white, for: .normal)
        skip.titleLabel?.font = .systemFont(ofSize: 17, weight: .regular)
        skip.backgroundColor = UIColor(hex: "#1C1C1E").withAlphaComponent(1)
        skip.widthAnchor.constraint(equalToConstant: 180).isActive = true
        skip.heightAnchor.constraint(equalToConstant: 44).isActive = true

        // 55. Expect no result. The newer way to make a button. The colors are in its
        // configuration.
        var reserveStyle = UIButton.Configuration.filled()
        reserveStyle.attributedTitle = AttributedString(
            "Reserve a seat",
            attributes: AttributeContainer([.font: UIFont.systemFont(ofSize: 17, weight: .regular)])
        )
        reserveStyle.baseForegroundColor = UIColor(hex: "#1C1C1E")
        reserveStyle.baseBackgroundColor = UIColor(hex: "#FFFFFF")
        let reserve = UIButton(configuration: reserveStyle).srcLine()
        let reserveCard = inFront(reserve, of: UIImageView(image: photo))

        // 56. Expect no result. The newer way to make a button. The colors are in its
        // configuration.
        var postcardStyle = UIButton.Configuration.filled()
        postcardStyle.attributedTitle = AttributedString(
            "Send a postcard",
            attributes: AttributeContainer([.font: UIFont.systemFont(ofSize: 17, weight: .regular)])
        )
        postcardStyle.baseForegroundColor = .white
        postcardStyle.baseBackgroundColor = UIColor(hex: "#1C1C1E").withAlphaComponent(1)
        let postcard = UIButton(configuration: postcardStyle).srcLine()

        // 57. Expect no result. A button that opens a menu.
        let guide = UIButton(type: .custom).srcLine()
        guide.setTitle("Choose a guide", for: .normal)
        guide.setTitleColor(UIColor(hex: "#1C1C1E"), for: .normal)
        guide.titleLabel?.font = .systemFont(ofSize: 17, weight: .regular)
        guide.backgroundColor = UIColor(hex: "#FFFFFF")
        guide.menu = UIMenu(children: [
            UIAction(title: "Audio guide") { _ in },
            UIAction(title: "Printed guide") { _ in }
        ])
        guide.showsMenuAsPrimaryAction = true
        guide.widthAnchor.constraint(equalToConstant: 180).isActive = true
        guide.heightAnchor.constraint(equalToConstant: 44).isActive = true
        let guideCard = inFront(guide, of: UIImageView(image: photo))

        // 58. Expect no result. A button that opens a menu.
        let day = UIButton(type: .custom).srcLine()
        day.setTitle("Choose a day", for: .normal)
        day.setTitleColor(UIColor(hex: "#3D3D3D").withAlphaComponent(1), for: .normal)
        day.titleLabel?.font = .systemFont(ofSize: 17, weight: .regular)
        day.backgroundColor = UIColor(hex: "#FFFFFF")
        day.menu = UIMenu(children: [
            UIAction(title: "Saturday") { _ in },
            UIAction(title: "Sunday") { _ in }
        ])
        day.showsMenuAsPrimaryAction = true
        day.widthAnchor.constraint(equalToConstant: 180).isActive = true
        day.heightAnchor.constraint(equalToConstant: 44).isActive = true

        // 59. Expect no result. The second line of a button.
        var dayTicketStyle = UIButton.Configuration.plain()
        dayTicketStyle.attributedTitle = AttributedString(
            "Day ticket",
            attributes: AttributeContainer([
                .font: UIFont.systemFont(ofSize: 17, weight: .regular),
                .foregroundColor: UIColor(hex: "#1C1C1E")
            ])
        )
        dayTicketStyle.attributedSubtitle = AttributedString(
            "Valid until midnight",
            attributes: AttributeContainer([
                .font: UIFont.systemFont(ofSize: 15, weight: .regular),
                .foregroundColor: UIColor(hex: "#1C1C1E")
            ])
        )
        dayTicketStyle.background.backgroundColor = UIColor(hex: "#FFFFFF")
        let dayTicket = UIButton(configuration: dayTicketStyle).srcLine()
        let dayTicketCard = inFront(dayTicket, of: UIImageView(image: photo))

        // 60. Expect no result. The second line of a button.
        var weekTicketStyle = UIButton.Configuration.plain()
        weekTicketStyle.attributedTitle = AttributedString(
            "Week ticket",
            attributes: AttributeContainer([
                .font: UIFont.systemFont(ofSize: 17, weight: .regular),
                .foregroundColor: UIColor(hex: "#3D3D3D")
            ])
        )
        weekTicketStyle.attributedSubtitle = AttributedString(
            "Valid for seven days",
            attributes: AttributeContainer([
                .font: UIFont.systemFont(ofSize: 15, weight: .regular),
                .foregroundColor: UIColor(hex: "#3D3D3D").withAlphaComponent(1)
            ])
        )
        weekTicketStyle.background.backgroundColor = UIColor(hex: "#FFFFFF")
        let weekTicket = UIButton(configuration: weekTicketStyle).srcLine()

        // 61. Expect no result. The titles of a segmented control, on a plain track.
        let daytime = UISegmentedControl(items: ["Morning", "Evening"]).srcLine()
        let daytimeText: [NSAttributedString.Key: Any] = [
            .foregroundColor: UIColor(hex: "#1C1C1E"),
            .font: UIFont.systemFont(ofSize: 13, weight: .regular)
        ]
        daytime.setTitleTextAttributes(daytimeText, for: .normal)
        daytime.setTitleTextAttributes(daytimeText, for: .selected)
        daytime.setBackgroundImage(UIImage(), for: .normal, barMetrics: .default)
        daytime.backgroundColor = UIColor(hex: "#FFFFFF")
        daytime.selectedSegmentIndex = 0
        daytime.heightAnchor.constraint(equalToConstant: 36).isActive = true
        daytime.widthAnchor.constraint(equalToConstant: 200).isActive = true
        let daytimeCard = inFront(daytime, of: UIImageView(image: photo))

        // 62. Expect no result. The titles of a segmented control, on a plain track.
        let place = UISegmentedControl(items: ["Indoor", "Outdoor"]).srcLine()
        let placeText: [NSAttributedString.Key: Any] = [
            .foregroundColor: UIColor(hex: "#3D3D3D").withAlphaComponent(1),
            .font: UIFont.systemFont(ofSize: 13, weight: .regular)
        ]
        place.setTitleTextAttributes(placeText, for: .normal)
        place.setTitleTextAttributes(placeText, for: .selected)
        place.setBackgroundImage(UIImage(), for: .normal, barMetrics: .default)
        place.backgroundColor = UIColor(hex: "#FFFFFF")
        place.selectedSegmentIndex = 0
        place.heightAnchor.constraint(equalToConstant: 36).isActive = true
        place.widthAnchor.constraint(equalToConstant: 200).isActive = true

        // 63. Expect no result. The rows of a picker wheel. Its label is in the class at the end of
        // this file.
        let cabinLabel = fieldLabel("Cabin")
        let cabin = UIPickerView().srcLine()
        cabin.dataSource = photoSource
        cabin.delegate = photoSource
        cabin.accessibilityLabel = "Cabin"
        cabin.backgroundColor = UIColor(hex: "#FFFFFF")
        cabin.heightAnchor.constraint(equalToConstant: 120).isActive = true
        cabin.widthAnchor.constraint(equalToConstant: 300).isActive = true
        let cabinCard = inFront(cabin, of: UIImageView(image: photo))

        // 64. Expect no result. The rows of a picker wheel. Its label is in the class at the end of
        // this file.
        let seatLabel = fieldLabel("Seat")
        let seat = UIPickerView().srcLine()
        seat.dataSource = opacitySource
        seat.delegate = opacitySource
        seat.accessibilityLabel = "Seat"
        seat.backgroundColor = UIColor(hex: "#FFFFFF")
        seat.heightAnchor.constraint(equalToConstant: 120).isActive = true
        seat.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 65. Expect no result. The title of the selected tab. iOS 27 draws the others in its own
        // color.
        let homeTabsStyle = UITabBarAppearance()
        homeTabsStyle.configureWithOpaqueBackground()
        homeTabsStyle.backgroundColor = .systemBackground
        for item in [homeTabsStyle.stackedLayoutAppearance, homeTabsStyle.inlineLayoutAppearance, homeTabsStyle.compactInlineLayoutAppearance] {
            item.normal.titleTextAttributes = [.foregroundColor: UIColor.label]
            item.selected.titleTextAttributes = [.foregroundColor: UIColor.label]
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
        let homeTabsBox = UIView()
        homeTabsBox.backgroundColor = .systemBackground
        let homeTabsCard = inFront(inFront(homeTabs, of: homeTabsBox, inset: 0), of: UIImageView(image: photo))

        // 66. Expect no result. The title of the selected tab. iOS 27 draws the others in its own
        // color.
        let newsTabsStyle = UITabBarAppearance()
        newsTabsStyle.configureWithOpaqueBackground()
        newsTabsStyle.backgroundColor = .systemBackground
        for item in [newsTabsStyle.stackedLayoutAppearance, newsTabsStyle.inlineLayoutAppearance, newsTabsStyle.compactInlineLayoutAppearance] {
            item.normal.titleTextAttributes = [.foregroundColor: UIColor.label.withAlphaComponent(1)]
            item.selected.titleTextAttributes = [.foregroundColor: UIColor.label.withAlphaComponent(1)]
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

        // 67. Expect no result. The title of a navigation bar.
        let postcardsBarStyle = UINavigationBarAppearance()
        postcardsBarStyle.configureWithOpaqueBackground()
        postcardsBarStyle.backgroundColor = UIColor(hex: "#FFFFFF")
        postcardsBarStyle.titleTextAttributes = [
            .foregroundColor: UIColor(hex: "#1C1C1E"),
            .font: UIFont.systemFont(ofSize: 17, weight: .regular)
        ]
        let postcardsBar = UINavigationBar().srcLine()
        postcardsBar.standardAppearance = postcardsBarStyle
        postcardsBar.scrollEdgeAppearance = postcardsBarStyle
        postcardsBar.items = [UINavigationItem(title: "Postcards")]
        postcardsBar.widthAnchor.constraint(equalToConstant: 300).isActive = true
        let postcardsBarCard = inFront(postcardsBar, of: UIImageView(image: photo))

        // 68. Expect no result. The title of a navigation bar.
        let itineraryBarStyle = UINavigationBarAppearance()
        itineraryBarStyle.configureWithOpaqueBackground()
        itineraryBarStyle.backgroundColor = UIColor(hex: "#FFFFFF")
        itineraryBarStyle.titleTextAttributes = [
            .foregroundColor: UIColor(hex: "#3D3D3D").withAlphaComponent(1),
            .font: UIFont.systemFont(ofSize: 17, weight: .regular)
        ]
        let itineraryBar = UINavigationBar().srcLine()
        itineraryBar.standardAppearance = itineraryBarStyle
        itineraryBar.scrollEdgeAppearance = itineraryBarStyle
        itineraryBar.items = [UINavigationItem(title: "Itinerary")]
        itineraryBar.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 69. Expect no result. A text button in a toolbar.
        let share = UIBarButtonItem(title: "Share", style: .plain, target: nil, action: nil)
        for state in [UIControl.State.normal, .highlighted] {
            share.setTitleTextAttributes([
                .foregroundColor: UIColor.label,
                .font: UIFont.systemFont(ofSize: 17, weight: .regular)
            ], for: state)
        }
        let shareBarStyle = UIToolbarAppearance()
        shareBarStyle.configureWithOpaqueBackground()
        shareBarStyle.backgroundColor = .systemBackground
        let shareBar = UIToolbar(frame: CGRect(x: 0, y: 0, width: 300, height: 44)).srcLine()
        shareBar.standardAppearance = shareBarStyle
        shareBar.scrollEdgeAppearance = shareBarStyle
        shareBar.items = [share]
        shareBar.widthAnchor.constraint(equalToConstant: 300).isActive = true
        let shareBarBox = UIView()
        shareBarBox.backgroundColor = .systemBackground
        let shareBarCard = inFront(inFront(shareBar, of: shareBarBox, inset: 0), of: UIImageView(image: photo))

        // 70. Expect no result. A text button in a toolbar.
        let printing = UIBarButtonItem(title: "Print", style: .plain, target: nil, action: nil)
        for state in [UIControl.State.normal, .highlighted] {
            printing.setTitleTextAttributes([
                .foregroundColor: UIColor.label.withAlphaComponent(1),
                .font: UIFont.systemFont(ofSize: 17, weight: .regular)
            ], for: state)
        }
        let printingBarStyle = UIToolbarAppearance()
        printingBarStyle.configureWithOpaqueBackground()
        printingBarStyle.backgroundColor = .systemBackground
        let printingBar = UIToolbar(frame: CGRect(x: 0, y: 0, width: 300, height: 44)).srcLine()
        printingBar.standardAppearance = printingBarStyle
        printingBar.scrollEdgeAppearance = printingBarStyle
        printingBar.items = [printing]
        printingBar.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 71. Expect no result. A row of a table.
        // 72. Expect no result. The header above it. Both are in the class at the end of this file.
        let romeTable = UITableView(frame: .zero, style: .plain).srcLine()
        romeTable.dataSource = photoSource
        romeTable.delegate = photoSource
        romeTable.isScrollEnabled = false
        romeTable.sectionHeaderTopPadding = 0
        romeTable.backgroundView = UIImageView(image: photo)
        romeTable.heightAnchor.constraint(equalToConstant: 96).isActive = true
        romeTable.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 73. Expect no result. A row of a table.
        // 74. Expect no result. The header above it. Both are in the class at the end of this file.
        let osloTable = UITableView(frame: .zero, style: .plain).srcLine()
        osloTable.dataSource = opacitySource
        osloTable.delegate = opacitySource
        osloTable.isScrollEnabled = false
        osloTable.sectionHeaderTopPadding = 0
        osloTable.backgroundColor = UIColor(hex: "#FFFFFF")
        osloTable.heightAnchor.constraint(equalToConstant: 96).isActive = true
        osloTable.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 75. Expect no result. A cell of a collection view. It is in the class at the end of this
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
        boardingPasses.backgroundView = UIImageView(image: photo)
        boardingPasses.heightAnchor.constraint(equalToConstant: 60).isActive = true
        boardingPasses.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 76. Expect no result. A cell of a collection view. It is in the class at the end of this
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
        vouchers.backgroundColor = UIColor(hex: "#FFFFFF")
        vouchers.heightAnchor.constraint(equalToConstant: 60).isActive = true
        vouchers.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 77. Expect no result. The title and the message of an empty screen.
        var noTicketsStyle = UIContentUnavailableConfiguration.empty()
        noTicketsStyle.text = "No tickets yet"
        noTicketsStyle.textProperties.font = .systemFont(ofSize: 17, weight: .regular)
        noTicketsStyle.textProperties.color = UIColor(hex: "#1C1C1E")
        noTicketsStyle.secondaryText = "Your tickets appear here"
        noTicketsStyle.secondaryTextProperties.font = .systemFont(ofSize: 15, weight: .regular)
        noTicketsStyle.secondaryTextProperties.color = UIColor(hex: "#1C1C1E")
        noTicketsStyle.background.backgroundColor = UIColor(hex: "#FFFFFF")
        let noTickets = UIContentUnavailableView(configuration: noTicketsStyle).srcLine()
        noTickets.heightAnchor.constraint(equalToConstant: 110).isActive = true
        noTickets.widthAnchor.constraint(equalToConstant: 300).isActive = true
        let noTicketsCard = inFront(noTickets, of: UIImageView(image: photo))

        // 78. Expect no result. The title and the message of an empty screen.
        var noStampsStyle = UIContentUnavailableConfiguration.empty()
        noStampsStyle.text = "No stamps yet"
        noStampsStyle.textProperties.font = .systemFont(ofSize: 17, weight: .regular)
        noStampsStyle.textProperties.color = .white
        noStampsStyle.secondaryText = "Your stamps appear here"
        noStampsStyle.secondaryTextProperties.font = .systemFont(ofSize: 15, weight: .regular)
        noStampsStyle.secondaryTextProperties.color = .white
        noStampsStyle.background.backgroundColor = UIColor(hex: "#1C1C1E").withAlphaComponent(1)
        let noStamps = UIContentUnavailableView(configuration: noStampsStyle).srcLine()
        noStamps.heightAnchor.constraint(equalToConstant: 110).isActive = true
        noStamps.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 79. Expect no result. The badge on a tab. A badge can't have an image.
        let offerTabsStyle = UITabBarAppearance()
        offerTabsStyle.configureWithOpaqueBackground()
        offerTabsStyle.backgroundColor = .systemBackground
        for item in [offerTabsStyle.stackedLayoutAppearance, offerTabsStyle.inlineLayoutAppearance, offerTabsStyle.compactInlineLayoutAppearance] {
            for state in [item.normal, item.selected] {
                state.badgeBackgroundColor = UIColor(hex: "#1C1C1E").withAlphaComponent(1)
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
            overRow("33. Solid text box 17pt over a photo. Expect no result", labeled(notesLabel, notesCard)),
            overRow("34. Text box 17pt at full opacity. Expect no result", labeled(packingLabel, packing)),
            overRow("35. Solid text field 17pt over a photo. Expect no result", labeled(nicknameLabel, nicknameCard)),
            overRow("36. Text field 17pt at full opacity. Expect no result", labeled(middleNameLabel, middleName)),
            overRow("37. Solid placeholder 17pt over a photo. Expect no result", labeled(streetLabel, streetCard)),
            overRow("38. Placeholder 17pt at full opacity. Expect no result", labeled(jobLabel, job)),
            overRow("39. Solid password hint 17pt over a photo. Expect no result", labeled(newPasswordLabel, newPasswordCard)),
            overRow("40. Password hint 17pt at full opacity. Expect no result", labeled(confirmPasswordLabel, confirmPassword)),
            overRow("41. Solid search text 17pt over a photo. Expect no result", beachSearchCard),
            overRow("42. Search text 17pt at full opacity. Expect no result", islandSearch),
            overRow("43. Solid search hint 17pt over a photo. Expect no result", hotelSearchCard),
            overRow("44. Search hint 17pt at full opacity. Expect no result", flightSearch),
            overRow("45. Solid search scopes 13pt over a photo. Expect no result", mapSearchCard),
            overRow("46. Search scopes 13pt at full opacity. Expect no result", eventSearch),
            overRow("47. Solid link in text 17pt over a photo. Expect no result", tidesCard),
            overRow("48. Link in text 17pt at full opacity. Expect no result", dress),
            overRow("49. Solid link 17pt over a photo. Expect no result", routeCard),
            overRow("50. Link 17pt at full opacity. Expect no result", problem),
            overRow("51. Solid colored word 17pt over a photo. Expect no result", nextFerryCard),
            overRow("52. Colored word 17pt at full opacity. Expect no result", table),
            overRow("53. Solid button 17pt over a photo. Expect no result", tourCard),
            overRow("54. Button 17pt at full opacity. Expect no result", skip),
            overRow("55. Solid filled button 17pt over a photo. Expect no result", reserveCard),
            overRow("56. Filled button 17pt at full opacity. Expect no result", postcard),
            overRow("57. Solid menu button 17pt over a photo. Expect no result", guideCard),
            overRow("58. Menu button 17pt at full opacity. Expect no result", day),
            overRow("59. Solid button subtitle 15pt over a photo. Expect no result", dayTicketCard),
            overRow("60. Button subtitle 15pt at full opacity. Expect no result", weekTicket),
            overRow("61. Solid segments 13pt over a photo. Expect no result", daytimeCard),
            overRow("62. Segments 13pt at full opacity. Expect no result", place),
            overRow("63. Solid picker wheel 17pt over a photo. Expect no result", labeled(cabinLabel, cabinCard)),
            overRow("64. Picker wheel 17pt at full opacity. Expect no result", labeled(seatLabel, seat)),
            overRow("65. Solid tab bar item over a photo. Expect no result", homeTabsCard),
            overRow("66. Tab bar item at full opacity. Expect no result", newsTabs),
            overRow("67. Solid bar title 17pt over a photo. Expect no result", postcardsBarCard),
            overRow("68. Bar title 17pt at full opacity. Expect no result", itineraryBar),
            overRow("69. Solid toolbar button 17pt over a photo. Expect no result", shareBarCard),
            overRow("70. Toolbar button 17pt at full opacity. Expect no result", printingBar),
            overRow("71. Solid table row 17pt over a photo. Expect no result. 72. Solid table header 15pt over a photo. Expect no result", romeTable),
            overRow("73. Table row 17pt at full opacity. Expect no result. 74. Table header 15pt at full opacity. Expect no result", osloTable),
            overRow("75. Solid collection cell 17pt over a photo. Expect no result", boardingPasses),
            overRow("76. Collection cell 17pt at full opacity. Expect no result", vouchers),
            overRow("77. Solid empty state 15pt over a photo. Expect no result", noTicketsCard),
            overRow("78. Empty state 15pt at full opacity. Expect no result", noStamps),
            overRow("79. Tab badge 13pt at full opacity. Expect no result", offerTabs)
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

// MARK: - Shared sample views
// Used by the Partial and Fail tiers too, with different colours passed in,
// so the only difference between tiers is the values rather than the shape.

/// A label over a two-stop linear gradient. The contrast question here is
/// what happens at each end of the gradient, not at its midpoint.
final class GradientLabelView: UIView {

    private let gradient = CAGradientLayer()
    private let label = UILabel()

    init(text: String, from: UIColor, to: UIColor, textColor: UIColor,
         line: Int = #line, file: String = #fileID) {
        super.init(frame: .zero)
        gradient.colors = [from.cgColor, to.cgColor]
        gradient.startPoint = CGPoint(x: 0, y: 0.5)
        gradient.endPoint = CGPoint(x: 1, y: 0.5)
        layer.addSublayer(gradient)
        layer.cornerRadius = 8
        clipsToBounds = true

        label.text = text
        label.font = .systemFont(ofSize: 15, weight: .semibold)
        label.textColor = textColor
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        label.srcLine(line, file: file)
        addSubview(label)
        NSLayoutConstraint.activate([
            label.topAnchor.constraint(equalTo: topAnchor, constant: 14),
            label.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -14),
            label.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 14),
            label.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -14)
        ])
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    override func layoutSubviews() {
        super.layoutSubviews()
        gradient.frame = bounds
    }
}

/// A label over a generated image with an optional black scrim between
/// them. The image is drawn from a fixed colour rather than loaded from an
/// asset, so the effective background is known and the fixture produces the
/// same ratio on every machine.
final class ScrimmedImageLabelView: UIView {

    private let imageView = UIImageView()
    private let scrim = UIView()
    private let label = UILabel()

    init(text: String, imageColor: UIColor, scrimAlpha: CGFloat, textColor: UIColor,
         line: Int = #line, file: String = #fileID) {
        super.init(frame: .zero)
        layer.cornerRadius = 8
        clipsToBounds = true

        imageView.image = UIGraphicsImageRenderer(size: CGSize(width: 4, height: 4)).image { ctx in
            imageColor.setFill()
            ctx.fill(CGRect(x: 0, y: 0, width: 4, height: 4))
        }
        imageView.contentMode = .scaleToFill

        scrim.backgroundColor = UIColor(hex: "#000000").withAlphaComponent(scrimAlpha)

        label.text = text
        label.font = .systemFont(ofSize: 15, weight: .semibold)
        label.textColor = textColor
        label.numberOfLines = 0
        label.srcLine(line, file: file)

        [imageView, scrim, label].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            addSubview($0)
        }
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: topAnchor),
            imageView.bottomAnchor.constraint(equalTo: bottomAnchor),
            imageView.leadingAnchor.constraint(equalTo: leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: trailingAnchor),

            scrim.topAnchor.constraint(equalTo: topAnchor),
            scrim.bottomAnchor.constraint(equalTo: bottomAnchor),
            scrim.leadingAnchor.constraint(equalTo: leadingAnchor),
            scrim.trailingAnchor.constraint(equalTo: trailingAnchor),

            label.topAnchor.constraint(equalTo: topAnchor, constant: 16),
            label.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -16),
            label.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            label.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16)
        ])
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
}

// MARK: - BB40010: the picker wheel, the table, and the collection

/// Gives the picker wheel, the table, and the collection of BB40010 their content.
/// The view controller does it for rows 63, 71, 72, and 75.
private final class PhotoSource: NSObject {}

extension PhotoSource: UIPickerViewDataSource, UIPickerViewDelegate {
    func numberOfComponents(in pickerView: UIPickerView) -> Int { 1 }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int { 1 }

    func pickerView(_ pickerView: UIPickerView, viewForRow row: Int, forComponent component: Int, reusing view: UIView?) -> UIView {
        let choice = UILabel().srcLine()
        choice.text = "Upper deck"
        choice.font = .systemFont(ofSize: 17, weight: .regular)
        choice.textColor = UIColor(hex: "#1C1C1E")
        choice.textAlignment = .center
        return choice
    }
}

extension PhotoSource: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { 1 }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        // 71. Expect no result. A row of a table.
        let cell = UITableViewCell(style: .default, reuseIdentifier: nil).srcLine()
        var content = cell.defaultContentConfiguration()
        content.text = "Rome in autumn"
        content.textProperties.font = .systemFont(ofSize: 17, weight: .regular)
        content.textProperties.color = UIColor(hex: "#1C1C1E")
        cell.contentConfiguration = content
        cell.backgroundColor = UIColor(hex: "#FFFFFF")
        return cell
    }

    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        // 72. Expect no result. The header above the rows.
        let header = UITableViewHeaderFooterView(reuseIdentifier: nil).srcLine()
        var content = header.defaultContentConfiguration()
        content.text = "Past trips"
        content.textProperties.font = .systemFont(ofSize: 15, weight: .regular)
        content.textProperties.color = UIColor(hex: "#1C1C1E")
        header.contentConfiguration = content
        var background = UIBackgroundConfiguration.clear()
        background.backgroundColor = UIColor(hex: "#FFFFFF")
        header.backgroundConfiguration = background
        header.accessibilityTraits.insert(.header)
        return header
    }

    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat { 50 }
}

extension PhotoSource: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int { 1 }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        // 75. Expect no result. A cell of a collection view.
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath).srcLine()
        var content = UIListContentConfiguration.cell()
        content.text = "Boarding pass"
        content.textProperties.font = .systemFont(ofSize: 17, weight: .regular)
        content.textProperties.color = UIColor(hex: "#1C1C1E")
        cell.contentConfiguration = content
        var background = UIBackgroundConfiguration.clear()
        background.backgroundColor = UIColor(hex: "#FFFFFF")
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
        choice.textColor = UIColor(hex: "#3D3D3D").withAlphaComponent(1)
        choice.textAlignment = .center
        return choice
    }
}

extension OpacitySource: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { 1 }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        // 73. Expect no result. A row of a table.
        let cell = UITableViewCell(style: .default, reuseIdentifier: nil).srcLine()
        var content = cell.defaultContentConfiguration()
        content.text = "Oslo in winter"
        content.textProperties.font = .systemFont(ofSize: 17, weight: .regular)
        content.textProperties.color = .white
        cell.contentConfiguration = content
        cell.backgroundColor = UIColor(hex: "#1C1C1E").withAlphaComponent(1)
        return cell
    }

    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        // 74. Expect no result. The header above the rows.
        let header = UITableViewHeaderFooterView(reuseIdentifier: nil).srcLine()
        var content = header.defaultContentConfiguration()
        content.text = "Saved trips"
        content.textProperties.font = .systemFont(ofSize: 15, weight: .regular)
        content.textProperties.color = UIColor(hex: "#3D3D3D").withAlphaComponent(1)
        header.contentConfiguration = content
        var background = UIBackgroundConfiguration.clear()
        background.backgroundColor = UIColor(hex: "#FFFFFF")
        header.backgroundConfiguration = background
        header.accessibilityTraits.insert(.header)
        return header
    }

    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat { 50 }
}

extension OpacitySource: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int { 1 }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        // 76. Expect no result. A cell of a collection view.
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath).srcLine()
        var content = UIListContentConfiguration.cell()
        content.text = "Hotel voucher"
        content.textProperties.font = .systemFont(ofSize: 17, weight: .regular)
        content.textProperties.color = .white
        cell.contentConfiguration = content
        var background = UIBackgroundConfiguration.clear()
        background.backgroundColor = UIColor(hex: "#1C1C1E").withAlphaComponent(1)
        cell.backgroundConfiguration = background
        return cell
    }
}
