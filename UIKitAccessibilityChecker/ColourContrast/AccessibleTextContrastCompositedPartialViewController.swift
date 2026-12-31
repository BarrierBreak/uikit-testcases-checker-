import UIKit

/// TEXT CONTRAST — Partial tier, composited and adaptive.
///
/// The unifying failure in rows 1 to 10 is CONFIGURATION DEPENDENCE. Every sample
/// passes somewhere: in light mode, at the default text size, at the left
/// end of the gradient, with Increase Contrast off, or on the part of the
/// photo that happens to be dark. Test once in one configuration and this
/// entire screen looks compliant.
///
/// That makes this the tier that determines whether the ruleset is
/// genuinely useful. A checker that samples one pixel, or reads the
/// assigned colour instead of the composited one, or runs only in light
/// mode at the default content size, reports zero findings on this file.
///
/// Scenarios covered (10):
///   1.  Label alpha 0.5        effective #808080 on #FFFFFF — 3.95:1
///                              (passes as large text, fails as normal)
///   2.  Background alpha 0.6   #FFFFFF on effective #777778 — 4.47:1
///                              (0.03 under the bar)
///   3.  Stacked layers         resolves lighter than either layer implies
///   4.  Blur material          #767676 on ~#F2F2F2 — 4.06:1
///   5.  Vibrancy label         secondary vibrancy on a light material
///   6.  Gradient               6.57:1 at one end, 2.88:1 at the other
///   7.  Image + weak scrim     scrim only 30% — 3.11:1 worst point
///   8.  Dark mode              7.00:1 light, 2.48:1 dark — one hardcoded grey
///   9.  High contrast          ignores accessibilityContrast entirely
///   10. Dynamic Type           18pt passes as large at default, becomes
///                              normal text at xSmall and fails
///
/// Scenario 10 deserves its own rule. The label is 18pt at the default
/// content size, which is large text needing 3:1, and 3.87:1 clears it. At
/// the xSmall content size the scaled font renders below 18pt, the text
/// becomes normal text needing 4.5:1, and the same colour now fails. The
/// threshold must be chosen from the RENDERED size at the content size
/// under test, not from the nominal size in the source.
///
/// CHECKS BY A PERSON: BB40010 and BB40011, rows 11 to 79.
///
/// BB40010 (standard text over an image) and BB40011 (standard text with opacity) ask a person to
/// check the contrast. The color behind the letters isn't the same everywhere, or it changes with
/// the page, so one measurement isn't enough.
///
/// Each of these rows passes in one place and fails in another. The photo shows dark trees in front
/// of a light gray sky: white text is 14.1:1 on a tree and 1.5:1 on the sky. The rows with opacity
/// pass in light mode, with 8:1 or more. In dark mode, the page behind them is black, and they
/// fail.
///
/// iOS 27 draws glass between a photo and the text of a search bar, a tab bar, and a toolbar. The
/// text there is dark. It passes in light mode, where the glass is light, and fails in dark mode.
///
/// Rows 29 to 32 show large text (18pt, or 14pt bold). It has its own checks: BB40014 over an image
/// and BB40016 with opacity. BB40010 and BB40011 must not report it.
///
/// A gradient counts as an image, because the color behind the letters changes in the same way.
///
/// In light mode, an error (BB40018 or BB40020) would be wrong on the rows with opacity.
///
/// The rule lists of the XCTest library and the overlay number these two checks BB40510 and
/// BB40511, and the ones for large text BB40514 and BB40516.
///
/// Rows 33 to 79 repeat both cases for each component that shows text. A navigation bar, a button,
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
/// CHECKS BY A PERSON, LARGE TEXT: BB40014 and BB40016, rows 29 to 32 and 80 to 148.
///
/// Large text is at least 18pt, or at least 14pt and bold. It needs 3:1 instead of 4.5:1. BB40014
/// (large text over an image) and BB40016 (large text with opacity) ask a person to check it, for
/// the same reasons as BB40010 and BB40011, which must not report these rows.
///
/// The colors are the same as in rows 11 to 79. Each of these rows passes in one place and fails in
/// another, with the lower limit too: white text is 14.1:1 on a tree and 1.5:1 on the sky, and text
/// with opacity is 8:1 or more in light mode and less than 3:1 in dark mode. Text on glass passes
/// in light mode, and fails in dark mode where the photo is dark.
///
/// Rows 80 to 99 show other ways to write large text. Rows 100 to 148 repeat both cases for each
/// component that shows text.
///
/// Rows for BB40014 and BB40016 (69, and rows 29 to 32 above):
///   80. Photo with a light tint 18pt                  expect BB40014
///   81. Text inside an image view 18pt                expect BB40014
///   82. Photo behind a whole card 18pt                expect BB40014
///   83. Gradient 18pt                                 expect BB40014
///   84. Photo pattern 18pt                            expect BB40014
///   85. Text over a photo 14pt heavy                  expect BB40014
///   86. Text over a photo, bold font 14pt             expect BB40014
///   87. Title style over a photo 28pt                 expect BB40014
///   88. Custom font over a photo 18pt                 expect BB40014
///   89. Photo chosen by the app 18pt                  expect BB40014
///   90. See-through background 18pt                   expect BB40016
///   91. Faded text 18pt                               expect BB40016
///   92. Faded group 18pt                              expect BB40016
///   93. Two see-through layers 18pt                   expect BB40016
///   94. Color with its own opacity 18pt               expect BB40016
///   95. See-through text 14pt heavy                   expect BB40016
///   96. See-through text, bold font 14pt              expect BB40016
///   97. See-through title style 28pt                  expect BB40016
///   98. See-through custom font 18pt                  expect BB40016
///   99. Opacity chosen by the app 18pt                expect BB40016
///   100. Text box 18pt over a photo                    expect BB40014
///   101. Text box 18pt, see-through background         expect BB40016
///   102. Text field 18pt over a photo                  expect BB40014
///   103. Text field 18pt, see-through text             expect BB40016
///   104. Placeholder 18pt over a photo                 expect BB40014
///   105. Placeholder 18pt, see-through text            expect BB40016
///   106. Password hint 18pt over a photo               expect BB40014
///   107. Password hint 18pt, see-through text          expect BB40016
///   108. Search text 18pt over a photo                 expect BB40014
///   109. Search text 18pt, see-through background      expect BB40016
///   110. Search hint 18pt over a photo                 expect BB40014
///   111. Search hint 18pt, see-through text            expect BB40016
///   112. Search scopes 14pt bold over a photo          expect BB40014
///   113. Search scopes 14pt bold, see-through text     expect BB40016
///   114. Link in text 18pt over a photo                expect BB40014
///   115. Link in text 18pt, see-through text           expect BB40016
///   116. Link 18pt over a photo                        expect BB40014
///   117. Link 18pt, see-through text                   expect BB40016
///   118. Colored word 18pt over a photo                expect BB40014
///   119. Colored word 18pt, see-through text           expect BB40016
///   120. Button 18pt over a photo                      expect BB40014
///   121. Button 18pt, see-through background           expect BB40016
///   122. Filled button 18pt over a photo               expect BB40014
///   123. Filled button 18pt, see-through background    expect BB40016
///   124. Menu button 18pt over a photo                 expect BB40014
///   125. Menu button 18pt, see-through text            expect BB40016
///   126. Button subtitle 18pt over a photo             expect BB40014
///   127. Button subtitle 18pt, see-through text        expect BB40016
///   128. Segments 14pt bold over a photo               expect BB40014
///   129. Segments 14pt bold, see-through text          expect BB40016
///   130. Picker wheel 18pt over a photo                expect BB40014
///   131. Picker wheel 18pt, see-through text           expect BB40016
///   132. Tab bar item 14pt bold over a photo           expect BB40014
///   133. Tab bar item 14pt bold, see-through text      expect BB40016
///   134. Bar title 18pt over a photo                   expect BB40014
///   135. Bar title 18pt, see-through text              expect BB40016
///   136. Large bar title 34pt over a photo             expect BB40014
///   137. Large bar title 34pt, see-through text        expect BB40016
///   138. Toolbar button 18pt over a photo              expect BB40014
///   139. Toolbar button 18pt, see-through text         expect BB40016
///   140. Table row 18pt over a photo                   expect BB40014
///   141. Table header 18pt over a photo                expect BB40014
///   142. Table row 18pt, see-through background        expect BB40016
///   143. Table header 18pt, see-through text           expect BB40016
///   144. Collection cell 18pt over a photo             expect BB40014
///   145. Collection cell 18pt, see-through background  expect BB40016
///   146. Empty state 18pt over a photo                 expect BB40014
///   147. Empty state 18pt, see-through background      expect BB40016
///   148. Tab badge 14pt bold, see-through background   expect BB40016
final class AccessibleTextContrastCompositedPartialViewController: UIViewController {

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
    /// The app learns this while it runs.
    private var daysLate = 2
    private lazy var photoSource = PhotoSource(photo: photo)
    private let opacitySource = OpacitySource()
    private lazy var largePhotoSource = LargePhotoSource(photo: photo)
    private let largeOpacitySource = LargeOpacitySource()
    private let adaptiveLabel = UILabel().srcLine()
    private let contrastLabel = UILabel().srcLine()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Composited Contrast (Partial)"
        view.backgroundColor = UIColor(hex: "#FFFFFF")
        buildLayout()
    }

    private func buildLayout() {
        // 1. Alpha 0.5 composites black to #808080 — 3.95:1. Enough for
        // large text, short for the 17pt body text it is used on. Reading
        // the assigned colour would report 21:1.
        let alphaLabel = label(
            "Label drawn at 50% alpha",
            font: .systemFont(ofSize: 17, weight: .regular),
            color: "#000000"
        ).srcLine()
        alphaLabel.alpha = 0.5

        // 2. Background alpha 0.6 composites #1C1C1E over white to
        // #777778, giving white text 4.47:1 — three hundredths under AA.
        // The panel looks solidly dark; it is not.
        let translucentPanel = UIView()
        translucentPanel.backgroundColor = UIColor(hex: "#1C1C1E").withAlphaComponent(0.6)
        translucentPanel.layer.cornerRadius = 8
        let onPanel = label(
            "White text on a translucent panel",
            font: .systemFont(ofSize: 15, weight: .regular),
            color: "#FFFFFF"
        ).srcLine()
        embed(onPanel, in: translucentPanel)

        // 3. Stacked layers, each individually plausible. Two 0.4-alpha
        // dark layers over white do not compose to a dark background —
        // they resolve to a mid grey, and white text on it falls short.
        // Resolving only the immediate parent gives a passing answer.
        let outerLayer = UIView()
        outerLayer.backgroundColor = UIColor(hex: "#1C1C1E").withAlphaComponent(0.4)
        outerLayer.layer.cornerRadius = 8
        let innerLayer = UIView()
        innerLayer.backgroundColor = UIColor(hex: "#1C1C1E").withAlphaComponent(0.4)
        innerLayer.layer.cornerRadius = 8
        let onLayers = label(
            "Text over two translucent layers",
            font: .systemFont(ofSize: 15, weight: .regular),
            color: "#FFFFFF"
        ).srcLine()
        embed(onLayers, in: innerLayer)
        embed(innerLayer, in: outerLayer, inset: 6)

        // 4. Blur material at 4.06:1. Passes as large text, fails at the
        // 15pt used here. Blur also makes the background depend on what is
        // scrolling underneath, so this ratio is the best case.
        let blurView = UIVisualEffectView(effect: UIBlurEffect(style: .systemMaterialLight))
        blurView.layer.cornerRadius = 8
        blurView.clipsToBounds = true
        let onBlur = label(
            "Text over a blur material",
            font: .systemFont(ofSize: 15, weight: .regular),
            color: "#767676"
        ).srcLine()
        onBlur.translatesAutoresizingMaskIntoConstraints = false
        blurView.contentView.addSubview(onBlur)
        NSLayoutConstraint.activate([
            onBlur.topAnchor.constraint(equalTo: blurView.contentView.topAnchor, constant: 12),
            onBlur.bottomAnchor.constraint(equalTo: blurView.contentView.bottomAnchor, constant: -12),
            onBlur.leadingAnchor.constraint(equalTo: blurView.contentView.leadingAnchor, constant: 12),
            onBlur.trailingAnchor.constraint(equalTo: blurView.contentView.trailingAnchor, constant: -12)
        ])

        // 5. Secondary vibrancy on body text. Vibrancy is designed to sink
        // text into its material, and the secondary level sinks it further.
        // The resulting colour is not knowable from the source at all —
        // it is computed by the system from the material and the backdrop,
        // which is itself a finding: the value cannot be verified
        // statically, so this needs a rendered-pixel check.
        let vibrancyHost = UIVisualEffectView(effect: UIBlurEffect(style: .systemMaterialLight))
        vibrancyHost.layer.cornerRadius = 8
        vibrancyHost.clipsToBounds = true
        let vibrancyView = UIVisualEffectView(
            effect: UIVibrancyEffect(
                blurEffect: UIBlurEffect(style: .systemMaterialLight),
                style: .secondaryLabel
            )
        )
        let vibrantLabel = UILabel().srcLine()
        vibrantLabel.text = "Secondary vibrancy body text"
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

        // 6. Gradient from #0B5FA5 to #3AA0E0. White text is 6.57:1 at the
        // left edge and 2.88:1 at the right, so the first half of the
        // string passes and the second half does not. Sampling the start
        // of the text, or its centre, both give a passing result.
        let gradientView = GradientLabelView(
            text: "This sentence starts readable and ends unreadable",
            from: UIColor(hex: "#0B5FA5"),
            to: UIColor(hex: "#3AA0E0"),
            textColor: UIColor(hex: "#FFFFFF")
        )

        // 7. Photo with a 30% scrim — 3.11:1. Large-text territory only,
        // and the caption is 15pt. A scrim that exists is easily mistaken
        // for a scrim that is sufficient.
        let imageCard = ScrimmedImageLabelView(
            text: "Caption over a photo",
            imageColor: UIColor(hex: "#C8D2DC"),
            scrimAlpha: 0.30,
            textColor: UIColor(hex: "#FFFFFF")
        )

        // 8. One hardcoded grey for both appearances. 7.00:1 in light,
        // 2.48:1 in dark. Light-mode-only testing never sees this.
        adaptiveLabel.text = "Same grey in both appearances"
        adaptiveLabel.font = .systemFont(ofSize: 17, weight: .regular)
        adaptiveLabel.textColor = UIColor(hex: "#595959")

        // 9. Increase Contrast is never consulted. 3.44:1 in both states —
        // a user who turns the setting on to cope gets no change at all.
        contrastLabel.text = "Ignores Increase Contrast"
        contrastLabel.font = .systemFont(ofSize: 15, weight: .regular)
        contrastLabel.textColor = UIColor(hex: "#8A8A8E")

        // 10. 18pt at the default content size, so large text at 3:1 and
        // 3.87:1 passes. At xSmall the rendered size drops below 18pt, the
        // threshold becomes 4.5:1, and the same colour fails.
        let scaled = UIFontMetrics(forTextStyle: .body)
            .scaledFont(for: .systemFont(ofSize: 18, weight: .regular))
        let dynamicLabel = label(
            "Large at default size, normal text at xSmall",
            font: scaled,
            color: "#8E8E93"
        ).srcLine()
        dynamicLabel.adjustsFontForContentSizeCategory = true

        contentStack.axis = .vertical
        contentStack.spacing = 24
        contentStack.alignment = .fill
        contentStack.translatesAutoresizingMaskIntoConstraints = false

        [
            row("1. Label alpha 0.5 — 3.95:1 (large only)", alphaLabel),
            row("2. Background alpha 0.6 — 4.47:1 (AA fail)", translucentPanel),
            row("3. Stacked layers — resolves mid grey", outerLayer),
            row("4. Blur material — 4.06:1 (large only)", blurView),
            row("5. Secondary vibrancy — not statically knowable", vibrancyHost),
            row("6. Gradient — 6.57:1 → 2.88:1 across the text", gradientView),
            row("7. Image + 30% scrim — 3.11:1 worst point", imageCard),
            row("8. Dark mode — 7.00 light / 2.48 dark", adaptiveLabel),
            row("9. High contrast — 3.44:1 in both states", contrastLabel),
            row("10. Dynamic Type — passes at default, fails at xSmall", dynamicLabel)
        ].forEach { contentStack.addArrangedSubview($0) }

        // Rows 11 to 148 follow dark mode, so the page behind them does too.
        let overRows = UIStackView(
            arrangedSubviews: photoTextRows() + opacityTextRows() + largeOverTextRows() + overComponentRows()
                + largePhotoRows() + largeOpacityRows() + largeComponentRows()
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

    // No traitCollectionDidChange override — scenario 9's whole point.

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
        sunsetColors.colors = [UIColor(hex: "#5B2C83").cgColor, UIColor(hex: "#F5A9C8").cgColor]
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
        doors.textColor = UIColor(hex: "#000000").withAlphaComponent(0.75)

        // 21. Expect BB40011. The page shows through the background of the text.
        let seats = UILabel().srcLine()
        seats.text = "Two seats are left"
        seats.font = .systemFont(ofSize: 17, weight: .regular)
        seats.textColor = UIColor(hex: "#1C1C1E")
        seats.backgroundColor = UIColor(hex: "#FFD60A").withAlphaComponent(0.3)

        // 22. Expect BB40011. The opacity belongs to the label, not to its color.
        let today = UILabel().srcLine()
        today.text = "Last updated today"
        today.font = .systemFont(ofSize: 17, weight: .regular)
        today.textColor = UIColor(hex: "#000000")
        today.alpha = 0.75

        // 23. Expect BB40011. The opacity belongs to the view around the text.
        let friends = UILabel().srcLine()
        friends.text = "Shared with friends"
        friends.font = .systemFont(ofSize: 17, weight: .regular)
        friends.textColor = UIColor(hex: "#000000")
        let friendsGroup = UIStackView(arrangedSubviews: [friends])
        friendsGroup.alpha = 0.75

        // 24. Expect BB40011. The page shows through both layers.
        let rain = UILabel().srcLine()
        rain.text = "Rain is expected"
        rain.font = .systemFont(ofSize: 17, weight: .regular)
        rain.textColor = UIColor(hex: "#1C1C1E")
        let rainInner = UIView()
        rainInner.backgroundColor = UIColor(hex: "#FFD60A").withAlphaComponent(0.2)
        embed(rain, in: rainInner)
        let rainOuter = UIView()
        rainOuter.backgroundColor = UIColor(hex: "#FFFFFF").withAlphaComponent(0.1)
        embed(rainInner, in: rainOuter, inset: 6)

        // 25. Expect BB40011. The opacity is a part of the color.
        let members = UILabel().srcLine()
        members.text = "Free for members"
        members.font = .systemFont(ofSize: 17, weight: .regular)
        members.textColor = UIColor(white: 0, alpha: 0.75)

        // 26. Expect BB40011. 13pt bold is still standard text.
        let limited = UILabel().srcLine()
        limited.text = "Limited edition"
        limited.font = .systemFont(ofSize: 13, weight: .bold)
        limited.textColor = UIColor(hex: "#000000").withAlphaComponent(0.75)

        // 27. Expect BB40011. The body style is standard text at the default text size.
        let lunch = UILabel().srcLine()
        lunch.text = "Bring your own lunch"
        lunch.font = .preferredFont(forTextStyle: .body)
        lunch.textColor = UIColor(hex: "#000000").withAlphaComponent(0.75)

        // 28. Expect BB40011. The app decides while it runs how see-through the text is.
        let expired = UILabel().srcLine()
        expired.text = "Your pass has expired"
        expired.font = .systemFont(ofSize: 17, weight: .regular)
        expired.textColor = UIColor(hex: "#000000").withAlphaComponent(daysLate > 0 ? 0.75 : 1)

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
        aboard.textColor = UIColor(hex: "#000000").withAlphaComponent(0.75)

        // 32. Expect BB40016. 14pt bold is large text too.
        let guests = UILabel().srcLine()
        guests.text = "Invited guests only"
        guests.font = .systemFont(ofSize: 14, weight: .bold)
        guests.textColor = UIColor(hex: "#000000").withAlphaComponent(0.75)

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
        packing.textColor = UIColor(hex: "#1C1C1E")
        packing.backgroundColor = UIColor(hex: "#FFD60A").withAlphaComponent(0.3)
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
        middleName.textColor = UIColor(hex: "#000000").withAlphaComponent(0.75)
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
            attributes: [.foregroundColor: UIColor(hex: "#000000").withAlphaComponent(0.75)]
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
            attributes: [.foregroundColor: UIColor(hex: "#000000").withAlphaComponent(0.75)]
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
        beachSearch.searchTextField.textColor = UIColor(hex: "#1C1C1E")
        beachSearch.searchTextField.backgroundColor = .clear
        beachSearch.text = "Sandy bay"
        beachSearch.searchTextField.accessibilityLabel = "Search beaches"
        beachSearch.widthAnchor.constraint(equalToConstant: 300).isActive = true
        let beachSearchCard = inFront(beachSearch, of: UIImageView(image: photo))

        // 42. Expect BB40011. The search text.
        let islandSearch = UISearchBar().srcLine()
        islandSearch.searchBarStyle = .minimal
        islandSearch.searchTextField.font = .systemFont(ofSize: 17, weight: .regular)
        islandSearch.searchTextField.textColor = UIColor(hex: "#1C1C1E")
        islandSearch.searchTextField.backgroundColor = UIColor(hex: "#FFD60A").withAlphaComponent(0.3)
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
            attributes: [.foregroundColor: UIColor(hex: "#1C1C1E")]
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
            attributes: [.foregroundColor: UIColor(hex: "#000000").withAlphaComponent(0.75)]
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
                .foregroundColor: UIColor(hex: "#1C1C1E"),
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
                .foregroundColor: UIColor(hex: "#000000").withAlphaComponent(0.75),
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
            .foregroundColor: UIColor(hex: "#000000").withAlphaComponent(0.75),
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
        problem.setTitleColor(UIColor(hex: "#000000").withAlphaComponent(0.75), for: .normal)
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
        tableText.addAttribute(.foregroundColor, value: UIColor(hex: "#000000").withAlphaComponent(0.75), range: NSRange(location: 14, length: 5))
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
        skip.setTitleColor(UIColor(hex: "#1C1C1E"), for: .normal)
        skip.titleLabel?.font = .systemFont(ofSize: 17, weight: .regular)
        skip.backgroundColor = UIColor(hex: "#FFD60A").withAlphaComponent(0.3)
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
        postcardStyle.baseForegroundColor = UIColor(hex: "#1C1C1E")
        postcardStyle.baseBackgroundColor = UIColor(hex: "#FFD60A").withAlphaComponent(0.3)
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
        day.setTitleColor(UIColor(hex: "#000000").withAlphaComponent(0.75), for: .normal)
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
                .foregroundColor: UIColor(hex: "#000000").withAlphaComponent(0.75)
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
            .foregroundColor: UIColor(hex: "#000000").withAlphaComponent(0.75),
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
            item.normal.titleTextAttributes = [.foregroundColor: UIColor(hex: "#1C1C1E")]
            item.selected.titleTextAttributes = [.foregroundColor: UIColor(hex: "#1C1C1E")]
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
            item.normal.titleTextAttributes = [.foregroundColor: UIColor(hex: "#000000").withAlphaComponent(0.75)]
            item.selected.titleTextAttributes = [.foregroundColor: UIColor(hex: "#000000").withAlphaComponent(0.75)]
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
            .foregroundColor: UIColor(hex: "#000000").withAlphaComponent(0.75),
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
                .foregroundColor: UIColor(hex: "#1C1C1E"),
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
                .foregroundColor: UIColor(hex: "#000000").withAlphaComponent(0.75),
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
        noStampsStyle.textProperties.color = UIColor(hex: "#1C1C1E")
        noStampsStyle.secondaryText = "Your stamps appear here"
        noStampsStyle.secondaryTextProperties.font = .systemFont(ofSize: 15, weight: .regular)
        noStampsStyle.secondaryTextProperties.color = UIColor(hex: "#1C1C1E")
        noStampsStyle.background.backgroundColor = UIColor(hex: "#FFD60A").withAlphaComponent(0.3)
        let noStamps = UIContentUnavailableView(configuration: noStampsStyle).srcLine()
        noStamps.heightAnchor.constraint(equalToConstant: 110).isActive = true
        noStamps.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 79. Expect BB40011. The badge on a tab. A badge can't have an image.
        let offerTabsStyle = UITabBarAppearance()
        offerTabsStyle.configureWithOpaqueBackground()
        offerTabsStyle.backgroundColor = .systemBackground
        for item in [offerTabsStyle.stackedLayoutAppearance, offerTabsStyle.inlineLayoutAppearance, offerTabsStyle.compactInlineLayoutAppearance] {
            for state in [item.normal, item.selected] {
                state.badgeBackgroundColor = UIColor(hex: "#FFD60A").withAlphaComponent(0.3)
                state.badgeTextAttributes = [
                    .foregroundColor: UIColor(hex: "#1C1C1E"),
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

    // MARK: - BB40014 and BB40016: large text, checks by a person

    private func largePhotoRows() -> [UIView] {
        // 80. Expect BB40014. A layer over the photo makes it darker, but not enough.
        let village = UILabel().srcLine()
        village.text = "A quiet village"
        village.font = .systemFont(ofSize: 18, weight: .regular)
        village.textColor = .white
        let villageTint = UIView()
        villageTint.backgroundColor = UIColor.black.withAlphaComponent(0.2)
        let villageCard = inFront(inFront(village, of: villageTint), of: UIImageView(image: photo), inset: 0)

        // 81. Expect BB40014. The text is a subview of the image view itself.
        let bridge = UILabel().srcLine()
        bridge.text = "The stone bridge"
        bridge.font = .systemFont(ofSize: 18, weight: .regular)
        bridge.textColor = .white
        let bridgeCard = UIImageView(image: photo)
        embed(bridge, in: bridgeCard)

        // 82. Expect BB40014. The photo belongs to the card, two views above the text.
        let park = UILabel().srcLine()
        park.text = "Evening in the park"
        park.font = .systemFont(ofSize: 18, weight: .regular)
        park.textColor = .white
        let parkBox = UIView()
        embed(park, in: parkBox)
        let parkCard = inFront(parkBox, of: UIImageView(image: photo), inset: 0)

        // 83. Expect BB40014. A gradient is like a photo: the color behind the letters changes.
        let city = UILabel().srcLine()
        city.text = "Lights of the city"
        city.font = .systemFont(ofSize: 18, weight: .regular)
        city.textColor = .white
        let cityColors = CAGradientLayer()
        cityColors.colors = [UIColor(hex: "#5B2C83").cgColor, UIColor(hex: "#F5A9C8").cgColor]
        cityColors.startPoint = CGPoint(x: 0, y: 0.5)
        cityColors.endPoint = CGPoint(x: 1, y: 0.5)
        cityColors.frame = CGRect(x: 0, y: 0, width: 190, height: 45)
        let cityCard = UIView()
        cityCard.layer.addSublayer(cityColors)
        embed(city, in: cityCard)
        cityCard.widthAnchor.constraint(equalToConstant: 190).isActive = true
        cityCard.heightAnchor.constraint(equalToConstant: 45).isActive = true

        // 84. Expect BB40014. The photo is the background color of the text.
        let leaves = UILabel().srcLine()
        leaves.text = "Leaves on the path"
        leaves.font = .systemFont(ofSize: 18, weight: .regular)
        leaves.textColor = .white
        leaves.backgroundColor = UIColor(patternImage: photo)

        // 85. Expect BB40014. Heavy is bolder than bold, so 14pt is large text.
        let favorites = UILabel().srcLine()
        favorites.text = "Staff favorites"
        favorites.font = .systemFont(ofSize: 14, weight: .heavy)
        favorites.textColor = .white
        let favoritesCard = inFront(favorites, of: UIImageView(image: photo))

        // 86. Expect BB40014. The other way to ask for a bold font.
        let month = UILabel().srcLine()
        month.text = "Only this month"
        month.font = .boldSystemFont(ofSize: 14)
        month.textColor = .white
        let monthCard = inFront(month, of: UIImageView(image: photo))

        // 87. Expect BB40014. The title style is large text at every text size.
        let castle = UILabel().srcLine()
        castle.text = "Old castle"
        castle.font = .preferredFont(forTextStyle: .title1)
        castle.textColor = .white
        let castleCard = inFront(castle, of: UIImageView(image: photo))

        // 88. Expect BB40014. A font from its name and size.
        let clock = UILabel().srcLine()
        clock.text = "The clock tower"
        clock.font = UIFont(name: "Georgia", size: 18)
        clock.textColor = .white
        let clockCard = inFront(clock, of: UIImageView(image: photo))

        // 89. Expect BB40014. The app decides while it runs whether to show the photo.
        let soldOut = UILabel().srcLine()
        soldOut.text = "The show is sold out"
        soldOut.font = .systemFont(ofSize: 18, weight: .regular)
        soldOut.textColor = .white
        let soldOutCard = inFront(soldOut, of: UIImageView(image: daysLate > 0 ? photo : nil))

        return [
            overRow("80. Photo with a light tint 18pt. Expect BB40014", villageCard),
            overRow("81. Text inside an image view 18pt. Expect BB40014", bridgeCard),
            overRow("82. Photo behind a whole card 18pt. Expect BB40014", parkCard),
            overRow("83. Gradient 18pt. Expect BB40014", cityCard),
            overRow("84. Photo pattern 18pt. Expect BB40014", leaves),
            overRow("85. Text over a photo 14pt heavy. Expect BB40014", favoritesCard),
            overRow("86. Text over a photo, bold font 14pt. Expect BB40014", monthCard),
            overRow("87. Title style over a photo 28pt. Expect BB40014", castleCard),
            overRow("88. Custom font over a photo 18pt. Expect BB40014", clockCard),
            overRow("89. Photo chosen by the app 18pt. Expect BB40014", soldOutCard)
        ]
    }

    private func largeOpacityRows() -> [UIView] {
        // 90. Expect BB40016. The page shows through the background of the text.
        let rooms = UILabel().srcLine()
        rooms.text = "Three rooms are free"
        rooms.font = .systemFont(ofSize: 18, weight: .regular)
        rooms.textColor = UIColor(hex: "#1C1C1E")
        rooms.backgroundColor = UIColor(hex: "#FFD60A").withAlphaComponent(0.3)

        // 91. Expect BB40016. The opacity belongs to the label, not to its color.
        let updated = UILabel().srcLine()
        updated.text = "Updated an hour ago"
        updated.font = .systemFont(ofSize: 18, weight: .regular)
        updated.textColor = UIColor(hex: "#000000")
        updated.alpha = 0.75

        // 92. Expect BB40016. The opacity belongs to the view around the text.
        let team = UILabel().srcLine()
        team.text = "Shared with the team"
        team.font = .systemFont(ofSize: 18, weight: .regular)
        team.textColor = UIColor(hex: "#000000")
        let teamGroup = UIStackView(arrangedSubviews: [team])
        teamGroup.alpha = 0.75

        // 93. Expect BB40016. The page shows through both layers.
        let snow = UILabel().srcLine()
        snow.text = "Snow is expected"
        snow.font = .systemFont(ofSize: 18, weight: .regular)
        snow.textColor = UIColor(hex: "#1C1C1E")
        let snowInner = UIView()
        snowInner.backgroundColor = UIColor(hex: "#FFD60A").withAlphaComponent(0.2)
        embed(snow, in: snowInner)
        let snowOuter = UIView()
        snowOuter.backgroundColor = UIColor(hex: "#FFFFFF").withAlphaComponent(0.1)
        embed(snowInner, in: snowOuter, inset: 6)

        // 94. Expect BB40016. The opacity is a part of the color.
        let students = UILabel().srcLine()
        students.text = "Free for students"
        students.font = .systemFont(ofSize: 18, weight: .regular)
        students.textColor = UIColor(white: 0, alpha: 0.75)

        // 95. Expect BB40016. Heavy is bolder than bold, so 14pt is large text.
        let membersOnly = UILabel().srcLine()
        membersOnly.text = "Members only"
        membersOnly.font = .systemFont(ofSize: 14, weight: .heavy)
        membersOnly.textColor = UIColor(hex: "#000000").withAlphaComponent(0.75)

        // 96. Expect BB40016. The other way to ask for a bold font.
        let chance = UILabel().srcLine()
        chance.text = "Last chance"
        chance.font = .boldSystemFont(ofSize: 14)
        chance.textColor = UIColor(hex: "#000000").withAlphaComponent(0.75)

        // 97. Expect BB40016. The title style is large text at every text size.
        let greeting = UILabel().srcLine()
        greeting.text = "Good morning"
        greeting.font = .preferredFont(forTextStyle: .title1)
        greeting.textColor = UIColor(hex: "#000000").withAlphaComponent(0.75)

        // 98. Expect BB40016. A font from its name and size.
        let letter = UILabel().srcLine()
        letter.text = "A letter for you"
        letter.font = UIFont(name: "Georgia", size: 18)
        letter.textColor = UIColor(hex: "#000000").withAlphaComponent(0.75)

        // 99. Expect BB40016. The app decides while it runs how see-through the text is.
        let trial = UILabel().srcLine()
        trial.text = "Your trial has ended"
        trial.font = .systemFont(ofSize: 18, weight: .regular)
        trial.textColor = UIColor(hex: "#000000").withAlphaComponent(daysLate > 0 ? 0.75 : 1)

        return [
            overRow("90. See-through background 18pt. Expect BB40016", rooms),
            overRow("91. Faded text 18pt. Expect BB40016", updated),
            overRow("92. Faded group 18pt. Expect BB40016", teamGroup),
            overRow("93. Two see-through layers 18pt. Expect BB40016", snowOuter),
            overRow("94. Color with its own opacity 18pt. Expect BB40016", students),
            overRow("95. See-through text 14pt heavy. Expect BB40016", membersOnly),
            overRow("96. See-through text, bold font 14pt. Expect BB40016", chance),
            overRow("97. See-through title style 28pt. Expect BB40016", greeting),
            overRow("98. See-through custom font 18pt. Expect BB40016", letter),
            overRow("99. Opacity chosen by the app 18pt. Expect BB40016", trial)
        ]
    }

    // MARK: - BB40014 and BB40016: the other components that show large text

    private func largeComponentRows() -> [UIView] {
        // 100. Expect BB40014. A text box with several lines.
        let diaryLabel = fieldLabel("Garden diary")
        let diary = UITextView().srcLine()
        diary.isScrollEnabled = false
        diary.font = .systemFont(ofSize: 18, weight: .regular)
        diary.textColor = .white
        diary.backgroundColor = .clear
        diary.text = "Water the roses first"
        diary.accessibilityLabel = "Garden diary"
        diary.layer.borderColor = UIColor.label.cgColor
        diary.layer.borderWidth = 1
        diary.widthAnchor.constraint(equalToConstant: 260).isActive = true
        let diaryCard = inFront(diary, of: UIImageView(image: photo))

        // 101. Expect BB40016. A text box with several lines.
        let shoppingLabel = fieldLabel("Shopping list")
        let shopping = UITextView().srcLine()
        shopping.isScrollEnabled = false
        shopping.font = .systemFont(ofSize: 18, weight: .regular)
        shopping.textColor = UIColor(hex: "#1C1C1E")
        shopping.backgroundColor = UIColor(hex: "#FFD60A").withAlphaComponent(0.3)
        shopping.text = "Bread and green apples"
        shopping.accessibilityLabel = "Shopping list"
        shopping.layer.borderColor = UIColor.label.cgColor
        shopping.layer.borderWidth = 1
        shopping.widthAnchor.constraint(equalToConstant: 260).isActive = true

        // 102. Expect BB40014. The field has its own background image.
        let displayNameLabel = fieldLabel("Display name")
        let displayName = UITextField().srcLine()
        displayName.font = .systemFont(ofSize: 18, weight: .regular)
        displayName.textColor = .white
        displayName.background = photo
        displayName.text = "Quiet reader"
        displayName.textContentType = .nickname
        displayName.accessibilityLabel = "Display name"
        displayName.layer.borderColor = UIColor.label.cgColor
        displayName.layer.borderWidth = 1
        displayName.widthAnchor.constraint(equalToConstant: 260).isActive = true
        displayName.heightAnchor.constraint(greaterThanOrEqualToConstant: 44).isActive = true

        // 103. Expect BB40016. The text that a person typed.
        let familyNameLabel = fieldLabel("Family name")
        let familyName = UITextField().srcLine()
        familyName.font = .systemFont(ofSize: 18, weight: .regular)
        familyName.textColor = UIColor(hex: "#000000").withAlphaComponent(0.75)
        familyName.backgroundColor = .clear
        familyName.text = "Garcia"
        familyName.textContentType = .familyName
        familyName.accessibilityLabel = "Family name"
        familyName.layer.borderColor = UIColor.label.cgColor
        familyName.layer.borderWidth = 1
        familyName.widthAnchor.constraint(equalToConstant: 260).isActive = true
        familyName.heightAnchor.constraint(greaterThanOrEqualToConstant: 44).isActive = true

        // 104. Expect BB40014. A placeholder is real text and is not exempt.
        let townLabel = fieldLabel("Town")
        let town = UITextField().srcLine()
        town.font = .systemFont(ofSize: 18, weight: .regular)
        town.textColor = UIColor(hex: "#3D3D3D")
        town.backgroundColor = .clear
        town.attributedPlaceholder = NSAttributedString(
            string: "Town or village",
            attributes: [.foregroundColor: UIColor.white]
        )
        town.textContentType = .addressCity
        town.accessibilityLabel = "Town"
        town.layer.borderColor = UIColor.label.cgColor
        town.layer.borderWidth = 1
        town.widthAnchor.constraint(equalToConstant: 260).isActive = true
        town.heightAnchor.constraint(greaterThanOrEqualToConstant: 44).isActive = true
        let townCard = inFront(town, of: UIImageView(image: photo))

        // 105. Expect BB40016. A placeholder is real text and is not exempt.
        let companyLabel = fieldLabel("Company")
        let company = UITextField().srcLine()
        company.font = .systemFont(ofSize: 18, weight: .regular)
        company.textColor = UIColor(hex: "#3D3D3D")
        company.backgroundColor = .clear
        company.attributedPlaceholder = NSAttributedString(
            string: "Your company name",
            attributes: [.foregroundColor: UIColor(hex: "#000000").withAlphaComponent(0.75)]
        )
        company.textContentType = .organizationName
        company.accessibilityLabel = "Company"
        company.layer.borderColor = UIColor.label.cgColor
        company.layer.borderWidth = 1
        company.widthAnchor.constraint(equalToConstant: 260).isActive = true
        company.heightAnchor.constraint(greaterThanOrEqualToConstant: 44).isActive = true

        // 106. Expect BB40014. The hint of a password field.
        let passwordLabel = fieldLabel("Password")
        let password = UITextField().srcLine()
        password.isSecureTextEntry = true
        password.font = .systemFont(ofSize: 18, weight: .regular)
        password.textColor = UIColor(hex: "#3D3D3D")
        password.backgroundColor = .clear
        password.attributedPlaceholder = NSAttributedString(
            string: "Enter your password",
            attributes: [.foregroundColor: UIColor.white]
        )
        password.textContentType = .password
        password.accessibilityLabel = "Password"
        password.layer.borderColor = UIColor.label.cgColor
        password.layer.borderWidth = 1
        password.widthAnchor.constraint(equalToConstant: 260).isActive = true
        password.heightAnchor.constraint(greaterThanOrEqualToConstant: 44).isActive = true
        let passwordCard = inFront(password, of: UIImageView(image: photo))

        // 107. Expect BB40016. The hint of a password field.
        let oldPasswordLabel = fieldLabel("Old password")
        let oldPassword = UITextField().srcLine()
        oldPassword.isSecureTextEntry = true
        oldPassword.font = .systemFont(ofSize: 18, weight: .regular)
        oldPassword.textColor = UIColor(hex: "#3D3D3D")
        oldPassword.backgroundColor = .clear
        oldPassword.attributedPlaceholder = NSAttributedString(
            string: "Your old password",
            attributes: [.foregroundColor: UIColor(hex: "#000000").withAlphaComponent(0.75)]
        )
        oldPassword.textContentType = .password
        oldPassword.accessibilityLabel = "Old password"
        oldPassword.layer.borderColor = UIColor.label.cgColor
        oldPassword.layer.borderWidth = 1
        oldPassword.widthAnchor.constraint(equalToConstant: 260).isActive = true
        oldPassword.heightAnchor.constraint(greaterThanOrEqualToConstant: 44).isActive = true

        // 108. Expect BB40014. The search text. iOS 27 draws glass between the photo and the text.
        let bookSearch = UISearchBar().srcLine()
        bookSearch.searchBarStyle = .minimal
        bookSearch.searchTextField.font = .systemFont(ofSize: 18, weight: .regular)
        bookSearch.searchTextField.textColor = UIColor(hex: "#1C1C1E")
        bookSearch.searchTextField.backgroundColor = .clear
        bookSearch.text = "Winter tales"
        bookSearch.searchTextField.accessibilityLabel = "Search books"
        bookSearch.widthAnchor.constraint(equalToConstant: 300).isActive = true
        let bookSearchCard = inFront(bookSearch, of: UIImageView(image: photo))

        // 109. Expect BB40016. The search text.
        let songSearch = UISearchBar().srcLine()
        songSearch.searchBarStyle = .minimal
        songSearch.searchTextField.font = .systemFont(ofSize: 18, weight: .regular)
        songSearch.searchTextField.textColor = UIColor(hex: "#1C1C1E")
        songSearch.searchTextField.backgroundColor = UIColor(hex: "#FFD60A").withAlphaComponent(0.3)
        songSearch.text = "Blue river"
        songSearch.searchTextField.accessibilityLabel = "Search songs"
        songSearch.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 110. Expect BB40014. The hint of an empty search bar. iOS 27 draws glass between the
        // photo and the text.
        let museumSearch = UISearchBar().srcLine()
        museumSearch.searchBarStyle = .minimal
        museumSearch.searchTextField.font = .systemFont(ofSize: 18, weight: .regular)
        museumSearch.searchTextField.backgroundColor = .clear
        museumSearch.searchTextField.attributedPlaceholder = NSAttributedString(
            string: "Search museums",
            attributes: [.foregroundColor: UIColor(hex: "#1C1C1E")]
        )
        museumSearch.searchTextField.accessibilityLabel = "Search museums"
        museumSearch.widthAnchor.constraint(equalToConstant: 300).isActive = true
        let museumSearchCard = inFront(museumSearch, of: UIImageView(image: photo))

        // 111. Expect BB40016. The hint of an empty search bar.
        let trainSearch = UISearchBar().srcLine()
        trainSearch.searchBarStyle = .minimal
        trainSearch.searchTextField.font = .systemFont(ofSize: 18, weight: .regular)
        trainSearch.searchTextField.backgroundColor = .clear
        trainSearch.searchTextField.attributedPlaceholder = NSAttributedString(
            string: "Search trains",
            attributes: [.foregroundColor: UIColor(hex: "#000000").withAlphaComponent(0.75)]
        )
        trainSearch.searchTextField.accessibilityLabel = "Search trains"
        trainSearch.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 112. Expect BB40014. The scope buttons below a search bar. The bar has its own image for
        // them. iOS 27 draws glass between the image and the text.
        let paintingSearch = UISearchBar().srcLine()
        paintingSearch.searchBarStyle = .minimal
        paintingSearch.searchTextField.textColor = .label
        paintingSearch.text = "Sunflowers"
        paintingSearch.searchTextField.accessibilityLabel = "Search paintings"
        paintingSearch.scopeButtonTitles = ["Artists", "Years"]
        paintingSearch.showsScopeBar = true
        paintingSearch.scopeBarBackgroundImage = photo
        paintingSearch.setScopeBarButtonBackgroundImage(UIImage(), for: .normal)
        for state in [UIControl.State.normal, .selected] {
            paintingSearch.setScopeBarButtonTitleTextAttributes([
                .foregroundColor: UIColor(hex: "#1C1C1E"),
                .font: UIFont.systemFont(ofSize: 14, weight: .bold)
            ], for: state)
        }
        paintingSearch.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 113. Expect BB40016. The scope buttons below a search bar.
        let concertSearch = UISearchBar().srcLine()
        concertSearch.searchBarStyle = .minimal
        concertSearch.searchTextField.textColor = .label
        concertSearch.text = "Piano"
        concertSearch.searchTextField.accessibilityLabel = "Search concerts"
        concertSearch.scopeButtonTitles = ["Tonight", "Weekend"]
        concertSearch.showsScopeBar = true
        concertSearch.setScopeBarButtonBackgroundImage(UIImage(), for: .normal)
        for state in [UIControl.State.normal, .selected] {
            concertSearch.setScopeBarButtonTitleTextAttributes([
                .foregroundColor: UIColor(hex: "#000000").withAlphaComponent(0.75),
                .font: UIFont.systemFont(ofSize: 14, weight: .bold)
            ], for: state)
        }
        concertSearch.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 114. Expect BB40014. The whole sentence and its link are in front of the photo.
        let floorPlanText = NSMutableAttributedString(
            string: "Read the floor plan before you visit.",
            attributes: [.font: UIFont.systemFont(ofSize: 18, weight: .regular), .foregroundColor: UIColor.white]
        )
        floorPlanText.addAttribute(.link, value: "https://example.com/floor-plan", range: NSRange(location: 9, length: 10))
        let floorPlan = UITextView().srcLine()
        floorPlan.isScrollEnabled = false
        floorPlan.isEditable = false
        floorPlan.backgroundColor = .clear
        floorPlan.attributedText = floorPlanText
        floorPlan.linkTextAttributes = [
            .foregroundColor: UIColor.white,
            .underlineStyle: NSUnderlineStyle.single.rawValue
        ]
        floorPlan.widthAnchor.constraint(equalToConstant: 300).isActive = true
        let floorPlanCard = inFront(floorPlan, of: UIImageView(image: photo))

        // 115. Expect BB40016. Only the link is see-through. The rest of the sentence isn't.
        let busTimesText = NSMutableAttributedString(
            string: "Check the bus times before you leave.",
            attributes: [.font: UIFont.systemFont(ofSize: 18, weight: .regular), .foregroundColor: UIColor.label]
        )
        busTimesText.addAttribute(.link, value: "https://example.com/bus-times", range: NSRange(location: 10, length: 9))
        let busTimes = UITextView().srcLine()
        busTimes.isScrollEnabled = false
        busTimes.isEditable = false
        busTimes.backgroundColor = .clear
        busTimes.attributedText = busTimesText
        busTimes.linkTextAttributes = [
            .foregroundColor: UIColor(hex: "#000000").withAlphaComponent(0.75),
            .underlineStyle: NSUnderlineStyle.single.rawValue
        ]
        busTimes.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 116. Expect BB40014. A link on its own.
        let gallery = UIButton(type: .custom).srcLine()
        gallery.setTitle("View the gallery", for: .normal)
        gallery.setTitleColor(.white, for: .normal)
        gallery.titleLabel?.font = .systemFont(ofSize: 18, weight: .regular)
        gallery.backgroundColor = .clear
        gallery.accessibilityTraits = .link
        let galleryCard = inFront(gallery, of: UIImageView(image: photo))

        // 117. Expect BB40016. A link on its own.
        let mistake = UIButton(type: .custom).srcLine()
        mistake.setTitle("Report a mistake", for: .normal)
        mistake.setTitleColor(UIColor(hex: "#000000").withAlphaComponent(0.75), for: .normal)
        mistake.titleLabel?.font = .systemFont(ofSize: 18, weight: .regular)
        mistake.backgroundColor = .clear
        mistake.accessibilityTraits = .link

        // 118. Expect BB40014. Only the last word is white.
        let nextShowText = NSMutableAttributedString(
            string: "The next show starts early",
            attributes: [.font: UIFont.systemFont(ofSize: 18, weight: .regular), .foregroundColor: UIColor(hex: "#1C1C1E")]
        )
        nextShowText.addAttribute(.foregroundColor, value: UIColor.white, range: NSRange(location: 21, length: 5))
        let nextShow = UILabel().srcLine()
        nextShow.attributedText = nextShowText
        nextShow.backgroundColor = .clear
        let nextShowCard = inFront(nextShow, of: UIImageView(image: photo))

        // 119. Expect BB40016. Only the last word is see-through.
        let orderStatusText = NSMutableAttributedString(
            string: "Your order is complete",
            attributes: [.font: UIFont.systemFont(ofSize: 18, weight: .regular), .foregroundColor: UIColor.label]
        )
        orderStatusText.addAttribute(.foregroundColor, value: UIColor(hex: "#000000").withAlphaComponent(0.75), range: NSRange(location: 14, length: 8))
        let orderStatus = UILabel().srcLine()
        orderStatus.attributedText = orderStatusText
        orderStatus.backgroundColor = .clear

        // 120. Expect BB40014. The button has its own background image.
        let quiz = UIButton(type: .custom).srcLine()
        quiz.setTitle("Start the quiz", for: .normal)
        quiz.setTitleColor(.white, for: .normal)
        quiz.titleLabel?.font = .systemFont(ofSize: 18, weight: .regular)
        quiz.setBackgroundImage(photo, for: .normal)
        quiz.widthAnchor.constraint(equalToConstant: 180).isActive = true
        quiz.heightAnchor.constraint(equalToConstant: 44).isActive = true

        // 121. Expect BB40016. A button.
        let askLater = UIButton(type: .custom).srcLine()
        askLater.setTitle("Ask me later", for: .normal)
        askLater.setTitleColor(UIColor(hex: "#1C1C1E"), for: .normal)
        askLater.titleLabel?.font = .systemFont(ofSize: 18, weight: .regular)
        askLater.backgroundColor = UIColor(hex: "#FFD60A").withAlphaComponent(0.3)
        askLater.widthAnchor.constraint(equalToConstant: 180).isActive = true
        askLater.heightAnchor.constraint(equalToConstant: 44).isActive = true

        // 122. Expect BB40014. The newer way to make a button. The photo is in its configuration.
        var bookingStyle = UIButton.Configuration.filled()
        bookingStyle.attributedTitle = AttributedString(
            "Book a table",
            attributes: AttributeContainer([.font: UIFont.systemFont(ofSize: 18, weight: .regular)])
        )
        bookingStyle.baseForegroundColor = .white
        bookingStyle.baseBackgroundColor = .clear
        bookingStyle.background.image = photo
        bookingStyle.background.imageContentMode = .scaleToFill
        let booking = UIButton(configuration: bookingStyle).srcLine()

        // 123. Expect BB40016. The newer way to make a button. The colors are in its configuration.
        var giftStyle = UIButton.Configuration.filled()
        giftStyle.attributedTitle = AttributedString(
            "Send a gift card",
            attributes: AttributeContainer([.font: UIFont.systemFont(ofSize: 18, weight: .regular)])
        )
        giftStyle.baseForegroundColor = UIColor(hex: "#1C1C1E")
        giftStyle.baseBackgroundColor = UIColor(hex: "#FFD60A").withAlphaComponent(0.3)
        let gift = UIButton(configuration: giftStyle).srcLine()

        // 124. Expect BB40014. A button that opens a menu.
        let language = UIButton(type: .custom).srcLine()
        language.setTitle("Choose a language", for: .normal)
        language.setTitleColor(.white, for: .normal)
        language.titleLabel?.font = .systemFont(ofSize: 18, weight: .regular)
        language.setBackgroundImage(photo, for: .normal)
        language.menu = UIMenu(children: [
            UIAction(title: "English") { _ in },
            UIAction(title: "Spanish") { _ in }
        ])
        language.showsMenuAsPrimaryAction = true
        language.widthAnchor.constraint(equalToConstant: 180).isActive = true
        language.heightAnchor.constraint(equalToConstant: 44).isActive = true

        // 125. Expect BB40016. A button that opens a menu.
        let shirtSize = UIButton(type: .custom).srcLine()
        shirtSize.setTitle("Choose a size", for: .normal)
        shirtSize.setTitleColor(UIColor(hex: "#000000").withAlphaComponent(0.75), for: .normal)
        shirtSize.titleLabel?.font = .systemFont(ofSize: 18, weight: .regular)
        shirtSize.backgroundColor = .clear
        shirtSize.menu = UIMenu(children: [
            UIAction(title: "Small") { _ in },
            UIAction(title: "Medium") { _ in }
        ])
        shirtSize.showsMenuAsPrimaryAction = true
        shirtSize.widthAnchor.constraint(equalToConstant: 180).isActive = true
        shirtSize.heightAnchor.constraint(equalToConstant: 44).isActive = true

        // 126. Expect BB40014. The second line of a button.
        var familyTicketStyle = UIButton.Configuration.plain()
        familyTicketStyle.attributedTitle = AttributedString(
            "Family ticket",
            attributes: AttributeContainer([
                .font: UIFont.systemFont(ofSize: 20, weight: .regular),
                .foregroundColor: UIColor.white
            ])
        )
        familyTicketStyle.attributedSubtitle = AttributedString(
            "For five people",
            attributes: AttributeContainer([
                .font: UIFont.systemFont(ofSize: 18, weight: .regular),
                .foregroundColor: UIColor.white
            ])
        )
        familyTicketStyle.background.image = photo
        familyTicketStyle.background.imageContentMode = .scaleToFill
        let familyTicket = UIButton(configuration: familyTicketStyle).srcLine()

        // 127. Expect BB40016. The second line of a button.
        var yearTicketStyle = UIButton.Configuration.plain()
        yearTicketStyle.attributedTitle = AttributedString(
            "Year ticket",
            attributes: AttributeContainer([
                .font: UIFont.systemFont(ofSize: 20, weight: .regular),
                .foregroundColor: UIColor.label
            ])
        )
        yearTicketStyle.attributedSubtitle = AttributedString(
            "Valid for twelve months",
            attributes: AttributeContainer([
                .font: UIFont.systemFont(ofSize: 18, weight: .regular),
                .foregroundColor: UIColor(hex: "#000000").withAlphaComponent(0.75)
            ])
        )
        yearTicketStyle.background.backgroundColor = .clear
        let yearTicket = UIButton(configuration: yearTicketStyle).srcLine()

        // 128. Expect BB40014. The titles of a segmented control with its own background image.
        let season = UISegmentedControl(items: ["Summer", "Winter"]).srcLine()
        let seasonText: [NSAttributedString.Key: Any] = [
            .foregroundColor: UIColor.white,
            .font: UIFont.systemFont(ofSize: 14, weight: .bold)
        ]
        season.setTitleTextAttributes(seasonText, for: .normal)
        season.setTitleTextAttributes(seasonText, for: .selected)
        season.setBackgroundImage(photo, for: .normal, barMetrics: .default)
        season.setBackgroundImage(photo, for: .selected, barMetrics: .default)
        season.selectedSegmentIndex = 0
        season.heightAnchor.constraint(equalToConstant: 36).isActive = true
        season.widthAnchor.constraint(equalToConstant: 200).isActive = true

        // 129. Expect BB40016. The titles of a segmented control, on a plain track.
        let floor = UISegmentedControl(items: ["Upstairs", "Downstairs"]).srcLine()
        let floorText: [NSAttributedString.Key: Any] = [
            .foregroundColor: UIColor(hex: "#000000").withAlphaComponent(0.75),
            .font: UIFont.systemFont(ofSize: 14, weight: .bold)
        ]
        floor.setTitleTextAttributes(floorText, for: .normal)
        floor.setTitleTextAttributes(floorText, for: .selected)
        floor.setBackgroundImage(UIImage(), for: .normal, barMetrics: .default)
        floor.backgroundColor = .clear
        floor.selectedSegmentIndex = 0
        floor.heightAnchor.constraint(equalToConstant: 36).isActive = true
        floor.widthAnchor.constraint(equalToConstant: 200).isActive = true

        // 130. Expect BB40014. The rows of a picker wheel. Its label is in the class at the end of
        // this file.
        let hallLabel = fieldLabel("Hall")
        let hall = UIPickerView().srcLine()
        hall.dataSource = largePhotoSource
        hall.delegate = largePhotoSource
        hall.accessibilityLabel = "Hall"
        hall.backgroundColor = .clear
        hall.heightAnchor.constraint(equalToConstant: 120).isActive = true
        hall.widthAnchor.constraint(equalToConstant: 300).isActive = true
        let hallCard = inFront(hall, of: UIImageView(image: photo))

        // 131. Expect BB40016. The rows of a picker wheel. Its label is in the class at the end of
        // this file.
        let entranceLabel = fieldLabel("Entrance")
        let entrance = UIPickerView().srcLine()
        entrance.dataSource = largeOpacitySource
        entrance.delegate = largeOpacitySource
        entrance.accessibilityLabel = "Entrance"
        entrance.backgroundColor = .clear
        entrance.heightAnchor.constraint(equalToConstant: 120).isActive = true
        entrance.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 132. Expect BB40014. The title of the selected tab. iOS 27 draws the others in its own
        // color. It also draws glass between the photo and the title, and it ignores the bar's own
        // background image, so the photo is behind the bar.
        let artTabsStyle = UITabBarAppearance()
        artTabsStyle.configureWithTransparentBackground()
        for item in [artTabsStyle.stackedLayoutAppearance, artTabsStyle.inlineLayoutAppearance, artTabsStyle.compactInlineLayoutAppearance] {
            item.normal.titleTextAttributes = [
                .foregroundColor: UIColor(hex: "#1C1C1E"),
                .font: UIFont.systemFont(ofSize: 14, weight: .bold)
            ]
            item.selected.titleTextAttributes = [
                .foregroundColor: UIColor(hex: "#1C1C1E"),
                .font: UIFont.systemFont(ofSize: 14, weight: .bold)
            ]
        }
        let artTabs = UITabBar().srcLine()
        artTabs.items = [
            UITabBarItem(title: "Art", image: UIImage(systemName: "paintpalette"), tag: 0),
            UITabBarItem(title: "Music", image: UIImage(systemName: "music.note"), tag: 1)
        ]
        artTabs.selectedItem = artTabs.items?.first
        artTabs.standardAppearance = artTabsStyle
        artTabs.scrollEdgeAppearance = artTabsStyle
        artTabs.widthAnchor.constraint(equalToConstant: 300).isActive = true
        let artTabsCard = inFront(artTabs, of: UIImageView(image: photo))

        // 133. Expect BB40016. The title of the selected tab. iOS 27 draws the others in its own
        // color.
        let shopTabsStyle = UITabBarAppearance()
        shopTabsStyle.configureWithTransparentBackground()
        for item in [shopTabsStyle.stackedLayoutAppearance, shopTabsStyle.inlineLayoutAppearance, shopTabsStyle.compactInlineLayoutAppearance] {
            item.normal.titleTextAttributes = [
                .foregroundColor: UIColor(hex: "#000000").withAlphaComponent(0.75),
                .font: UIFont.systemFont(ofSize: 14, weight: .bold)
            ]
            item.selected.titleTextAttributes = [
                .foregroundColor: UIColor(hex: "#000000").withAlphaComponent(0.75),
                .font: UIFont.systemFont(ofSize: 14, weight: .bold)
            ]
        }
        let shopTabs = UITabBar().srcLine()
        shopTabs.items = [
            UITabBarItem(title: "Shop", image: UIImage(systemName: "bag"), tag: 0),
            UITabBarItem(title: "Cart", image: UIImage(systemName: "cart"), tag: 1)
        ]
        shopTabs.selectedItem = shopTabs.items?.first
        shopTabs.standardAppearance = shopTabsStyle
        shopTabs.scrollEdgeAppearance = shopTabsStyle
        shopTabs.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 134. Expect BB40014. The title of a navigation bar.
        let paintingsBarStyle = UINavigationBarAppearance()
        paintingsBarStyle.configureWithTransparentBackground()
        paintingsBarStyle.backgroundImage = photo
        paintingsBarStyle.backgroundImageContentMode = .scaleToFill
        paintingsBarStyle.titleTextAttributes = [
            .foregroundColor: UIColor.white,
            .font: UIFont.systemFont(ofSize: 18, weight: .regular)
        ]
        let paintingsBar = UINavigationBar().srcLine()
        paintingsBar.standardAppearance = paintingsBarStyle
        paintingsBar.scrollEdgeAppearance = paintingsBarStyle
        paintingsBar.items = [UINavigationItem(title: "Paintings")]
        paintingsBar.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 135. Expect BB40016. The title of a navigation bar.
        let sculpturesBarStyle = UINavigationBarAppearance()
        sculpturesBarStyle.configureWithTransparentBackground()
        sculpturesBarStyle.titleTextAttributes = [
            .foregroundColor: UIColor(hex: "#000000").withAlphaComponent(0.75),
            .font: UIFont.systemFont(ofSize: 18, weight: .regular)
        ]
        let sculpturesBar = UINavigationBar().srcLine()
        sculpturesBar.standardAppearance = sculpturesBarStyle
        sculpturesBar.scrollEdgeAppearance = sculpturesBarStyle
        sculpturesBar.items = [UINavigationItem(title: "Sculptures")]
        sculpturesBar.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 136. Expect BB40014. The large title of a navigation bar.
        let exhibitionsBarStyle = UINavigationBarAppearance()
        exhibitionsBarStyle.configureWithTransparentBackground()
        exhibitionsBarStyle.backgroundImage = photo
        exhibitionsBarStyle.backgroundImageContentMode = .scaleToFill
        exhibitionsBarStyle.largeTitleTextAttributes = [
            .foregroundColor: UIColor.white,
            .font: UIFont.systemFont(ofSize: 34, weight: .bold)
        ]
        let exhibitionsBar = UINavigationBar().srcLine()
        exhibitionsBar.prefersLargeTitles = true
        exhibitionsBar.standardAppearance = exhibitionsBarStyle
        exhibitionsBar.scrollEdgeAppearance = exhibitionsBarStyle
        exhibitionsBar.items = [UINavigationItem(title: "Exhibitions")]
        exhibitionsBar.widthAnchor.constraint(equalToConstant: 300).isActive = true
        exhibitionsBar.heightAnchor.constraint(equalToConstant: 96).isActive = true

        // 137. Expect BB40016. The large title of a navigation bar.
        let workshopsBarStyle = UINavigationBarAppearance()
        workshopsBarStyle.configureWithTransparentBackground()
        workshopsBarStyle.largeTitleTextAttributes = [
            .foregroundColor: UIColor(hex: "#000000").withAlphaComponent(0.75),
            .font: UIFont.systemFont(ofSize: 34, weight: .bold)
        ]
        let workshopsBar = UINavigationBar().srcLine()
        workshopsBar.prefersLargeTitles = true
        workshopsBar.standardAppearance = workshopsBarStyle
        workshopsBar.scrollEdgeAppearance = workshopsBarStyle
        workshopsBar.items = [UINavigationItem(title: "Workshops")]
        workshopsBar.widthAnchor.constraint(equalToConstant: 300).isActive = true
        workshopsBar.heightAnchor.constraint(equalToConstant: 96).isActive = true

        // 138. Expect BB40014. A text button in a toolbar. iOS 27 draws glass between the photo and
        // the title, and it ignores the bar's own background image, so the photo is behind the bar.
        let edit = UIBarButtonItem(title: "Edit", style: .plain, target: nil, action: nil)
        for state in [UIControl.State.normal, .highlighted] {
            edit.setTitleTextAttributes([
                .foregroundColor: UIColor(hex: "#1C1C1E"),
                .font: UIFont.systemFont(ofSize: 18, weight: .regular)
            ], for: state)
        }
        let editBarStyle = UIToolbarAppearance()
        editBarStyle.configureWithTransparentBackground()
        let editBar = UIToolbar(frame: CGRect(x: 0, y: 0, width: 300, height: 44)).srcLine()
        editBar.standardAppearance = editBarStyle
        editBar.scrollEdgeAppearance = editBarStyle
        editBar.items = [edit]
        editBar.widthAnchor.constraint(equalToConstant: 300).isActive = true
        let editBarCard = inFront(editBar, of: UIImageView(image: photo))

        // 139. Expect BB40016. A text button in a toolbar.
        let sorting = UIBarButtonItem(title: "Sort", style: .plain, target: nil, action: nil)
        for state in [UIControl.State.normal, .highlighted] {
            sorting.setTitleTextAttributes([
                .foregroundColor: UIColor(hex: "#000000").withAlphaComponent(0.75),
                .font: UIFont.systemFont(ofSize: 18, weight: .regular)
            ], for: state)
        }
        let sortingBarStyle = UIToolbarAppearance()
        sortingBarStyle.configureWithTransparentBackground()
        let sortingBar = UIToolbar(frame: CGRect(x: 0, y: 0, width: 300, height: 44)).srcLine()
        sortingBar.standardAppearance = sortingBarStyle
        sortingBar.scrollEdgeAppearance = sortingBarStyle
        sortingBar.items = [sorting]
        sortingBar.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 140. Expect BB40014. A row of a table.
        // 141. Expect BB40014. The header above it. Both are in the class at the end of this file.
        let parisTable = UITableView(frame: .zero, style: .plain).srcLine()
        parisTable.dataSource = largePhotoSource
        parisTable.delegate = largePhotoSource
        parisTable.isScrollEnabled = false
        parisTable.sectionHeaderTopPadding = 0
        parisTable.backgroundColor = .clear
        parisTable.heightAnchor.constraint(equalToConstant: 96).isActive = true
        parisTable.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 142. Expect BB40016. A row of a table.
        // 143. Expect BB40016. The header above it. Both are in the class at the end of this file.
        let kyotoTable = UITableView(frame: .zero, style: .plain).srcLine()
        kyotoTable.dataSource = largeOpacitySource
        kyotoTable.delegate = largeOpacitySource
        kyotoTable.isScrollEnabled = false
        kyotoTable.sectionHeaderTopPadding = 0
        kyotoTable.backgroundColor = .clear
        kyotoTable.heightAnchor.constraint(equalToConstant: 96).isActive = true
        kyotoTable.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 144. Expect BB40014. A cell of a collection view. It is in the class at the end of this
        // file.
        var libraryCardsStyle = UICollectionLayoutListConfiguration(appearance: .plain)
        libraryCardsStyle.backgroundColor = .clear
        let libraryCards = UICollectionView(
            frame: .zero,
            collectionViewLayout: UICollectionViewCompositionalLayout.list(using: libraryCardsStyle)
        ).srcLine()
        libraryCards.register(UICollectionViewListCell.self, forCellWithReuseIdentifier: "cell")
        libraryCards.dataSource = largePhotoSource
        libraryCards.isScrollEnabled = false
        libraryCards.backgroundColor = .clear
        libraryCards.heightAnchor.constraint(equalToConstant: 60).isActive = true
        libraryCards.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 145. Expect BB40016. A cell of a collection view. It is in the class at the end of this
        // file.
        var cinemaVouchersStyle = UICollectionLayoutListConfiguration(appearance: .plain)
        cinemaVouchersStyle.backgroundColor = .clear
        let cinemaVouchers = UICollectionView(
            frame: .zero,
            collectionViewLayout: UICollectionViewCompositionalLayout.list(using: cinemaVouchersStyle)
        ).srcLine()
        cinemaVouchers.register(UICollectionViewListCell.self, forCellWithReuseIdentifier: "cell")
        cinemaVouchers.dataSource = largeOpacitySource
        cinemaVouchers.isScrollEnabled = false
        cinemaVouchers.backgroundColor = .clear
        cinemaVouchers.heightAnchor.constraint(equalToConstant: 60).isActive = true
        cinemaVouchers.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 146. Expect BB40014. The title and the message of an empty screen.
        var noPhotosStyle = UIContentUnavailableConfiguration.empty()
        noPhotosStyle.text = "No photos yet"
        noPhotosStyle.textProperties.font = .systemFont(ofSize: 22, weight: .regular)
        noPhotosStyle.textProperties.color = .white
        noPhotosStyle.secondaryText = "Your photos appear here"
        noPhotosStyle.secondaryTextProperties.font = .systemFont(ofSize: 18, weight: .regular)
        noPhotosStyle.secondaryTextProperties.color = .white
        noPhotosStyle.background.image = photo
        noPhotosStyle.background.imageContentMode = .scaleToFill
        let noPhotos = UIContentUnavailableView(configuration: noPhotosStyle).srcLine()
        noPhotos.heightAnchor.constraint(equalToConstant: 110).isActive = true
        noPhotos.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 147. Expect BB40016. The title and the message of an empty screen.
        var noSongsStyle = UIContentUnavailableConfiguration.empty()
        noSongsStyle.text = "No songs yet"
        noSongsStyle.textProperties.font = .systemFont(ofSize: 22, weight: .regular)
        noSongsStyle.textProperties.color = UIColor(hex: "#1C1C1E")
        noSongsStyle.secondaryText = "Your songs appear here"
        noSongsStyle.secondaryTextProperties.font = .systemFont(ofSize: 18, weight: .regular)
        noSongsStyle.secondaryTextProperties.color = UIColor(hex: "#1C1C1E")
        noSongsStyle.background.backgroundColor = UIColor(hex: "#FFD60A").withAlphaComponent(0.3)
        let noSongs = UIContentUnavailableView(configuration: noSongsStyle).srcLine()
        noSongs.heightAnchor.constraint(equalToConstant: 110).isActive = true
        noSongs.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 148. Expect BB40016. The badge on a tab. A badge can't have an image.
        let saleTabsStyle = UITabBarAppearance()
        saleTabsStyle.configureWithOpaqueBackground()
        saleTabsStyle.backgroundColor = .systemBackground
        for item in [saleTabsStyle.stackedLayoutAppearance, saleTabsStyle.inlineLayoutAppearance, saleTabsStyle.compactInlineLayoutAppearance] {
            for state in [item.normal, item.selected] {
                state.badgeBackgroundColor = UIColor(hex: "#FFD60A").withAlphaComponent(0.3)
                state.badgeTextAttributes = [
                    .foregroundColor: UIColor(hex: "#1C1C1E"),
                    .font: UIFont.systemFont(ofSize: 14, weight: .bold)
                ]
                state.titleTextAttributes = [.foregroundColor: UIColor.label]
            }
        }
        let saleTabs = UITabBar().srcLine()
        saleTabs.items = [
            UITabBarItem(title: "Sale", image: UIImage(systemName: "tag"), tag: 0),
            UITabBarItem(title: "Account", image: UIImage(systemName: "person"), tag: 1)
        ]
        saleTabs.items?.first?.badgeValue = "New"
        saleTabs.selectedItem = saleTabs.items?.last
        saleTabs.standardAppearance = saleTabsStyle
        saleTabs.scrollEdgeAppearance = saleTabsStyle
        saleTabs.widthAnchor.constraint(equalToConstant: 300).isActive = true

        return [
            overRow("100. Text box 18pt over a photo. Expect BB40014", labeled(diaryLabel, diaryCard)),
            overRow("101. Text box 18pt, see-through background. Expect BB40016", labeled(shoppingLabel, shopping)),
            overRow("102. Text field 18pt over a photo. Expect BB40014", labeled(displayNameLabel, displayName)),
            overRow("103. Text field 18pt, see-through text. Expect BB40016", labeled(familyNameLabel, familyName)),
            overRow("104. Placeholder 18pt over a photo. Expect BB40014", labeled(townLabel, townCard)),
            overRow("105. Placeholder 18pt, see-through text. Expect BB40016", labeled(companyLabel, company)),
            overRow("106. Password hint 18pt over a photo. Expect BB40014", labeled(passwordLabel, passwordCard)),
            overRow("107. Password hint 18pt, see-through text. Expect BB40016", labeled(oldPasswordLabel, oldPassword)),
            overRow("108. Search text 18pt over a photo. Expect BB40014", bookSearchCard),
            overRow("109. Search text 18pt, see-through background. Expect BB40016", songSearch),
            overRow("110. Search hint 18pt over a photo. Expect BB40014", museumSearchCard),
            overRow("111. Search hint 18pt, see-through text. Expect BB40016", trainSearch),
            overRow("112. Search scopes 14pt bold over a photo. Expect BB40014", paintingSearch),
            overRow("113. Search scopes 14pt bold, see-through text. Expect BB40016", concertSearch),
            overRow("114. Link in text 18pt over a photo. Expect BB40014", floorPlanCard),
            overRow("115. Link in text 18pt, see-through text. Expect BB40016", busTimes),
            overRow("116. Link 18pt over a photo. Expect BB40014", galleryCard),
            overRow("117. Link 18pt, see-through text. Expect BB40016", mistake),
            overRow("118. Colored word 18pt over a photo. Expect BB40014", nextShowCard),
            overRow("119. Colored word 18pt, see-through text. Expect BB40016", orderStatus),
            overRow("120. Button 18pt over a photo. Expect BB40014", quiz),
            overRow("121. Button 18pt, see-through background. Expect BB40016", askLater),
            overRow("122. Filled button 18pt over a photo. Expect BB40014", booking),
            overRow("123. Filled button 18pt, see-through background. Expect BB40016", gift),
            overRow("124. Menu button 18pt over a photo. Expect BB40014", language),
            overRow("125. Menu button 18pt, see-through text. Expect BB40016", shirtSize),
            overRow("126. Button subtitle 18pt over a photo. Expect BB40014", familyTicket),
            overRow("127. Button subtitle 18pt, see-through text. Expect BB40016", yearTicket),
            overRow("128. Segments 14pt bold over a photo. Expect BB40014", season),
            overRow("129. Segments 14pt bold, see-through text. Expect BB40016", floor),
            overRow("130. Picker wheel 18pt over a photo. Expect BB40014", labeled(hallLabel, hallCard)),
            overRow("131. Picker wheel 18pt, see-through text. Expect BB40016", labeled(entranceLabel, entrance)),
            overRow("132. Tab bar item 14pt bold over a photo. Expect BB40014", artTabsCard),
            overRow("133. Tab bar item 14pt bold, see-through text. Expect BB40016", shopTabs),
            overRow("134. Bar title 18pt over a photo. Expect BB40014", paintingsBar),
            overRow("135. Bar title 18pt, see-through text. Expect BB40016", sculpturesBar),
            overRow("136. Large bar title 34pt over a photo. Expect BB40014", exhibitionsBar),
            overRow("137. Large bar title 34pt, see-through text. Expect BB40016", workshopsBar),
            overRow("138. Toolbar button 18pt over a photo. Expect BB40014", editBarCard),
            overRow("139. Toolbar button 18pt, see-through text. Expect BB40016", sortingBar),
            overRow("140. Table row 18pt over a photo. Expect BB40014. 141. Table header 18pt over a photo. Expect BB40014", parisTable),
            overRow("142. Table row 18pt, see-through background. Expect BB40016. 143. Table header 18pt, see-through text. Expect BB40016", kyotoTable),
            overRow("144. Collection cell 18pt over a photo. Expect BB40014", libraryCards),
            overRow("145. Collection cell 18pt, see-through background. Expect BB40016", cinemaVouchers),
            overRow("146. Empty state 18pt over a photo. Expect BB40014", noPhotos),
            overRow("147. Empty state 18pt, see-through background. Expect BB40016", noSongs),
            overRow("148. Tab badge 14pt bold, see-through background. Expect BB40016", saleTabs)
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
        choice.textColor = UIColor(hex: "#000000").withAlphaComponent(0.75)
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
        content.textProperties.color = UIColor(hex: "#1C1C1E")
        cell.contentConfiguration = content
        cell.backgroundColor = UIColor(hex: "#FFD60A").withAlphaComponent(0.3)
        return cell
    }

    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        // 74. Expect BB40011. The header above the rows.
        let header = UITableViewHeaderFooterView(reuseIdentifier: nil).srcLine()
        var content = header.defaultContentConfiguration()
        content.text = "Saved trips"
        content.textProperties.font = .systemFont(ofSize: 15, weight: .regular)
        content.textProperties.color = UIColor(hex: "#000000").withAlphaComponent(0.75)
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
        content.textProperties.color = UIColor(hex: "#1C1C1E")
        cell.contentConfiguration = content
        var background = UIBackgroundConfiguration.clear()
        background.backgroundColor = UIColor(hex: "#FFD60A").withAlphaComponent(0.3)
        cell.backgroundConfiguration = background
        return cell
    }
}

// MARK: - BB40014: the picker wheel, the table, and the collection

/// Gives the picker wheel, the table, and the collection of BB40014 their content.
/// The view controller does it for rows 130, 140, 141, and 144.
private final class LargePhotoSource: NSObject {
    private let photo: UIImage

    init(photo: UIImage) {
        self.photo = photo
    }
}

extension LargePhotoSource: UIPickerViewDataSource, UIPickerViewDelegate {
    func numberOfComponents(in pickerView: UIPickerView) -> Int { 1 }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int { 1 }

    func pickerView(_ pickerView: UIPickerView, viewForRow row: Int, forComponent component: Int, reusing view: UIView?) -> UIView {
        let choice = UILabel().srcLine()
        choice.text = "Concert hall"
        choice.font = .systemFont(ofSize: 18, weight: .regular)
        choice.textColor = .white
        choice.textAlignment = .center
        return choice
    }
}

extension LargePhotoSource: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { 1 }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        // 140. Expect BB40014. A row of a table.
        let cell = UITableViewCell(style: .default, reuseIdentifier: nil).srcLine()
        var content = cell.defaultContentConfiguration()
        content.text = "Paris in spring"
        content.textProperties.font = .systemFont(ofSize: 18, weight: .regular)
        content.textProperties.color = .white
        cell.contentConfiguration = content
        cell.backgroundView = UIImageView(image: photo)
        return cell
    }

    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        // 141. Expect BB40014. The header above the rows.
        let header = UITableViewHeaderFooterView(reuseIdentifier: nil).srcLine()
        var content = header.defaultContentConfiguration()
        content.text = "City breaks"
        content.textProperties.font = .systemFont(ofSize: 18, weight: .regular)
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

extension LargePhotoSource: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int { 1 }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        // 144. Expect BB40014. A cell of a collection view.
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath).srcLine()
        var content = UIListContentConfiguration.cell()
        content.text = "Library card"
        content.textProperties.font = .systemFont(ofSize: 18, weight: .regular)
        content.textProperties.color = .white
        cell.contentConfiguration = content
        var background = UIBackgroundConfiguration.clear()
        background.image = photo
        background.imageContentMode = .scaleToFill
        cell.backgroundConfiguration = background
        return cell
    }
}

// MARK: - BB40016: the picker wheel, the table, and the collection

/// Gives the picker wheel, the table, and the collection of BB40016 their content.
/// The view controller does it for rows 131, 142, 143, and 145.
private final class LargeOpacitySource: NSObject {}

extension LargeOpacitySource: UIPickerViewDataSource, UIPickerViewDelegate {
    func numberOfComponents(in pickerView: UIPickerView) -> Int { 1 }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int { 1 }

    func pickerView(_ pickerView: UIPickerView, viewForRow row: Int, forComponent component: Int, reusing view: UIView?) -> UIView {
        let choice = UILabel().srcLine()
        choice.text = "North gate"
        choice.font = .systemFont(ofSize: 18, weight: .regular)
        choice.textColor = UIColor(hex: "#000000").withAlphaComponent(0.75)
        choice.textAlignment = .center
        return choice
    }
}

extension LargeOpacitySource: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { 1 }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        // 142. Expect BB40016. A row of a table.
        let cell = UITableViewCell(style: .default, reuseIdentifier: nil).srcLine()
        var content = cell.defaultContentConfiguration()
        content.text = "Kyoto in summer"
        content.textProperties.font = .systemFont(ofSize: 18, weight: .regular)
        content.textProperties.color = UIColor(hex: "#1C1C1E")
        cell.contentConfiguration = content
        cell.backgroundColor = UIColor(hex: "#FFD60A").withAlphaComponent(0.3)
        return cell
    }

    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        // 143. Expect BB40016. The header above the rows.
        let header = UITableViewHeaderFooterView(reuseIdentifier: nil).srcLine()
        var content = header.defaultContentConfiguration()
        content.text = "Train trips"
        content.textProperties.font = .systemFont(ofSize: 18, weight: .regular)
        content.textProperties.color = UIColor(hex: "#000000").withAlphaComponent(0.75)
        header.contentConfiguration = content
        var background = UIBackgroundConfiguration.clear()
        background.backgroundColor = .clear
        header.backgroundConfiguration = background
        header.accessibilityTraits.insert(.header)
        return header
    }

    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat { 50 }
}

extension LargeOpacitySource: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int { 1 }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        // 145. Expect BB40016. A cell of a collection view.
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath).srcLine()
        var content = UIListContentConfiguration.cell()
        content.text = "Cinema voucher"
        content.textProperties.font = .systemFont(ofSize: 18, weight: .regular)
        content.textProperties.color = UIColor(hex: "#1C1C1E")
        cell.contentConfiguration = content
        var background = UIBackgroundConfiguration.clear()
        background.backgroundColor = UIColor(hex: "#FFD60A").withAlphaComponent(0.3)
        cell.backgroundConfiguration = background
        return cell
    }
}
