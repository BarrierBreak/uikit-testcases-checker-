import UIKit

/// TEXT CONTRAST — Partial tier, solid backgrounds.
///
/// Nothing in rows 1 to 41 is glaringly low contrast. Every sample is readable to most
/// sighted users in good light, which is exactly why these survive design
/// review. They fail on the arithmetic, and most of them fail by a margin
/// small enough that a checker with sloppy rounding or a wrong size
/// threshold will report them as passing.
///
/// Three distinct kinds of near-miss are represented, and they need
/// different things from the ruleset:
///
///   • ROUNDING — 4.478:1 and 2.995:1 are below their thresholds. A
///     checker that rounds to one decimal before comparing reports 4.5
///     and 3.0 and passes both. Compare at full precision, then round for
///     display only.
///   • THRESHOLD — text that is large enough for 3:1, or is not, depending
///     on a size and weight rule that is easy to implement wrongly. Bold
///     alone does not make text large; it must be 14pt AND bold.
///   • LEVEL — ratios that pass 1.4.3 AA and fail 1.4.6 AAA. Correct or
///     not depending on which level is being tested, so the ruleset must
///     report the level rather than a bare pass/fail.
///
/// Rows 11 to 14 test the two rules by ID, right at the line between
/// BB40018 (standard text, 4.5:1) and BB40020 (large text, 3:1).
///
/// Rows 15 to 41 do the same for the other components that show text.
///
/// In rows 11 to 41, "expect" says what these two rules must do. "No result" means
/// that neither may report the row. The colors, ratios, and sizes were measured on the
/// screen that iOS draws, in light and dark mode, at the default text size.
///
/// iOS changes the colors of its own picker wheel, tab bar, toolbar, and scope buttons
/// (rows 29, 30, 32, and 39). For these rows, the list shows the colors on the screen, not
/// the ones in the code.
///
/// Scenarios covered (41):
///   1.  Body 17pt regular      #777777 on #FFFFFF — 4.478:1  fails AA by 0.022
///   2.  Large 18pt regular     #959595 on #FFFFFF — 2.995:1  fails large AA by 0.005
///   3.  Bold 13pt              #8A8A8E on #FFFFFF — 3.44:1   bold but NOT large
///   4.  Button title on tint   #FFFFFF on #2F80ED — 3.87:1   large-only
///   5.  Caption 13pt           #8A8A8E on #FFFFFF — 3.44:1   fails AA
///   6.  Cell subtitle 15pt     #707070 on #FFFFFF — 4.95:1   AA pass, AAA fail
///   7.  Section header 13pt    #6B6B6B on #FFFFFF — 5.33:1   AA pass, AAA fail
///   8.  Badge 11pt on tint     #FFFFFF on #2F80ED — 3.87:1   fails AA at 11pt
///   9.  Error 13pt             #FF3B30 on #FFFFFF — 3.55:1   system red fails
///   10. Placeholder text       #8A8A8E on #FFFFFF — 3.44:1   NOT exempt
///   11. Text 17pt regular      #888888 on #FFFFFF — 3.54:1   expect BB40018
///   12. Text 18pt regular      #888888 on #FFFFFF — 3.54:1   expect no result
///   13. Subheadline 15pt       #8A8A8E on #FFFFFF — 3.44:1   expect BB40018
///   14. Text 14pt bold         #999999 on #FFFFFF — 2.85:1   expect BB40020
///   15. Text box 17pt           #888888 on #FFFFFF — 3.54:1  expect BB40018
///   16. Text box 24pt           #888888 on #FFFFFF — 3.54:1  expect no result
///   17. Text field 24pt         #888888 on #FFFFFF — 3.54:1  expect no result
///   18. Placeholder 17pt        #888888 on #FFFFFF — 3.54:1  expect BB40018
///   19. Password hint 17pt      #888888 on #FFFFFF — 3.54:1  expect BB40018
///   20. Search text 17pt        #888888 on #FFFFFF — 3.54:1  expect BB40018
///   21. Link in text 17pt       #888888 on #FFFFFF — 3.54:1  expect BB40018
///   22. Link 20pt bold          #888888 on #FFFFFF — 3.54:1  expect no result
///   23. Colored word 17pt       #888888 on #FFFFFF — 3.54:1  expect BB40018
///   24. Colored word 24pt       #888888 on #FFFFFF — 3.54:1  expect no result
///   25. Filled button 17pt      #FFFFFF on #2F80ED — 3.87:1  expect BB40018
///   26. Filled button 20pt bold #FFFFFF on #2F80ED — 3.87:1  expect no result
///   27. Menu button 17pt        #888888 on #FFFFFF — 3.54:1  expect BB40018
///   28. Segments 13pt           #888888 on #FFFFFF — 3.54:1  expect BB40018
///   29. Picker wheel 23pt       #7B7B7C on #F4F4F5 — 3.85:1  expect no result
///   30. Tab bar item            #8A8A8A on #EBEBEB — 2.90:1  expect BB40018
///   31. Bar title 17pt          #888888 on #FFFFFF — 3.54:1  expect BB40018
///   32. Toolbar button 17pt     #B0B0B0 on #FDFDFD — 2.13:1  expect BB40018
///   33. List row 17pt           #888888 on #FFFFFF — 3.54:1  expect BB40018
///   34. List header 20pt bold   #888888 on #FFFFFF — 3.54:1  expect no result
///   35. Large bar title 34pt bold #888888 on #FFFFFF — 3.54:1  expect no result
///   36. Button subtitle 15pt    #888888 on #FFFFFF — 3.54:1  expect BB40018
///   37. Tab badge 13pt          #FFFFFF on #2F80ED — 3.87:1  expect BB40018
///   38. Search hint 17pt        #888888 on #FFFFFF — 3.54:1  expect BB40018
///   39. Search scopes 13pt      #8A8A8A on #E6E6E6 — 2.77:1  expect BB40018
///   40. Collection cell 17pt    #888888 on #FFFFFF — 3.54:1  expect BB40018
///   41. Empty state 15pt        #888888 on #FFFFFF — 3.54:1  expect BB40018
///
/// Scenario 10 is the counterpart to the Pass file's disabled control.
/// Placeholder text is real text in an active field and carries the full
/// 4.5:1 requirement. It is frequently mistaken for exempt because it
/// looks like a hint, and UIKit's own default placeholder colour does not
/// meet AA. A ruleset that exempts placeholders is under-reporting.
///
/// CHECKS BY A PERSON: BB40008 and BB40009, rows 42 to 81.
///
/// BB40008 (standard text) and BB40009 (large text) ask a person to check the contrast. The
/// XCTest library and the overlay must ask when a color can change, because then one
/// measurement isn't enough. These rows pass on the screen in light mode. Rows 42 to 49, and
/// 54 and up, fail in dark mode or with Increase Contrast.
///
/// Rows 50 to 53 look alike, but other rules cover them: text over an image (BB40010 and
/// BB40014) and text with opacity (BB40011 and BB40016).
///
/// In light mode, an error (BB40018 or BB40020) would be wrong on every row.
///
/// In these rows, "expect" says what BB40008 and BB40009 must do.
/// "No result" means that neither of them may report the row.
///
/// The rule lists of the XCTest library and the overlay number these two checks BB40508 and
/// BB40509.
///
/// Rows 55 and up repeat the case for each component that shows text.
///
/// The list shows the colors on the screen in light mode, measured on iOS 27. Where iOS
/// changes a color itself, as in a tab bar, they differ from the ones in the code.
///
/// Rows for BB40008 and BB40009 (40):
///   42. Text 17pt                       #595959 on #F2F2F7, 6.28:1      expect BB40008
///   43. Text 24pt                       #595959 on #F2F2F7, 6.28:1      expect BB40009
///   44. Text 14pt bold                  #595959 on #F2F2F7, 6.28:1      expect BB40009
///   45. Text 13pt bold                  #595959 on #F2F2F7, 6.28:1      expect BB40008
///   46. Text 18pt                       #595959 on #F2F2F7, 6.28:1      expect BB40009
///   47. System color 17pt               #6155F5 on #FFFFFF, 5.09:1      expect BB40008
///   48. System color on black 17pt      #8E8E93 on #000000, 6.44:1      expect BB40008
///   49. Status color 17pt               #6155F5 on #FFFFFF, 5.09:1      expect BB40008
///   50. Text over an image 17pt         #FFFFFF on #000000, 21.00:1     expect no result
///   51. Text over an image 24pt         #FFFFFF on #000000, 21.00:1     expect no result
///   52. See-through background 17pt     #1C1C1E on #FFF0B3, 14.88:1     expect no result
///   53. See-through background 24pt     #1C1C1E on #FFF0B3, 14.88:1     expect no result
///   54. Body style 17pt                 #595959 on #F2F2F7, 6.28:1      expect BB40008
///   55. Text box 17pt                   #595959 on #F2F2F7, 6.28:1      expect BB40008
///   56. Text box 24pt                   #595959 on #F2F2F7, 6.28:1      expect BB40009
///   57. Text field 24pt                 #595959 on #F2F2F7, 6.28:1      expect BB40009
///   58. Placeholder 17pt                #595959 on #F2F2F7, 6.28:1      expect BB40008
///   59. Password hint 17pt              #595959 on #F2F2F7, 6.28:1      expect BB40008
///   60. Search text 17pt                #595959 on #F2F2F7, 6.28:1      expect BB40008
///   61. Link in text 17pt               #595959 on #F2F2F7, 6.28:1      expect BB40008
///   62. Link 20pt bold                  #595959 on #F2F2F7, 6.28:1      expect BB40009
///   63. Colored word 17pt               #595959 on #F2F2F7, 6.28:1      expect BB40008
///   64. Colored word 24pt               #595959 on #F2F2F7, 6.28:1      expect BB40009
///   65. Filled button 17pt              #FFFFFF on #6155F5, 5.09:1      expect BB40008
///   66. Filled button 20pt bold         #FFFFFF on #6155F5, 5.09:1      expect BB40009
///   67. Menu button 17pt                #595959 on #F2F2F7, 6.28:1      expect BB40008
///   68. Segments 13pt                   #595959 on #F2F2F7, 6.28:1      expect BB40008
///   69. Picker wheel 23pt               #5D5D5E on #E8E8ED, 5.39:1      expect BB40009
///   70. Tab bar item                    #1E1E20 on #EBEBEB, 13.96:1     expect BB40008
///   71. Bar title 17pt                  #595959 on #F2F2F7, 6.28:1      expect BB40008
///   72. Toolbar button 17pt             #1D1D1F on #FDFDFD, 16.55:1     expect BB40008
///   73. List row 17pt                   #595959 on #F2F2F7, 6.28:1      expect BB40008
///   74. List header 20pt bold           #595959 on #F2F2F7, 6.28:1      expect BB40009
///   75. Large bar title 34pt bold       #595959 on #F2F2F7, 6.28:1      expect BB40009
///   76. Button subtitle 15pt            #595959 on #F2F2F7, 6.28:1      expect BB40008
///   77. Tab badge 13pt                  #FFFFFF on #6155F5, 5.09:1      expect BB40008
///   78. Search hint 17pt                #595959 on #F2F2F7, 6.28:1      expect BB40008
///   79. Search scopes 13pt              #5B5B5B on #E6E6E6, 5.44:1      expect BB40008
///   80. Collection cell 17pt            #595959 on #FFFFFF, 7.00:1      expect BB40008
///   81. Empty state 15pt                #595959 on #F2F2F7, 6.28:1      expect BB40008
///
/// TEXT THAT PASSES: BB40022 and BB40024, rows 11 to 109.
///
/// BB40022 (large text) and BB40024 (standard text) say that the contrast is sufficient. They
/// are passed checks, not problems. Large text is at least 18pt, or at least 14pt and bold, and
/// needs 3:1. Standard text needs 4.5:1.
///
/// The XCTest library and the overlay number these two checks BB40522 and BB40524.
///
/// Rows 11 to 81 test these two IDs as well. In the lists above, "no result" is about the other
/// IDs. Expect BB40022 for rows 12, 16, 17, 22, 24, 26, 29, 34, and 35. No other row there may
/// get one of them: its text is below the limit, or a person has to check it.
///
/// Every text below is between the two limits. The same color passes as large text and fails as
/// standard text, so only the size decides.
///
/// Rows 82 to 91 set the size in different ways. Rows 92 to 109 show each component in the size
/// that it doesn't have in rows 15 to 41. The picker wheel and the large bar title aren't
/// there, because their text is always large.
///
/// Each row tests one text. The others, such as the caption, the label of a field, the dark
/// message of an empty screen, or the tab that isn't chosen, pass and aren't part of the test.
///
/// Rows for BB40022 and BB40024 (28 new):
///   82. Text 17pt                 #888888 on #FFFFFF, 3.54:1    expect BB40018
///   83. Text 18pt                 #888888 on #FFFFFF, 3.54:1    expect BB40022
///   84. Text 13pt bold            #888888 on #FFFFFF, 3.54:1    expect BB40018
///   85. Text 14pt bold            #888888 on #FFFFFF, 3.54:1    expect BB40022
///   86. Text 14pt heavy           #888888 on #FFFFFF, 3.54:1    expect BB40022
///   87. Body style 17pt           #888888 on #FFFFFF, 3.54:1    expect BB40018
///   88. Title style 28pt          #888888 on #FFFFFF, 3.54:1    expect BB40022
///   89. Custom font 18pt          #888888 on #FFFFFF, 3.54:1    expect BB40022
///   90. Light on dark 17pt        #6C6C70 on #1C1C1E, 3.25:1    expect BB40018
///   91. Light on dark 24pt        #6C6C70 on #1C1C1E, 3.25:1    expect BB40022
///   92. Placeholder 24pt          #888888 on #FFFFFF, 3.54:1    expect BB40022
///   93. Password hint 24pt        #888888 on #FFFFFF, 3.54:1    expect BB40022
///   94. Search text 20pt          #888888 on #FFFFFF, 3.54:1    expect BB40022
///   95. Search hint 20pt          #888888 on #FFFFFF, 3.54:1    expect BB40022
///   96. Link in text 24pt         #888888 on #FFFFFF, 3.54:1    expect BB40022
///   97. Link 17pt                 #888888 on #FFFFFF, 3.54:1    expect BB40018
///   98. Menu button 20pt bold     #888888 on #FFFFFF, 3.54:1    expect BB40022
///   99. Button subtitle 18pt      #888888 on #FFFFFF, 3.54:1    expect BB40022
///   100. Segments 14pt bold        #888888 on #FFFFFF, 3.54:1    expect BB40022
///   101. Search scopes 14pt bold   #7A7A7A on #E6E6E6, 3.44:1    expect BB40022
///   102. Tab bar item 14pt bold    #7A7A7A on #EBEBEB, 3.60:1    expect BB40022
///   103. Tab badge 14pt bold       #FFFFFF on #2F80ED, 3.87:1    expect BB40022
///   104. Bar title 20pt bold       #888888 on #FFFFFF, 3.54:1    expect BB40022
///   105. Toolbar button 20pt bold  #85858A on #FFFFFF, 3.67:1    expect BB40022
///   106. Table row 24pt            #888888 on #FFFFFF, 3.54:1    expect BB40022
///   107. Table header 13pt         #888888 on #FFFFFF, 3.54:1    expect BB40018
///   108. Collection cell 24pt      #888888 on #FFFFFF, 3.54:1    expect BB40022
///   109. Empty state 22pt bold     #888888 on #FFFFFF, 3.54:1    expect BB40022
final class AccessibleTextContrastPartialViewController: UIViewController {

    private let contentStack = UIStackView()
    private let manualCheckSource = ManualCheckSource()
    private let sizeSource = SizeSource()
    /// The app learns this while it runs.
    private var daysLate = 2
    /// A dark picture with a lighter strip at the bottom, away from the text.
    private let photo = UIGraphicsImageRenderer(size: CGSize(width: 300, height: 80)).image { context in
        UIColor.black.setFill()
        context.fill(CGRect(x: 0, y: 0, width: 300, height: 80))
        UIColor(white: 0.25, alpha: 1).setFill()
        context.fill(CGRect(x: 0, y: 60, width: 300, height: 20))
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Text Contrast (Partial)"
        view.backgroundColor = UIColor(hex: "#FFFFFF")
        buildLayout()
    }

    private func buildLayout() {
        // 1. Body text at 4.478:1. Twenty-two thousandths below the bar.
        // Visually indistinguishable from the Pass file's 4.54:1 sample,
        // and the single most common false negative in contrast tooling.
        let body = label(
            "The quick brown fox jumps over the lazy dog.",
            font: .systemFont(ofSize: 17, weight: .regular),
            color: "#777777"
        ).srcLine()

        // 2. Large text at 2.995:1, five thousandths below the 3:1 bar for
        // large text. Same rounding trap at the other threshold.
        let large = label(
            "Large headline text",
            font: .systemFont(ofSize: 18, weight: .regular),
            color: "#959595"
        ).srcLine()

        // 3. The bold trap. 13pt bold is NOT large text — WCAG requires
        // 14pt or larger when bold. A checker that treats any bold text as
        // large applies 3:1, sees 3.44:1, and passes it. The correct
        // threshold is 4.5:1, which this fails.
        let boldTrap = label(
            "Bold, but only 13pt",
            font: .systemFont(ofSize: 13, weight: .bold),
            color: "#8A8A8E"
        ).srcLine()

        // 4. A very common brand blue. 3.87:1 with white passes as large
        // text and fails as normal, so the same button is compliant with a
        // 20pt title and non-compliant with a 17pt one.
        let button = UIButton(type: .custom).srcLine()
        button.setTitle("Continue", for: .normal)
        button.setTitleColor(UIColor(hex: "#FFFFFF"), for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 17, weight: .semibold)
        button.backgroundColor = UIColor(hex: "#2F80ED")
        button.layer.cornerRadius = 10
        button.contentEdgeInsets = UIEdgeInsets(top: 12, left: 20, bottom: 12, right: 20)

        // 5. Secondary caption. 3.44:1 — the classic "grey it out because
        // it is less important" failure. Small text has no exemption.
        let caption = label(
            "Last updated 3 minutes ago",
            font: .systemFont(ofSize: 13, weight: .regular),
            color: "#8A8A8E"
        ).srcLine()

        // 6. 4.95:1 — passes 1.4.3 AA, fails 1.4.6 AAA at 7:1. Correct or
        // incorrect entirely depending on the level being tested.
        let subtitle = label(
            "Arriving Thursday, 14 March",
            font: .systemFont(ofSize: 15, weight: .regular),
            color: "#707070"
        ).srcLine()

        // 7. Same shape: 5.33:1, AA pass and AAA fail.
        let header = label(
            "CONNECTIVITY",
            font: .systemFont(ofSize: 13, weight: .semibold),
            color: "#6B6B6B"
        ).srcLine()

        // 8. Badge at 11pt. Small text on a mid-tone tint — 3.87:1 needs
        // to clear 4.5:1 and does not. Badges are also often the last
        // thing anyone checks.
        let badge = paddedLabel(
            "3 NEW",
            font: .systemFont(ofSize: 11, weight: .bold),
            color: "#FFFFFF",
            background: "#2F80ED"
        )

        // 9. The stock system red against white is 3.55:1. Error text is
        // the worst possible place for a marginal ratio, since it is what
        // the user must read to recover from a mistake.
        let error = label(
            "Enter a valid email address",
            font: .systemFont(ofSize: 13, weight: .regular),
            color: "#FF3B30"
        ).srcLine()

        // 10. Placeholder — NOT exempt, and 3.44:1 fails AA.
        let field = UITextField().srcLine()
        field.borderStyle = .roundedRect
        field.font = .systemFont(ofSize: 17, weight: .regular)
        field.textColor = UIColor(hex: "#3D3D3D")
        field.attributedPlaceholder = NSAttributedString(
            string: "Email address",
            attributes: [.foregroundColor: UIColor(hex: "#8A8A8E")]
        )
        field.widthAnchor.constraint(equalToConstant: 260).isActive = true

        // 11 and 12 are one pair: the same color, one point apart.
        // 11. Expect BB40018. 17pt is one point too small to be large text, so it
        // needs 4.5:1 and fails.
        let onePointShort = label(
            "Seventeen points is standard text",
            font: .systemFont(ofSize: 17, weight: .regular),
            color: "#888888"
        ).srcLine()

        // 12. Expect no result. 18pt is large text, so 3.54:1 passes. This is the only
        // one of the four that must NOT be reported.
        let justLarge = label(
            "Eighteen points is large text",
            font: .systemFont(ofSize: 18, weight: .regular),
            color: "#888888"
        ).srcLine()

        // 13. Expect BB40018. The subheadline style is 15pt regular.
        // This is standard text, so 3.44:1 fails.
        let subheadline = label(
            "Subheadline style is small",
            font: .preferredFont(forTextStyle: .subheadline),
            color: "#8A8A8E"
        ).srcLine()

        // 14. Expect BB40020. 14pt bold is large text and needs 3:1. 2.85:1 is just
        // below that.
        let smallestBold = label(
            "Fourteen points bold is large text",
            font: .systemFont(ofSize: 14, weight: .bold),
            color: "#999999"
        ).srcLine()

        contentStack.axis = .vertical
        contentStack.spacing = 24
        contentStack.alignment = .leading
        contentStack.translatesAutoresizingMaskIntoConstraints = false

        [
            row("1. Body 17pt — 4.478:1 (AA fail)", body),
            row("2. Large 18pt — 2.995:1 (large AA fail)", large),
            row("3. Bold 13pt — 3.44:1 (not large; AA fail)", boldTrap),
            row("4. Button title — 3.87:1 (large only)", button),
            row("5. Caption 13pt — 3.44:1 (AA fail)", caption),
            row("6. Cell subtitle — 4.95:1 (AA pass, AAA fail)", subtitle),
            row("7. Section header — 5.33:1 (AA pass, AAA fail)", header),
            row("8. Badge 11pt — 3.87:1 (AA fail)", badge),
            row("9. Error 13pt — 3.55:1 (AA fail)", error),
            row("10. Placeholder — 3.44:1 (not exempt)", field),
            row("11. Text 17pt, 3.54:1. Expect BB40018", onePointShort),
            row("12. Text 18pt, 3.54:1. Expect no result", justLarge),
            row("13. Subheadline 15pt, 3.44:1. Expect BB40018", subheadline),
            row("14. Text 14pt bold, 2.85:1. Expect BB40020", smallestBold)
        ].forEach { contentStack.addArrangedSubview($0) }
        componentRows().forEach { row in
            // In dark mode iOS draws its own bars and wheels darker, which would change the ratios.
            row.overrideUserInterfaceStyle = .light
            contentStack.addArrangedSubview(row)
        }

        // Rows 42 to 81 follow dark mode, so the page behind them does too.
        let manualChecks = UIStackView(arrangedSubviews: manualCheckTextRows() + manualCheckComponentRows())
        manualChecks.axis = .vertical
        manualChecks.spacing = 24
        manualChecks.alignment = .leading
        manualChecks.backgroundColor = .systemBackground
        contentStack.addArrangedSubview(manualChecks)
        manualChecks.widthAnchor.constraint(equalTo: contentStack.widthAnchor).isActive = true

        // Rows 82 to 109 have fixed colors, like rows 1 to 41.
        for row in sizeTextRows() + sizeComponentRows() {
            row.overrideUserInterfaceStyle = .light
            contentStack.addArrangedSubview(row)
        }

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

    // MARK: - The other components that show text

    /// Rows 15 to 41. Each component draws its text with different code, so each one gets its
    /// own row. The two rules must treat them all alike.
    ///
    /// Not here, because UIKit has no setting for the color: the text of a date picker, an
    /// alert, and a context menu. Not here either: the text beside a switch, a stepper, or a
    /// progress bar, because it is a `UILabel`, which rows 1 to 14 cover.
    private func componentRows() -> [UIView] {
        // 15. Expect BB40018. A text box with several lines.
        let notesLabel = label(
            "Delivery notes",
            font: .systemFont(ofSize: 13, weight: .regular),
            color: "#3D3D3D"
        )
        let notes = UITextView().srcLine()
        notes.isScrollEnabled = false
        notes.font = .systemFont(ofSize: 17, weight: .regular)
        notes.textColor = UIColor(hex: "#888888")
        notes.backgroundColor = UIColor(hex: "#FFFFFF")
        notes.text = "Leave the parcel with a neighbor"
        notes.accessibilityLabel = "Delivery notes"
        notes.layer.borderColor = UIColor(hex: "#767676").cgColor
        notes.layer.borderWidth = 1
        notes.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 16. Expect no result. The same text box with large text.
        let largeNotesLabel = label(
            "Message to driver",
            font: .systemFont(ofSize: 13, weight: .regular),
            color: "#3D3D3D"
        )
        let largeNotes = UITextView().srcLine()
        largeNotes.isScrollEnabled = false
        largeNotes.font = .systemFont(ofSize: 24, weight: .regular)
        largeNotes.textColor = UIColor(hex: "#888888")
        largeNotes.backgroundColor = UIColor(hex: "#FFFFFF")
        largeNotes.text = "Call me on arrival"
        largeNotes.accessibilityLabel = "Message to driver"
        largeNotes.layer.borderColor = UIColor(hex: "#767676").cgColor
        largeNotes.layer.borderWidth = 1
        largeNotes.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 17. Expect no result. Large text that the user typed.
        let postalCodeLabel = label(
            "Postal code",
            font: .systemFont(ofSize: 13, weight: .regular),
            color: "#3D3D3D"
        )
        let postalCode = UITextField().srcLine()
        postalCode.borderStyle = .roundedRect
        postalCode.font = .systemFont(ofSize: 24, weight: .regular)
        postalCode.textColor = UIColor(hex: "#888888")
        postalCode.backgroundColor = UIColor(hex: "#FFFFFF")
        postalCode.text = "90210"
        postalCode.textContentType = .postalCode
        postalCode.accessibilityLabel = "Postal code"
        postalCode.widthAnchor.constraint(equalToConstant: 260).isActive = true

        // 18. Expect BB40018. A placeholder is real text and is not exempt.
        let cityLabel = label(
            "City",
            font: .systemFont(ofSize: 13, weight: .regular),
            color: "#3D3D3D"
        )
        let city = UITextField().srcLine()
        city.borderStyle = .roundedRect
        city.font = .systemFont(ofSize: 17, weight: .regular)
        city.textColor = UIColor(hex: "#3D3D3D")
        city.backgroundColor = UIColor(hex: "#FFFFFF")
        city.attributedPlaceholder = NSAttributedString(
            string: "City or town",
            attributes: [.foregroundColor: UIColor(hex: "#888888")]
        )
        city.textContentType = .addressCity
        city.accessibilityLabel = "City"
        city.widthAnchor.constraint(equalToConstant: 260).isActive = true

        // 19. Expect BB40018. The hint of a password field.
        let passwordLabel = label(
            "New password",
            font: .systemFont(ofSize: 13, weight: .regular),
            color: "#3D3D3D"
        )
        let password = UITextField().srcLine()
        password.borderStyle = .roundedRect
        password.isSecureTextEntry = true
        password.font = .systemFont(ofSize: 17, weight: .regular)
        password.textColor = UIColor(hex: "#3D3D3D")
        password.backgroundColor = UIColor(hex: "#FFFFFF")
        password.attributedPlaceholder = NSAttributedString(
            string: "At least 12 characters",
            attributes: [.foregroundColor: UIColor(hex: "#888888")]
        )
        password.textContentType = .newPassword
        password.accessibilityLabel = "New password"
        password.widthAnchor.constraint(equalToConstant: 260).isActive = true

        // 20. Expect BB40018. The search text. The bar's own field draws it.
        let search = UISearchBar().srcLine()
        search.searchBarStyle = .minimal
        search.searchTextField.font = .systemFont(ofSize: 17, weight: .regular)
        search.searchTextField.textColor = UIColor(hex: "#888888")
        search.searchTextField.backgroundColor = UIColor(hex: "#FFFFFF")
        search.text = "Running shoes"
        search.searchTextField.accessibilityLabel = "Search products"
        search.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 21. Expect BB40018. Only the link has this color. The rest of the sentence is dark.
        let sentence = NSMutableAttributedString(
            string: "Read our privacy policy first.",
            attributes: [.font: UIFont.systemFont(ofSize: 17, weight: .regular), .foregroundColor: UIColor(hex: "#3D3D3D")]
        )
        sentence.addAttribute(.link, value: "https://example.com/privacy", range: NSRange(location: 9, length: 14))
        let policy = UITextView().srcLine()
        policy.isScrollEnabled = false
        policy.isEditable = false
        policy.backgroundColor = UIColor(hex: "#FFFFFF")
        policy.attributedText = sentence
        policy.linkTextAttributes = [
            .foregroundColor: UIColor(hex: "#888888"),
            .underlineStyle: NSUnderlineStyle.single.rawValue
        ]
        policy.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 22. Expect no result. A link on its own, in large text.
        let trackOrder = UIButton(type: .custom).srcLine()
        trackOrder.setTitle("Track your order", for: .normal)
        trackOrder.setTitleColor(UIColor(hex: "#888888"), for: .normal)
        trackOrder.titleLabel?.font = .systemFont(ofSize: 20, weight: .bold)
        trackOrder.backgroundColor = UIColor(hex: "#FFFFFF")
        trackOrder.accessibilityTraits = .link

        // 23. Expect BB40018. Only the last word has this color. A checker that reads the
        // color of the first letter judges the wrong one.
        let trialText = NSMutableAttributedString(
            string: "Your trial ends tomorrow",
            attributes: [.font: UIFont.systemFont(ofSize: 17, weight: .regular), .foregroundColor: UIColor(hex: "#3D3D3D")]
        )
        trialText.addAttribute(.foregroundColor, value: UIColor(hex: "#888888"), range: NSRange(location: 16, length: 8))
        let trial = UILabel().srcLine()
        trial.attributedText = trialText

        // 24. Expect no result. The same in large text.
        let totalText = NSMutableAttributedString(
            string: "Total 42 dollars",
            attributes: [.font: UIFont.systemFont(ofSize: 24, weight: .regular), .foregroundColor: UIColor(hex: "#3D3D3D")]
        )
        totalText.addAttribute(.foregroundColor, value: UIColor(hex: "#888888"), range: NSRange(location: 6, length: 10))
        let total = UILabel().srcLine()
        total.attributedText = totalText

        // 25. Expect BB40018. The newer way to make a button. The colors are in its configuration.
        var payStyle = UIButton.Configuration.filled()
        payStyle.attributedTitle = AttributedString(
            "Pay now",
            attributes: AttributeContainer([.font: UIFont.systemFont(ofSize: 17, weight: .regular)])
        )
        payStyle.baseForegroundColor = UIColor(hex: "#FFFFFF")
        payStyle.baseBackgroundColor = UIColor(hex: "#2F80ED")
        let pay = UIButton(configuration: payStyle).srcLine()

        // 26. Expect no result. The same button with a large title.
        var checkoutStyle = UIButton.Configuration.filled()
        checkoutStyle.attributedTitle = AttributedString(
            "Check out",
            attributes: AttributeContainer([.font: UIFont.systemFont(ofSize: 20, weight: .bold)])
        )
        checkoutStyle.baseForegroundColor = UIColor(hex: "#FFFFFF")
        checkoutStyle.baseBackgroundColor = UIColor(hex: "#2F80ED")
        let checkout = UIButton(configuration: checkoutStyle).srcLine()

        // 27. Expect BB40018. A button that opens a menu.
        let sort = UIButton(type: .custom).srcLine()
        sort.setTitle("Sort by date", for: .normal)
        sort.setTitleColor(UIColor(hex: "#888888"), for: .normal)
        sort.titleLabel?.font = .systemFont(ofSize: 17, weight: .regular)
        sort.backgroundColor = UIColor(hex: "#FFFFFF")
        sort.menu = UIMenu(children: [
            UIAction(title: "Newest first") { _ in },
            UIAction(title: "Oldest first") { _ in }
        ])
        sort.showsMenuAsPrimaryAction = true

        // 28. Expect BB40018. The titles of a segmented control, on a white track.
        let period = UISegmentedControl(items: ["Day", "Week"]).srcLine()
        let periodText: [NSAttributedString.Key: Any] = [
            .foregroundColor: UIColor(hex: "#888888"),
            .font: UIFont.systemFont(ofSize: 13, weight: .regular)
        ]
        period.setTitleTextAttributes(periodText, for: .normal)
        period.setTitleTextAttributes(periodText, for: .selected)
        period.setBackgroundImage(UIImage(), for: .normal, barMetrics: .default)
        period.backgroundColor = UIColor(hex: "#FFFFFF")
        period.selectedSegmentIndex = 0
        period.heightAnchor.constraint(equalToConstant: 36).isActive = true
        period.widthAnchor.constraint(equalToConstant: 200).isActive = true

        // 29. Expect no result. The rows of a picker wheel. iOS draws them at about 23pt, with a
        // gray band behind the chosen one.
        let countryLabel = label(
            "Country",
            font: .systemFont(ofSize: 13, weight: .regular),
            color: "#3D3D3D"
        )
        let country = UIPickerView().srcLine()
        country.dataSource = self
        country.delegate = self
        country.accessibilityLabel = "Country"
        country.backgroundColor = UIColor(hex: "#FFFFFF")
        country.heightAnchor.constraint(equalToConstant: 120).isActive = true
        country.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 30. Expect BB40018. The titles of a tab bar.
        let tabStyle = UITabBarAppearance()
        tabStyle.configureWithOpaqueBackground()
        tabStyle.backgroundColor = UIColor(hex: "#FFFFFF")
        for item in [tabStyle.stackedLayoutAppearance, tabStyle.inlineLayoutAppearance, tabStyle.compactInlineLayoutAppearance] {
            item.normal.titleTextAttributes = [.foregroundColor: UIColor(hex: "#888888")]
            item.selected.titleTextAttributes = [.foregroundColor: UIColor(hex: "#888888")]
        }
        let tabs = UITabBar().srcLine()
        tabs.items = [
            UITabBarItem(title: "Home", image: UIImage(systemName: "house"), tag: 0),
            UITabBarItem(title: "Orders", image: UIImage(systemName: "bag"), tag: 1)
        ]
        tabs.selectedItem = tabs.items?.first
        tabs.standardAppearance = tabStyle
        tabs.scrollEdgeAppearance = tabStyle
        tabs.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 31. Expect BB40018. The title of a navigation bar.
        let barStyle = UINavigationBarAppearance()
        barStyle.configureWithOpaqueBackground()
        barStyle.backgroundColor = UIColor(hex: "#FFFFFF")
        barStyle.titleTextAttributes = [
            .foregroundColor: UIColor(hex: "#888888"),
            .font: UIFont.systemFont(ofSize: 17, weight: .regular)
        ]
        let bar = UINavigationBar().srcLine()
        bar.standardAppearance = barStyle
        bar.scrollEdgeAppearance = barStyle
        bar.items = [UINavigationItem(title: "Account")]
        bar.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 32. Expect BB40018. A text button in a toolbar.
        let archive = UIBarButtonItem(title: "Archive", style: .plain, target: nil, action: nil)
        for state in [UIControl.State.normal, .highlighted] {
            archive.setTitleTextAttributes([
                .foregroundColor: UIColor(hex: "#888888"),
                .font: UIFont.systemFont(ofSize: 17, weight: .regular)
            ], for: state)
        }
        let toolbarStyle = UIToolbarAppearance()
        toolbarStyle.configureWithOpaqueBackground()
        toolbarStyle.backgroundColor = UIColor(hex: "#FFFFFF")
        let toolbar = UIToolbar(frame: CGRect(x: 0, y: 0, width: 300, height: 44)).srcLine()
        toolbar.standardAppearance = toolbarStyle
        toolbar.scrollEdgeAppearance = toolbarStyle
        toolbar.items = [archive]
        toolbar.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 33 and 34. A row of a table and the header above it. Their colors are in the
        // table's methods below.
        let table = UITableView(frame: .zero, style: .plain).srcLine()
        table.dataSource = self
        table.delegate = self
        table.isScrollEnabled = false
        table.backgroundColor = UIColor(hex: "#FFFFFF")
        table.heightAnchor.constraint(equalToConstant: 110).isActive = true
        table.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 35. Expect no result. The large title of a navigation bar.
        let largeBarStyle = UINavigationBarAppearance()
        largeBarStyle.configureWithOpaqueBackground()
        largeBarStyle.backgroundColor = UIColor(hex: "#FFFFFF")
        largeBarStyle.largeTitleTextAttributes = [
            .foregroundColor: UIColor(hex: "#888888"),
            .font: UIFont.systemFont(ofSize: 34, weight: .bold)
        ]
        let largeBar = UINavigationBar().srcLine()
        largeBar.prefersLargeTitles = true
        largeBar.standardAppearance = largeBarStyle
        largeBar.scrollEdgeAppearance = largeBarStyle
        let largeItem = UINavigationItem(title: "Wish list")
        largeItem.largeTitleDisplayMode = .always
        largeBar.items = [largeItem]
        largeBar.heightAnchor.constraint(equalToConstant: 110).isActive = true
        largeBar.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 36. Expect BB40018. The second line of a button. Its title is dark.
        var expressStyle = UIButton.Configuration.plain()
        expressStyle.attributedTitle = AttributedString(
            "Express delivery",
            attributes: AttributeContainer([
                .font: UIFont.systemFont(ofSize: 17, weight: .regular),
                .foregroundColor: UIColor(hex: "#3D3D3D")
            ])
        )
        expressStyle.attributedSubtitle = AttributedString(
            "Arrives tomorrow",
            attributes: AttributeContainer([
                .font: UIFont.systemFont(ofSize: 15, weight: .regular),
                .foregroundColor: UIColor(hex: "#888888")
            ])
        )
        expressStyle.background.backgroundColor = UIColor(hex: "#FFFFFF")
        let express = UIButton(configuration: expressStyle).srcLine()

        // 37. Expect BB40018. The badge on a tab.
        let badgeStyle = UITabBarAppearance()
        badgeStyle.configureWithOpaqueBackground()
        badgeStyle.backgroundColor = UIColor(hex: "#FFFFFF")
        for item in [badgeStyle.stackedLayoutAppearance, badgeStyle.inlineLayoutAppearance, badgeStyle.compactInlineLayoutAppearance] {
            item.normal.badgeBackgroundColor = UIColor(hex: "#2F80ED")
            item.selected.badgeBackgroundColor = UIColor(hex: "#2F80ED")
            for state in [item.normal, item.selected] {
                state.badgeTextAttributes = [
                    .foregroundColor: UIColor(hex: "#FFFFFF"),
                    .font: UIFont.systemFont(ofSize: 13, weight: .regular)
                ]
            }
            item.normal.titleTextAttributes = [.foregroundColor: UIColor(hex: "#1C1C1E")]
            item.selected.titleTextAttributes = [.foregroundColor: UIColor(hex: "#1C1C1E")]
        }
        let badgeTabs = UITabBar().srcLine()
        badgeTabs.items = [
            UITabBarItem(title: "Offers", image: UIImage(systemName: "tag"), tag: 0),
            UITabBarItem(title: "Profile", image: UIImage(systemName: "person"), tag: 1)
        ]
        badgeTabs.items?.first?.badgeValue = "New"
        badgeTabs.selectedItem = badgeTabs.items?.last
        badgeTabs.standardAppearance = badgeStyle
        badgeTabs.scrollEdgeAppearance = badgeStyle
        badgeTabs.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 38. Expect BB40018. The hint of an empty search bar.
        let emptySearch = UISearchBar().srcLine()
        emptySearch.searchBarStyle = .minimal
        emptySearch.searchTextField.font = .systemFont(ofSize: 17, weight: .regular)
        emptySearch.searchTextField.backgroundColor = UIColor(hex: "#FFFFFF")
        emptySearch.searchTextField.attributedPlaceholder = NSAttributedString(
            string: "Search orders",
            attributes: [.foregroundColor: UIColor(hex: "#888888")]
        )
        emptySearch.searchTextField.accessibilityLabel = "Search orders"
        emptySearch.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 39. Expect BB40018. The scope buttons below a search bar.
        let scopedSearch = UISearchBar().srcLine()
        scopedSearch.searchBarStyle = .minimal
        scopedSearch.searchTextField.textColor = UIColor(hex: "#3D3D3D")
        scopedSearch.searchTextField.backgroundColor = UIColor(hex: "#FFFFFF")
        scopedSearch.text = "Tea"
        scopedSearch.searchTextField.accessibilityLabel = "Search by group"
        scopedSearch.scopeButtonTitles = ["Products", "Stores"]
        scopedSearch.showsScopeBar = true
        for state in [UIControl.State.normal, .selected] {
            scopedSearch.setScopeBarButtonTitleTextAttributes([
                .foregroundColor: UIColor(hex: "#888888"),
                .font: UIFont.systemFont(ofSize: 13, weight: .regular)
            ], for: state)
        }
        scopedSearch.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // The collection for row 40. The color of its cell is in the collection's methods below.
        var listStyle = UICollectionLayoutListConfiguration(appearance: .plain)
        listStyle.backgroundColor = UIColor(hex: "#FFFFFF")
        let collection = UICollectionView(
            frame: .zero,
            collectionViewLayout: UICollectionViewCompositionalLayout.list(using: listStyle)
        ).srcLine()
        collection.register(UICollectionViewListCell.self, forCellWithReuseIdentifier: "cell")
        collection.dataSource = self
        collection.isScrollEnabled = false
        collection.backgroundColor = UIColor(hex: "#FFFFFF")
        collection.heightAnchor.constraint(equalToConstant: 60).isActive = true
        collection.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 41. Expect BB40018. The message of an empty screen. Its title is dark.
        var emptyStyle = UIContentUnavailableConfiguration.empty()
        emptyStyle.text = "No reviews yet"
        emptyStyle.textProperties.font = .systemFont(ofSize: 20, weight: .bold)
        emptyStyle.textProperties.color = UIColor(hex: "#3D3D3D")
        emptyStyle.secondaryText = "Your reviews appear here"
        emptyStyle.secondaryTextProperties.font = .systemFont(ofSize: 15, weight: .regular)
        emptyStyle.secondaryTextProperties.color = UIColor(hex: "#888888")
        emptyStyle.background.backgroundColor = UIColor(hex: "#FFFFFF")
        let emptyState = UIContentUnavailableView(configuration: emptyStyle).srcLine()
        emptyState.heightAnchor.constraint(equalToConstant: 110).isActive = true
        emptyState.widthAnchor.constraint(equalToConstant: 300).isActive = true

        return [
            row("15. Text box 17pt, 3.54:1. Expect BB40018", labeled(notesLabel, notes)),
            row("16. Text box 24pt, 3.54:1. Expect no result", labeled(largeNotesLabel, largeNotes)),
            row("17. Text field 24pt, 3.54:1. Expect no result", labeled(postalCodeLabel, postalCode)),
            row("18. Placeholder 17pt, 3.54:1. Expect BB40018", labeled(cityLabel, city)),
            row("19. Password hint 17pt, 3.54:1. Expect BB40018", labeled(passwordLabel, password)),
            row("20. Search text 17pt, 3.54:1. Expect BB40018", search),
            row("21. Link in text 17pt, 3.54:1. Expect BB40018", policy),
            row("22. Link 20pt bold, 3.54:1. Expect no result", trackOrder),
            row("23. Colored word 17pt, 3.54:1. Expect BB40018", trial),
            row("24. Colored word 24pt, 3.54:1. Expect no result", total),
            row("25. Filled button 17pt, 3.87:1. Expect BB40018", pay),
            row("26. Filled button 20pt bold, 3.87:1. Expect no result", checkout),
            row("27. Menu button 17pt, 3.54:1. Expect BB40018", sort),
            row("28. Segments 13pt, 3.54:1. Expect BB40018", period),
            row("29. Picker wheel 23pt, 3.85:1. Expect no result", labeled(countryLabel, country)),
            row("30. Tab bar item, 2.90:1. Expect BB40018", tabs),
            row("31. Bar title 17pt, 3.54:1. Expect BB40018", bar),
            row("32. Toolbar button 17pt, 2.13:1. Expect BB40018", toolbar),
            row("33. List row 17pt, 3.54:1. Expect BB40018. 34. List header 20pt bold, 3.54:1. Expect no result", table),
            row("35. Large bar title 34pt bold, 3.54:1. Expect no result", largeBar),
            row("36. Button subtitle 15pt, 3.54:1. Expect BB40018", express),
            row("37. Tab badge 13pt, 3.87:1. Expect BB40018", badgeTabs),
            row("38. Search hint 17pt, 3.54:1. Expect BB40018", emptySearch),
            row("39. Search scopes 13pt, 2.77:1. Expect BB40018", scopedSearch),
            row("40. Collection cell 17pt, 3.54:1. Expect BB40018", collection),
            row("41. Empty state 15pt, 3.54:1. Expect BB40018", emptyState)
        ]
    }

    /// A visible label above its field.
    private func labeled(_ label: UILabel, _ field: UIView) -> UIStackView {
        let stack = UIStackView(arrangedSubviews: [label, field])
        stack.axis = .vertical
        stack.spacing = 4
        stack.alignment = .leading
        return stack
    }

    // MARK: - BB40008 and BB40009: checks by a person

    private func manualCheckTextRows() -> [UIView] {
        // 42. Expect BB40008. Fine in light mode. In dark mode the background turns dark and the
        // text doesn't.
        let shipped = UILabel().srcLine()
        shipped.text = "Your order has shipped"
        shipped.font = .systemFont(ofSize: 17, weight: .regular)
        shipped.textColor = UIColor(hex: "#595959")
        shipped.backgroundColor = .secondarySystemBackground

        // 43. Expect BB40009. The same in large text.
        let offers = UILabel().srcLine()
        offers.text = "Weekend offers"
        offers.font = .systemFont(ofSize: 24, weight: .regular)
        offers.textColor = UIColor(hex: "#595959")
        offers.backgroundColor = .secondarySystemBackground

        // 44. Expect BB40009. 14pt bold is the smallest size that counts as large text.
        let arrivals = UILabel().srcLine()
        arrivals.text = "New arrivals"
        arrivals.font = .systemFont(ofSize: 14, weight: .bold)
        arrivals.textColor = UIColor(hex: "#595959")
        arrivals.backgroundColor = .secondarySystemBackground

        // 45. Expect BB40008. One point smaller, so this is standard text.
        let ending = UILabel().srcLine()
        ending.text = "Ends on Sunday"
        ending.font = .systemFont(ofSize: 13, weight: .bold)
        ending.textColor = UIColor(hex: "#595959")
        ending.backgroundColor = .secondarySystemBackground

        // 46. Expect BB40009. 18pt regular is large text.
        let returns = UILabel().srcLine()
        returns.text = "Free returns"
        returns.font = .systemFont(ofSize: 18, weight: .regular)
        returns.textColor = UIColor(hex: "#595959")
        returns.backgroundColor = .secondarySystemBackground

        // 47. Expect BB40008. This system color is dark enough in light mode, but not in dark
        // mode.
        let member = UILabel().srcLine()
        member.text = "Member since May"
        member.font = .systemFont(ofSize: 17, weight: .regular)
        member.textColor = .systemIndigo
        member.backgroundColor = UIColor(hex: "#FFFFFF")

        // 48. Expect BB40008. Bright enough, until someone turns on Increase Contrast. Then iOS
        // makes this color darker.
        let points = UILabel().srcLine()
        points.text = "You have 40 points"
        points.font = .systemFont(ofSize: 17, weight: .regular)
        points.textColor = .systemGray
        points.backgroundColor = .black

        // 49. Expect BB40008. The app chooses the color while it runs. Both choices are dark
        // enough in light mode.
        let payment = UILabel().srcLine()
        payment.text = "Payment is late"
        payment.font = .systemFont(ofSize: 17, weight: .regular)
        payment.textColor = daysLate > 0 ? .systemIndigo : .label
        payment.backgroundColor = UIColor(hex: "#FFFFFF")

        // 50. Expect no result. BB40010 covers standard text over an image.
        let beach = UIImageView(image: photo).srcLine()
        let trips = UILabel().srcLine()
        trips.text = "Find your next trip"
        trips.font = .systemFont(ofSize: 17, weight: .regular)
        trips.textColor = UIColor(hex: "#FFFFFF")
        trips.translatesAutoresizingMaskIntoConstraints = false
        beach.addSubview(trips)
        trips.centerXAnchor.constraint(equalTo: beach.centerXAnchor).isActive = true
        trips.centerYAnchor.constraint(equalTo: beach.centerYAnchor).isActive = true

        // 51. Expect no result. BB40014 covers large text over an image.
        let harbor = UIImageView(image: photo).srcLine()
        let cruises = UILabel().srcLine()
        cruises.text = "New cruises"
        cruises.font = .systemFont(ofSize: 24, weight: .regular)
        cruises.textColor = UIColor(hex: "#FFFFFF")
        cruises.translatesAutoresizingMaskIntoConstraints = false
        harbor.addSubview(cruises)
        cruises.centerXAnchor.constraint(equalTo: harbor.centerXAnchor).isActive = true
        cruises.centerYAnchor.constraint(equalTo: harbor.centerYAnchor).isActive = true

        // 52. Expect no result. BB40011 covers standard text with opacity.
        let tip = UILabel().srcLine()
        tip.text = "Tip of the day"
        tip.font = .systemFont(ofSize: 17, weight: .regular)
        tip.textColor = UIColor(hex: "#1C1C1E")
        tip.backgroundColor = UIColor.systemYellow.withAlphaComponent(0.3)

        // 53. Expect no result. BB40016 covers large text with opacity.
        let news = UILabel().srcLine()
        news.text = "Latest news"
        news.font = .systemFont(ofSize: 24, weight: .regular)
        news.textColor = UIColor(hex: "#1C1C1E")
        news.backgroundColor = UIColor.systemYellow.withAlphaComponent(0.3)

        // 54. Expect BB40008. The body style is standard text at the default text size.
        let hours = UILabel().srcLine()
        hours.text = "See store hours"
        hours.font = .preferredFont(forTextStyle: .body)
        hours.textColor = UIColor(hex: "#595959")
        hours.backgroundColor = .secondarySystemBackground

        return [
            checkRow("42. Text 17pt. Expect BB40008", shipped),
            checkRow("43. Text 24pt. Expect BB40009", offers),
            checkRow("44. Text 14pt bold. Expect BB40009", arrivals),
            checkRow("45. Text 13pt bold. Expect BB40008", ending),
            checkRow("46. Text 18pt. Expect BB40009", returns),
            checkRow("47. System color 17pt. Expect BB40008", member),
            checkRow("48. System color on black 17pt. Expect BB40008", points),
            checkRow("49. Status color 17pt. Expect BB40008", payment),
            checkRow("50. Text over an image 17pt. Expect no result", beach),
            checkRow("51. Text over an image 24pt. Expect no result", harbor),
            checkRow("52. See-through background 17pt. Expect no result", tip),
            checkRow("53. See-through background 24pt. Expect no result", news),
            checkRow("54. Body style 17pt. Expect BB40008", hours)
        ]
    }

    // MARK: - BB40008 and BB40009: the other components that show text

    /// Not here, because UIKit has no setting for the color: the text of a date picker, an
    /// alert, and a context menu.
    private func manualCheckComponentRows() -> [UIView] {
        // 55. Expect BB40008. A text box with several lines.
        let giftLabel = fieldLabel("Gift message")
        let gift = UITextView().srcLine()
        gift.isScrollEnabled = false
        gift.font = .systemFont(ofSize: 17, weight: .regular)
        gift.textColor = UIColor(hex: "#595959")
        gift.backgroundColor = .secondarySystemBackground
        gift.text = "Happy birthday to you both"
        gift.accessibilityLabel = "Gift message"
        gift.layer.borderColor = UIColor.label.cgColor
        gift.layer.borderWidth = 1
        gift.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 56. Expect BB40009. The same text box with large text.
        let greetingLabel = fieldLabel("Card greeting")
        let greeting = UITextView().srcLine()
        greeting.isScrollEnabled = false
        greeting.font = .systemFont(ofSize: 24, weight: .regular)
        greeting.textColor = UIColor(hex: "#595959")
        greeting.backgroundColor = .secondarySystemBackground
        greeting.text = "See you very soon"
        greeting.accessibilityLabel = "Card greeting"
        greeting.layer.borderColor = UIColor.label.cgColor
        greeting.layer.borderWidth = 1
        greeting.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 57. Expect BB40009. Large text that the user typed.
        let phoneLabel = fieldLabel("Phone number")
        let phone = UITextField().srcLine()
        phone.borderStyle = .roundedRect
        phone.font = .systemFont(ofSize: 24, weight: .regular)
        phone.textColor = UIColor(hex: "#595959")
        phone.backgroundColor = .secondarySystemBackground
        phone.text = "555 0100"
        phone.textContentType = .telephoneNumber
        phone.accessibilityLabel = "Phone number"
        phone.widthAnchor.constraint(equalToConstant: 260).isActive = true

        // 58. Expect BB40008. A placeholder is real text and is not exempt.
        let companyLabel = fieldLabel("Company")
        let company = UITextField().srcLine()
        company.borderStyle = .roundedRect
        company.font = .systemFont(ofSize: 17, weight: .regular)
        company.textColor = .label
        company.backgroundColor = .secondarySystemBackground
        company.attributedPlaceholder = NSAttributedString(
            string: "Company name",
            attributes: [.foregroundColor: UIColor(hex: "#595959")]
        )
        company.textContentType = .organizationName
        company.accessibilityLabel = "Company"
        company.widthAnchor.constraint(equalToConstant: 260).isActive = true

        // 59. Expect BB40008. The hint of a password field.
        let repeatLabel = fieldLabel("Repeat password")
        let repeatPassword = UITextField().srcLine()
        repeatPassword.borderStyle = .roundedRect
        repeatPassword.isSecureTextEntry = true
        repeatPassword.font = .systemFont(ofSize: 17, weight: .regular)
        repeatPassword.textColor = .label
        repeatPassword.backgroundColor = .secondarySystemBackground
        repeatPassword.attributedPlaceholder = NSAttributedString(
            string: "Same password again",
            attributes: [.foregroundColor: UIColor(hex: "#595959")]
        )
        repeatPassword.textContentType = .newPassword
        repeatPassword.accessibilityLabel = "Repeat password"
        repeatPassword.widthAnchor.constraint(equalToConstant: 260).isActive = true

        // 60. Expect BB40008. The search text. The bar's own field draws it.
        let storeSearch = UISearchBar().srcLine()
        storeSearch.searchBarStyle = .minimal
        storeSearch.searchTextField.font = .systemFont(ofSize: 17, weight: .regular)
        storeSearch.searchTextField.textColor = UIColor(hex: "#595959")
        storeSearch.searchTextField.backgroundColor = .secondarySystemBackground
        storeSearch.text = "Flower shops"
        storeSearch.searchTextField.accessibilityLabel = "Search stores"
        storeSearch.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 61. Expect BB40008. Only the link has this color. The rest of the sentence is dark.
        let returnsText = NSMutableAttributedString(
            string: "Read the returns policy first.",
            attributes: [.font: UIFont.systemFont(ofSize: 17, weight: .regular), .foregroundColor: UIColor.label]
        )
        returnsText.addAttribute(.link, value: "https://example.com/returns", range: NSRange(location: 9, length: 14))
        let returnsPolicy = UITextView().srcLine()
        returnsPolicy.isScrollEnabled = false
        returnsPolicy.isEditable = false
        returnsPolicy.backgroundColor = .secondarySystemBackground
        returnsPolicy.attributedText = returnsText
        returnsPolicy.linkTextAttributes = [
            .foregroundColor: UIColor(hex: "#595959"),
            .underlineStyle: NSUnderlineStyle.single.rawValue
        ]
        returnsPolicy.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 62. Expect BB40009. A link on its own, in large text.
        let changeOrder = UIButton(type: .custom).srcLine()
        changeOrder.setTitle("Change your order", for: .normal)
        changeOrder.setTitleColor(UIColor(hex: "#595959"), for: .normal)
        changeOrder.titleLabel?.font = .systemFont(ofSize: 20, weight: .bold)
        changeOrder.backgroundColor = .secondarySystemBackground
        changeOrder.accessibilityTraits = .link

        // 63. Expect BB40008. Only the last word has this color. A checker that reads the
        // color of the first letter judges the wrong one.
        let offerText = NSMutableAttributedString(
            string: "Your offer ends Thursday",
            attributes: [.font: UIFont.systemFont(ofSize: 17, weight: .regular), .foregroundColor: UIColor.label]
        )
        offerText.addAttribute(.foregroundColor, value: UIColor(hex: "#595959"), range: NSRange(location: 16, length: 8))
        let offerEnds = UILabel().srcLine()
        offerEnds.attributedText = offerText
        offerEnds.backgroundColor = .secondarySystemBackground

        // 64. Expect BB40009. The same in large text.
        let savingText = NSMutableAttributedString(
            string: "Save 15 dollars",
            attributes: [.font: UIFont.systemFont(ofSize: 24, weight: .regular), .foregroundColor: UIColor.label]
        )
        savingText.addAttribute(.foregroundColor, value: UIColor(hex: "#595959"), range: NSRange(location: 5, length: 10))
        let saving = UILabel().srcLine()
        saving.attributedText = savingText
        saving.backgroundColor = .secondarySystemBackground

        // 65. Expect BB40008. The newer way to make a button. The colors are in its configuration.
        var bookStyle = UIButton.Configuration.filled()
        bookStyle.attributedTitle = AttributedString(
            "Book now",
            attributes: AttributeContainer([.font: UIFont.systemFont(ofSize: 17, weight: .regular)])
        )
        bookStyle.baseForegroundColor = UIColor(hex: "#FFFFFF")
        bookStyle.baseBackgroundColor = .systemIndigo
        let book = UIButton(configuration: bookStyle).srcLine()

        // 66. Expect BB40009. The same button with a large title.
        var joinStyle = UIButton.Configuration.filled()
        joinStyle.attributedTitle = AttributedString(
            "Join today",
            attributes: AttributeContainer([.font: UIFont.systemFont(ofSize: 20, weight: .bold)])
        )
        joinStyle.baseForegroundColor = UIColor(hex: "#FFFFFF")
        joinStyle.baseBackgroundColor = .systemIndigo
        let join = UIButton(configuration: joinStyle).srcLine()

        // 67. Expect BB40008. A button that opens a menu.
        let sortByPrice = UIButton(type: .custom).srcLine()
        sortByPrice.setTitle("Sort by price", for: .normal)
        sortByPrice.setTitleColor(UIColor(hex: "#595959"), for: .normal)
        sortByPrice.titleLabel?.font = .systemFont(ofSize: 17, weight: .regular)
        sortByPrice.backgroundColor = .secondarySystemBackground
        sortByPrice.menu = UIMenu(children: [
            UIAction(title: "Lowest first") { _ in },
            UIAction(title: "Highest first") { _ in }
        ])
        sortByPrice.showsMenuAsPrimaryAction = true

        // 68. Expect BB40008. The titles of a segmented control, on a plain track.
        let billing = UISegmentedControl(items: ["Month", "Year"]).srcLine()
        let billingText: [NSAttributedString.Key: Any] = [
            .foregroundColor: UIColor(hex: "#595959"),
            .font: UIFont.systemFont(ofSize: 13, weight: .regular)
        ]
        billing.setTitleTextAttributes(billingText, for: .normal)
        billing.setTitleTextAttributes(billingText, for: .selected)
        billing.setBackgroundImage(UIImage(), for: .normal, barMetrics: .default)
        billing.backgroundColor = .secondarySystemBackground
        billing.selectedSegmentIndex = 0
        billing.heightAnchor.constraint(equalToConstant: 36).isActive = true
        billing.widthAnchor.constraint(equalToConstant: 200).isActive = true

        // 69. Expect BB40009. The rows of a picker wheel. iOS draws them at about 23pt, with a
        // gray band behind the chosen one.
        let languageLabel = fieldLabel("Language")
        let language = UIPickerView().srcLine()
        language.dataSource = manualCheckSource
        language.delegate = manualCheckSource
        language.accessibilityLabel = "Language"
        language.backgroundColor = .secondarySystemBackground
        language.heightAnchor.constraint(equalToConstant: 120).isActive = true
        language.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 70. Expect BB40008. The titles of a tab bar.
        let feedTabStyle = UITabBarAppearance()
        feedTabStyle.configureWithOpaqueBackground()
        feedTabStyle.backgroundColor = .secondarySystemBackground
        for item in [feedTabStyle.stackedLayoutAppearance, feedTabStyle.inlineLayoutAppearance, feedTabStyle.compactInlineLayoutAppearance] {
            item.normal.titleTextAttributes = [.foregroundColor: UIColor(hex: "#1C1C1E")]
            item.selected.titleTextAttributes = [.foregroundColor: UIColor(hex: "#1C1C1E")]
        }
        let feedTabs = UITabBar().srcLine()
        feedTabs.items = [
            UITabBarItem(title: "Feed", image: UIImage(systemName: "newspaper"), tag: 0),
            UITabBarItem(title: "Alerts", image: UIImage(systemName: "bell"), tag: 1)
        ]
        feedTabs.selectedItem = feedTabs.items?.first
        feedTabs.standardAppearance = feedTabStyle
        feedTabs.scrollEdgeAppearance = feedTabStyle
        feedTabs.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 71. Expect BB40008. The title of a navigation bar.
        let messagesBarStyle = UINavigationBarAppearance()
        messagesBarStyle.configureWithOpaqueBackground()
        messagesBarStyle.backgroundColor = .secondarySystemBackground
        messagesBarStyle.titleTextAttributes = [
            .foregroundColor: UIColor(hex: "#595959"),
            .font: UIFont.systemFont(ofSize: 17, weight: .regular)
        ]
        let messagesBar = UINavigationBar().srcLine()
        messagesBar.standardAppearance = messagesBarStyle
        messagesBar.scrollEdgeAppearance = messagesBarStyle
        messagesBar.items = [UINavigationItem(title: "Messages")]
        messagesBar.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 72. Expect BB40008. A text button in a toolbar.
        let edit = UIBarButtonItem(title: "Edit", style: .plain, target: nil, action: nil)
        for state in [UIControl.State.normal, .highlighted] {
            edit.setTitleTextAttributes([
                .foregroundColor: UIColor(hex: "#1C1C1E"),
                .font: UIFont.systemFont(ofSize: 17, weight: .regular)
            ], for: state)
        }
        let editToolbarStyle = UIToolbarAppearance()
        editToolbarStyle.configureWithOpaqueBackground()
        editToolbarStyle.backgroundColor = .secondarySystemBackground
        let editToolbar = UIToolbar(frame: CGRect(x: 0, y: 0, width: 300, height: 44)).srcLine()
        editToolbar.standardAppearance = editToolbarStyle
        editToolbar.scrollEdgeAppearance = editToolbarStyle
        editToolbar.items = [edit]
        editToolbar.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 73 and 74. A row of a table and the header above it. Their colors are in the
        // table's methods below.
        let trips = UITableView(frame: .zero, style: .plain).srcLine()
        trips.dataSource = manualCheckSource
        trips.delegate = manualCheckSource
        trips.isScrollEnabled = false
        trips.backgroundColor = .secondarySystemBackground
        trips.heightAnchor.constraint(equalToConstant: 110).isActive = true
        trips.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 75. Expect BB40009. The large title of a navigation bar.
        let albumsBarStyle = UINavigationBarAppearance()
        albumsBarStyle.configureWithOpaqueBackground()
        albumsBarStyle.backgroundColor = .secondarySystemBackground
        albumsBarStyle.largeTitleTextAttributes = [
            .foregroundColor: UIColor(hex: "#595959"),
            .font: UIFont.systemFont(ofSize: 34, weight: .bold)
        ]
        let albumsBar = UINavigationBar().srcLine()
        albumsBar.prefersLargeTitles = true
        albumsBar.standardAppearance = albumsBarStyle
        albumsBar.scrollEdgeAppearance = albumsBarStyle
        let albumsItem = UINavigationItem(title: "My albums")
        albumsItem.largeTitleDisplayMode = .always
        albumsBar.items = [albumsItem]
        albumsBar.heightAnchor.constraint(equalToConstant: 110).isActive = true
        albumsBar.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 76. Expect BB40008. The second line of a button. Its title is dark.
        var standardStyle = UIButton.Configuration.plain()
        standardStyle.attributedTitle = AttributedString(
            "Standard shipping",
            attributes: AttributeContainer([
                .font: UIFont.systemFont(ofSize: 17, weight: .regular),
                .foregroundColor: UIColor.label
            ])
        )
        standardStyle.attributedSubtitle = AttributedString(
            "Arrives on Friday",
            attributes: AttributeContainer([
                .font: UIFont.systemFont(ofSize: 15, weight: .regular),
                .foregroundColor: UIColor(hex: "#595959")
            ])
        )
        standardStyle.background.backgroundColor = .secondarySystemBackground
        let standard = UIButton(configuration: standardStyle).srcLine()

        // 77. Expect BB40008. The badge on a tab.
        let dealsTabStyle = UITabBarAppearance()
        dealsTabStyle.configureWithOpaqueBackground()
        dealsTabStyle.backgroundColor = .secondarySystemBackground
        for item in [dealsTabStyle.stackedLayoutAppearance, dealsTabStyle.inlineLayoutAppearance, dealsTabStyle.compactInlineLayoutAppearance] {
            item.normal.badgeBackgroundColor = .systemIndigo
            item.selected.badgeBackgroundColor = .systemIndigo
            for state in [item.normal, item.selected] {
                state.badgeTextAttributes = [
                    .foregroundColor: UIColor(hex: "#FFFFFF"),
                    .font: UIFont.systemFont(ofSize: 13, weight: .regular)
                ]
            }
            item.normal.titleTextAttributes = [.foregroundColor: UIColor.label]
            item.selected.titleTextAttributes = [.foregroundColor: UIColor.label]
        }
        let dealsTabs = UITabBar().srcLine()
        dealsTabs.items = [
            UITabBarItem(title: "Deals", image: UIImage(systemName: "percent"), tag: 0),
            UITabBarItem(title: "Settings", image: UIImage(systemName: "gearshape"), tag: 1)
        ]
        dealsTabs.items?.first?.badgeValue = "Sale"
        dealsTabs.selectedItem = dealsTabs.items?.last
        dealsTabs.standardAppearance = dealsTabStyle
        dealsTabs.scrollEdgeAppearance = dealsTabStyle
        dealsTabs.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 78. Expect BB40008. The hint of an empty search bar.
        let recipeSearch = UISearchBar().srcLine()
        recipeSearch.searchBarStyle = .minimal
        recipeSearch.searchTextField.font = .systemFont(ofSize: 17, weight: .regular)
        recipeSearch.searchTextField.backgroundColor = .secondarySystemBackground
        recipeSearch.searchTextField.attributedPlaceholder = NSAttributedString(
            string: "Search recipes",
            attributes: [.foregroundColor: UIColor(hex: "#595959")]
        )
        recipeSearch.searchTextField.accessibilityLabel = "Search recipes"
        recipeSearch.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 79. Expect BB40008. The scope buttons below a search bar.
        let drinkSearch = UISearchBar().srcLine()
        drinkSearch.searchBarStyle = .minimal
        drinkSearch.searchTextField.textColor = .label
        drinkSearch.searchTextField.backgroundColor = .secondarySystemBackground
        drinkSearch.text = "Coffee"
        drinkSearch.searchTextField.accessibilityLabel = "Search by type"
        drinkSearch.scopeButtonTitles = ["Drinks", "Snacks"]
        drinkSearch.showsScopeBar = true
        for state in [UIControl.State.normal, .selected] {
            drinkSearch.setScopeBarButtonTitleTextAttributes([
                .foregroundColor: UIColor(hex: "#595959"),
                .font: UIFont.systemFont(ofSize: 13, weight: .regular)
            ], for: state)
        }
        drinkSearch.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // The collection for row 80. The color of its cell is in the collection's methods below.
        var cardListStyle = UICollectionLayoutListConfiguration(appearance: .plain)
        cardListStyle.backgroundColor = .secondarySystemBackground
        let travelCards = UICollectionView(
            frame: .zero,
            collectionViewLayout: UICollectionViewCompositionalLayout.list(using: cardListStyle)
        ).srcLine()
        travelCards.register(UICollectionViewListCell.self, forCellWithReuseIdentifier: "cell")
        travelCards.dataSource = manualCheckSource
        travelCards.isScrollEnabled = false
        travelCards.backgroundColor = .secondarySystemBackground
        travelCards.heightAnchor.constraint(equalToConstant: 60).isActive = true
        travelCards.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 81. Expect BB40008. The message of an empty screen. Its title is dark.
        var noPhotosStyle = UIContentUnavailableConfiguration.empty()
        noPhotosStyle.text = "No photos yet"
        noPhotosStyle.textProperties.font = .systemFont(ofSize: 20, weight: .bold)
        noPhotosStyle.textProperties.color = .label
        noPhotosStyle.secondaryText = "Your photos appear here"
        noPhotosStyle.secondaryTextProperties.font = .systemFont(ofSize: 15, weight: .regular)
        noPhotosStyle.secondaryTextProperties.color = UIColor(hex: "#595959")
        noPhotosStyle.background.backgroundColor = .secondarySystemBackground
        let noPhotos = UIContentUnavailableView(configuration: noPhotosStyle).srcLine()
        noPhotos.heightAnchor.constraint(equalToConstant: 110).isActive = true
        noPhotos.widthAnchor.constraint(equalToConstant: 300).isActive = true

        return [
            checkRow("55. Text box 17pt. Expect BB40008", labeled(giftLabel, gift)),
            checkRow("56. Text box 24pt. Expect BB40009", labeled(greetingLabel, greeting)),
            checkRow("57. Text field 24pt. Expect BB40009", labeled(phoneLabel, phone)),
            checkRow("58. Placeholder 17pt. Expect BB40008", labeled(companyLabel, company)),
            checkRow("59. Password hint 17pt. Expect BB40008", labeled(repeatLabel, repeatPassword)),
            checkRow("60. Search text 17pt. Expect BB40008", storeSearch),
            checkRow("61. Link in text 17pt. Expect BB40008", returnsPolicy),
            checkRow("62. Link 20pt bold. Expect BB40009", changeOrder),
            checkRow("63. Colored word 17pt. Expect BB40008", offerEnds),
            checkRow("64. Colored word 24pt. Expect BB40009", saving),
            checkRow("65. Filled button 17pt. Expect BB40008", book),
            checkRow("66. Filled button 20pt bold. Expect BB40009", join),
            checkRow("67. Menu button 17pt. Expect BB40008", sortByPrice),
            checkRow("68. Segments 13pt. Expect BB40008", billing),
            checkRow("69. Picker wheel 23pt. Expect BB40009", labeled(languageLabel, language)),
            checkRow("70. Tab bar item. Expect BB40008", feedTabs),
            checkRow("71. Bar title 17pt. Expect BB40008", messagesBar),
            checkRow("72. Toolbar button 17pt. Expect BB40008", editToolbar),
            checkRow("73. List row 17pt. Expect BB40008. 74. List header 20pt bold. Expect BB40009", trips),
            checkRow("75. Large bar title 34pt bold. Expect BB40009", albumsBar),
            checkRow("76. Button subtitle 15pt. Expect BB40008", standard),
            checkRow("77. Tab badge 13pt. Expect BB40008", dealsTabs),
            checkRow("78. Search hint 17pt. Expect BB40008", recipeSearch),
            checkRow("79. Search scopes 13pt. Expect BB40008", drinkSearch),
            checkRow("80. Collection cell 17pt. Expect BB40008", travelCards),
            checkRow("81. Empty state 15pt. Expect BB40008", noPhotos)
        ]
    }

    // MARK: - BB40022 and BB40024: text that passes

    private func sizeTextRows() -> [UIView] {
        // 82. Expect BB40018. Standard text needs 4.5:1.
        let poolHours = UILabel().srcLine()
        poolHours.text = "The pool closes at ten"
        poolHours.font = .systemFont(ofSize: 17, weight: .regular)
        poolHours.textColor = UIColor(hex: "#888888")
        poolHours.backgroundColor = UIColor(hex: "#FFFFFF")

        // 83. Expect BB40022. From 18pt, text is large and needs only 3:1.
        let timetable = UILabel().srcLine()
        timetable.text = "Class timetable"
        timetable.font = .systemFont(ofSize: 18, weight: .regular)
        timetable.textColor = UIColor(hex: "#888888")
        timetable.backgroundColor = UIColor(hex: "#FFFFFF")

        // 84. Expect BB40018. Bold text is large from 14pt. This is one point smaller.
        let towels = UILabel().srcLine()
        towels.text = "Towels are free"
        towels.font = .systemFont(ofSize: 13, weight: .bold)
        towels.textColor = UIColor(hex: "#888888")
        towels.backgroundColor = UIColor(hex: "#FFFFFF")

        // 85. Expect BB40022. The smallest bold text that is large.
        let holidays = UILabel().srcLine()
        holidays.text = "Open on holidays"
        holidays.font = .systemFont(ofSize: 14, weight: .bold)
        holidays.textColor = UIColor(hex: "#888888")
        holidays.backgroundColor = UIColor(hex: "#FFFFFF")

        // 86. Expect BB40022. Heavy is bolder than bold, so 14pt is large text.
        let beginners = UILabel().srcLine()
        beginners.text = "Beginners are welcome"
        beginners.font = .systemFont(ofSize: 14, weight: .heavy)
        beginners.textColor = UIColor(hex: "#888888")
        beginners.backgroundColor = UIColor(hex: "#FFFFFF")

        // 87. Expect BB40018. The size comes from a text style.
        let mat = UILabel().srcLine()
        mat.text = "Bring your own mat"
        mat.font = .preferredFont(forTextStyle: .body)
        mat.textColor = UIColor(hex: "#888888")
        mat.backgroundColor = UIColor(hex: "#FFFFFF")

        // 88. Expect BB40022. The size comes from a text style.
        let winterCourse = UILabel().srcLine()
        winterCourse.text = "Winter course"
        winterCourse.font = .preferredFont(forTextStyle: .title1)
        winterCourse.textColor = UIColor(hex: "#888888")
        winterCourse.backgroundColor = UIColor(hex: "#FFFFFF")

        // 89. Expect BB40022. A font from its name and size.
        let swim = UILabel().srcLine()
        swim.text = "Swim with us"
        swim.font = UIFont(name: "Georgia", size: 18)
        swim.textColor = UIColor(hex: "#888888")
        swim.backgroundColor = UIColor(hex: "#FFFFFF")

        // 90. Expect BB40018. The background is darker than the text.
        let lightsOff = UILabel().srcLine()
        lightsOff.text = "Lights go off at eleven"
        lightsOff.font = .systemFont(ofSize: 17, weight: .regular)
        lightsOff.textColor = UIColor(hex: "#6C6C70")
        lightsOff.backgroundColor = UIColor(hex: "#1C1C1E")

        // 91. Expect BB40022. The background is darker than the text.
        let nightSession = UILabel().srcLine()
        nightSession.text = "Night session"
        nightSession.font = .systemFont(ofSize: 24, weight: .regular)
        nightSession.textColor = UIColor(hex: "#6C6C70")
        nightSession.backgroundColor = UIColor(hex: "#1C1C1E")

        return [
            row("82. Text 17pt. Expect BB40018", poolHours),
            row("83. Text 18pt. Expect BB40022", timetable),
            row("84. Text 13pt bold. Expect BB40018", towels),
            row("85. Text 14pt bold. Expect BB40022", holidays),
            row("86. Text 14pt heavy. Expect BB40022", beginners),
            row("87. Body style 17pt. Expect BB40018", mat),
            row("88. Title style 28pt. Expect BB40022", winterCourse),
            row("89. Custom font 18pt. Expect BB40022", swim),
            row("90. Light on dark 17pt. Expect BB40018", lightsOff),
            row("91. Light on dark 24pt. Expect BB40022", nightSession)
        ]
    }

    // MARK: - BB40022 and BB40024: the other components that show text

    private func sizeComponentRows() -> [UIView] {
        // 92. Expect BB40022. The hint of an empty field takes the size of the field.
        let firstNameLabel = fieldLabel("First name")
        let firstName = UITextField().srcLine()
        firstName.borderStyle = .roundedRect
        firstName.font = .systemFont(ofSize: 24, weight: .regular)
        firstName.textColor = UIColor(hex: "#3D3D3D")
        firstName.backgroundColor = UIColor(hex: "#FFFFFF")
        firstName.attributedPlaceholder = NSAttributedString(
            string: "As on your card",
            attributes: [.foregroundColor: UIColor(hex: "#888888")]
        )
        firstName.textContentType = .givenName
        firstName.accessibilityLabel = "First name"
        firstName.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 93. Expect BB40022. The hint of a password field.
        let clubPasswordLabel = fieldLabel("Club password")
        let clubPassword = UITextField().srcLine()
        clubPassword.borderStyle = .roundedRect
        clubPassword.isSecureTextEntry = true
        clubPassword.font = .systemFont(ofSize: 24, weight: .regular)
        clubPassword.textColor = UIColor(hex: "#3D3D3D")
        clubPassword.backgroundColor = UIColor(hex: "#FFFFFF")
        clubPassword.attributedPlaceholder = NSAttributedString(
            string: "Your password",
            attributes: [.foregroundColor: UIColor(hex: "#888888")]
        )
        clubPassword.textContentType = .password
        clubPassword.accessibilityLabel = "Club password"
        clubPassword.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 94. Expect BB40022. The search text. The bar's own field draws it.
        let classSearch = UISearchBar().srcLine()
        classSearch.searchBarStyle = .minimal
        classSearch.searchTextField.font = .systemFont(ofSize: 20, weight: .regular)
        classSearch.searchTextField.backgroundColor = UIColor(hex: "#FFFFFF")
        classSearch.searchTextField.textColor = UIColor(hex: "#888888")
        classSearch.text = "Yoga for two"
        classSearch.searchTextField.accessibilityLabel = "Search classes"
        classSearch.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 95. Expect BB40022. The hint of an empty search bar.
        let coachSearch = UISearchBar().srcLine()
        coachSearch.searchBarStyle = .minimal
        coachSearch.searchTextField.font = .systemFont(ofSize: 20, weight: .regular)
        coachSearch.searchTextField.backgroundColor = UIColor(hex: "#FFFFFF")
        coachSearch.searchTextField.attributedPlaceholder = NSAttributedString(
            string: "Search coaches",
            attributes: [.foregroundColor: UIColor(hex: "#888888")]
        )
        coachSearch.searchTextField.accessibilityLabel = "Search coaches"
        coachSearch.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 96. Expect BB40022. Only the link has this color. The rest of the sentence is dark.
        let rulesText = NSMutableAttributedString(
            string: "See the house rules first.",
            attributes: [.font: UIFont.systemFont(ofSize: 24, weight: .regular), .foregroundColor: UIColor(hex: "#3D3D3D")]
        )
        rulesText.addAttribute(.link, value: "https://example.com/rules", range: NSRange(location: 8, length: 11))
        let houseRules = UITextView().srcLine()
        houseRules.isScrollEnabled = false
        houseRules.isEditable = false
        houseRules.backgroundColor = UIColor(hex: "#FFFFFF")
        houseRules.attributedText = rulesText
        houseRules.linkTextAttributes = [
            .foregroundColor: UIColor(hex: "#888888"),
            .underlineStyle: NSUnderlineStyle.single.rawValue
        ]
        houseRules.widthAnchor.constraint(equalToConstant: 320).isActive = true

        // 97. Expect BB40018. A link on its own, in standard text.
        let findClub = UIButton(type: .custom).srcLine()
        findClub.setTitle("Find a club near you", for: .normal)
        findClub.setTitleColor(UIColor(hex: "#888888"), for: .normal)
        findClub.titleLabel?.font = .systemFont(ofSize: 17, weight: .regular)
        findClub.backgroundColor = UIColor(hex: "#FFFFFF")
        findClub.accessibilityTraits = .link

        // 98. Expect BB40022. A button that opens a menu.
        let level = UIButton(type: .custom).srcLine()
        level.setTitle("Choose a level", for: .normal)
        level.setTitleColor(UIColor(hex: "#888888"), for: .normal)
        level.titleLabel?.font = .systemFont(ofSize: 20, weight: .bold)
        level.backgroundColor = UIColor(hex: "#FFFFFF")
        level.menu = UIMenu(children: [
            UIAction(title: "Easy") { _ in },
            UIAction(title: "Hard") { _ in }
        ])
        level.showsMenuAsPrimaryAction = true

        // 99. Expect BB40022. The second line of a button. Its title is dark.
        var dayPassStyle = UIButton.Configuration.plain()
        dayPassStyle.attributedTitle = AttributedString(
            "Day pass",
            attributes: AttributeContainer([
                .font: UIFont.systemFont(ofSize: 20, weight: .regular),
                .foregroundColor: UIColor(hex: "#3D3D3D")
            ])
        )
        dayPassStyle.attributedSubtitle = AttributedString(
            "Valid until midnight",
            attributes: AttributeContainer([
                .font: UIFont.systemFont(ofSize: 18, weight: .regular),
                .foregroundColor: UIColor(hex: "#888888")
            ])
        )
        dayPassStyle.background.backgroundColor = UIColor(hex: "#FFFFFF")
        let dayPass = UIButton(configuration: dayPassStyle).srcLine()

        // 100. Expect BB40022. The titles of a segmented control, on a white track.
        let duration = UISegmentedControl(items: ["Short", "Long"]).srcLine()
        let durationText: [NSAttributedString.Key: Any] = [
            .foregroundColor: UIColor(hex: "#888888"),
            .font: UIFont.systemFont(ofSize: 14, weight: .bold)
        ]
        duration.setTitleTextAttributes(durationText, for: .normal)
        duration.setTitleTextAttributes(durationText, for: .selected)
        duration.setBackgroundImage(UIImage(), for: .normal, barMetrics: .default)
        duration.backgroundColor = UIColor(hex: "#FFFFFF")
        duration.selectedSegmentIndex = 0
        duration.heightAnchor.constraint(greaterThanOrEqualToConstant: 44).isActive = true
        duration.widthAnchor.constraint(equalToConstant: 200).isActive = true

        // 101. Expect BB40022. The scope buttons below a search bar.
        let kindSearch = UISearchBar().srcLine()
        kindSearch.searchBarStyle = .minimal
        kindSearch.searchTextField.textColor = UIColor(hex: "#3D3D3D")
        kindSearch.searchTextField.backgroundColor = UIColor(hex: "#FFFFFF")
        kindSearch.text = "Rowing"
        kindSearch.searchTextField.accessibilityLabel = "Search by kind"
        kindSearch.scopeButtonTitles = ["Courses", "Trainers"]
        kindSearch.showsScopeBar = true
        for state in [UIControl.State.normal, .selected] {
            kindSearch.setScopeBarButtonTitleTextAttributes([
                .foregroundColor: UIColor(hex: "#7A7A7A"),
                .font: UIFont.systemFont(ofSize: 14, weight: .bold)
            ], for: state)
        }
        kindSearch.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 102. Expect BB40022. The chosen tab. iOS draws the title of the other tab in a color of
        // its own.
        let trainingTabsStyle = UITabBarAppearance()
        trainingTabsStyle.configureWithOpaqueBackground()
        trainingTabsStyle.backgroundColor = UIColor(hex: "#FFFFFF")
        for item in [trainingTabsStyle.stackedLayoutAppearance, trainingTabsStyle.inlineLayoutAppearance, trainingTabsStyle.compactInlineLayoutAppearance] {
            item.normal.titleTextAttributes = [
                .foregroundColor: UIColor(hex: "#7A7A7A"),
                .font: UIFont.systemFont(ofSize: 14, weight: .bold)
            ]
            item.selected.titleTextAttributes = [
                .foregroundColor: UIColor(hex: "#7A7A7A"),
                .font: UIFont.systemFont(ofSize: 14, weight: .bold)
            ]
        }
        let trainingTabs = UITabBar().srcLine()
        trainingTabs.items = [
            UITabBarItem(title: "Train", image: UIImage(systemName: "figure.run"), tag: 0),
            UITabBarItem(title: "Relax", image: UIImage(systemName: "leaf"), tag: 1)
        ]
        trainingTabs.selectedItem = trainingTabs.items?.first
        trainingTabs.standardAppearance = trainingTabsStyle
        trainingTabs.scrollEdgeAppearance = trainingTabsStyle
        trainingTabs.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 103. Expect BB40022. The badge on a tab.
        let clubTabsStyle = UITabBarAppearance()
        clubTabsStyle.configureWithOpaqueBackground()
        clubTabsStyle.backgroundColor = UIColor(hex: "#FFFFFF")
        for item in [clubTabsStyle.stackedLayoutAppearance, clubTabsStyle.inlineLayoutAppearance, clubTabsStyle.compactInlineLayoutAppearance] {
            for state in [item.normal, item.selected] {
                state.badgeBackgroundColor = UIColor(hex: "#2F80ED")
                state.badgeTextAttributes = [
                    .foregroundColor: UIColor(hex: "#FFFFFF"),
                    .font: UIFont.systemFont(ofSize: 14, weight: .bold)
                ]
                state.titleTextAttributes = [.foregroundColor: UIColor(hex: "#1C1C1E")]
            }
        }
        let clubTabs = UITabBar().srcLine()
        clubTabs.items = [
            UITabBarItem(title: "Plans", image: UIImage(systemName: "calendar"), tag: 0),
            UITabBarItem(title: "Club", image: UIImage(systemName: "building"), tag: 1)
        ]
        clubTabs.items?.first?.badgeValue = "Hot"
        clubTabs.selectedItem = clubTabs.items?.last
        clubTabs.standardAppearance = clubTabsStyle
        clubTabs.scrollEdgeAppearance = clubTabsStyle
        clubTabs.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 104. Expect BB40022. The title of a navigation bar.
        let planBarStyle = UINavigationBarAppearance()
        planBarStyle.configureWithOpaqueBackground()
        planBarStyle.backgroundColor = UIColor(hex: "#FFFFFF")
        planBarStyle.titleTextAttributes = [
            .foregroundColor: UIColor(hex: "#888888"),
            .font: UIFont.systemFont(ofSize: 20, weight: .bold)
        ]
        let planBar = UINavigationBar().srcLine()
        planBar.standardAppearance = planBarStyle
        planBar.scrollEdgeAppearance = planBarStyle
        planBar.items = [UINavigationItem(title: "Training plan")]
        planBar.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 105. Expect BB40022. A text button in a toolbar. iOS lightens a pure gray here, so this
        // one is slightly blue.
        let pause = UIBarButtonItem(title: "Pause", style: .plain, target: nil, action: nil)
        for state in [UIControl.State.normal, .highlighted] {
            pause.setTitleTextAttributes([
                .foregroundColor: UIColor(hex: "#85858A"),
                .font: UIFont.systemFont(ofSize: 20, weight: .bold)
            ], for: state)
        }
        let pauseBarStyle = UIToolbarAppearance()
        pauseBarStyle.configureWithOpaqueBackground()
        pauseBarStyle.backgroundColor = UIColor(hex: "#FFFFFF")
        let pauseBar = UIToolbar(frame: CGRect(x: 0, y: 0, width: 300, height: 44)).srcLine()
        pauseBar.standardAppearance = pauseBarStyle
        pauseBar.scrollEdgeAppearance = pauseBarStyle
        pauseBar.items = [pause]
        pauseBar.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 106. Expect BB40022. A row of a table.
        // 107. Expect BB40018. The header above it. Both are in the class at the end of this file.
        let workouts = UITableView(frame: .zero, style: .plain).srcLine()
        workouts.dataSource = sizeSource
        workouts.delegate = sizeSource
        workouts.isScrollEnabled = false
        workouts.backgroundColor = UIColor(hex: "#FFFFFF")
        workouts.heightAnchor.constraint(equalToConstant: 120).isActive = true
        workouts.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 108. Expect BB40022. A cell of a collection view. It is in the class at the end of this
        // file.
        var sportsStyle = UICollectionLayoutListConfiguration(appearance: .plain)
        sportsStyle.backgroundColor = UIColor(hex: "#FFFFFF")
        let sports = UICollectionView(
            frame: .zero,
            collectionViewLayout: UICollectionViewCompositionalLayout.list(using: sportsStyle)
        ).srcLine()
        sports.register(UICollectionViewListCell.self, forCellWithReuseIdentifier: "sport")
        sports.dataSource = sizeSource
        sports.isScrollEnabled = false
        sports.backgroundColor = UIColor(hex: "#FFFFFF")
        sports.heightAnchor.constraint(equalToConstant: 64).isActive = true
        sports.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 109. Expect BB40022. The title of an empty screen. Its message is dark.
        var noWorkoutsStyle = UIContentUnavailableConfiguration.empty()
        noWorkoutsStyle.text = "No workouts yet"
        noWorkoutsStyle.textProperties.font = .systemFont(ofSize: 22, weight: .bold)
        noWorkoutsStyle.textProperties.color = UIColor(hex: "#888888")
        noWorkoutsStyle.secondaryText = "Your workouts appear here"
        noWorkoutsStyle.secondaryTextProperties.font = .systemFont(ofSize: 15, weight: .regular)
        noWorkoutsStyle.secondaryTextProperties.color = UIColor(hex: "#3D3D3D")
        noWorkoutsStyle.background.backgroundColor = UIColor(hex: "#FFFFFF")
        let noWorkouts = UIContentUnavailableView(configuration: noWorkoutsStyle).srcLine()
        noWorkouts.heightAnchor.constraint(equalToConstant: 110).isActive = true
        noWorkouts.widthAnchor.constraint(equalToConstant: 300).isActive = true

        return [
            row("92. Placeholder 24pt. Expect BB40022", labeled(firstNameLabel, firstName)),
            row("93. Password hint 24pt. Expect BB40022", labeled(clubPasswordLabel, clubPassword)),
            row("94. Search text 20pt. Expect BB40022", classSearch),
            row("95. Search hint 20pt. Expect BB40022", coachSearch),
            row("96. Link in text 24pt. Expect BB40022", houseRules),
            row("97. Link 17pt. Expect BB40018", findClub),
            row("98. Menu button 20pt bold. Expect BB40022", level),
            row("99. Button subtitle 18pt. Expect BB40022", dayPass),
            row("100. Segments 14pt bold. Expect BB40022", duration),
            row("101. Search scopes 14pt bold. Expect BB40022", kindSearch),
            row("102. Tab bar item 14pt bold. Expect BB40022", trainingTabs),
            row("103. Tab badge 14pt bold. Expect BB40022", clubTabs),
            row("104. Bar title 20pt bold. Expect BB40022", planBar),
            row("105. Toolbar button 20pt bold. Expect BB40022", pauseBar),
            row("106. Table row 24pt. Expect BB40022. 107. Table header 13pt. Expect BB40018", workouts),
            row("108. Collection cell 24pt. Expect BB40022", sports),
            row("109. Empty state 22pt bold. Expect BB40022", noWorkouts)
        ]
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
    private func checkRow(_ caption: String, _ sample: UIView) -> UIView {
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

    /// A label inside a coloured container. The contrast question belongs to the LABEL —
    /// that is the view the scan measures — but the container is what the caller holds, so
    /// `line`/`file` are forwarded down to it. `#line` as a default argument expands at the
    /// CALL SITE, so each badge is tagged with the line that built it rather than with a
    /// single line inside this helper, which would collapse them all into one finding.
    private func paddedLabel(_ text: String, font: UIFont, color: String, background: String,
                             line: Int = #line, file: String = #fileID) -> UIView {
        let l = label(text, font: font, color: color).srcLine(line, file: file)
        let container = UIView()
        container.backgroundColor = UIColor(hex: background)
        container.layer.cornerRadius = 6
        l.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(l)
        NSLayoutConstraint.activate([
            l.topAnchor.constraint(equalTo: container.topAnchor, constant: 4),
            l.bottomAnchor.constraint(equalTo: container.bottomAnchor, constant: -4),
            l.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 8),
            l.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -8)
        ])
        return container
    }

    private func row(_ caption: String, _ sample: UIView) -> UIView {
        let c = UILabel()
        c.text = caption
        c.font = .systemFont(ofSize: 11, weight: .medium)
        c.textColor = UIColor(hex: "#3D3D3D")
        let stack = UIStackView(arrangedSubviews: [c, sample])
        stack.axis = .vertical
        stack.spacing = 6
        stack.alignment = .leading
        return stack
    }
}

// MARK: - The picker wheel (row 29)

extension AccessibleTextContrastPartialViewController: UIPickerViewDataSource, UIPickerViewDelegate {
    func numberOfComponents(in pickerView: UIPickerView) -> Int { 1 }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int { 1 }

    func pickerView(_ pickerView: UIPickerView, attributedTitleForRow row: Int, forComponent component: Int) -> NSAttributedString? {
        NSAttributedString(string: "Canada", attributes: [.foregroundColor: UIColor(hex: "#7A7A7A")])
    }
}

// MARK: - The table (rows 33 and 34)

extension AccessibleTextContrastPartialViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { 1 }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        // 33. Expect BB40018. A row of a table.
        let cell = UITableViewCell(style: .default, reuseIdentifier: nil).srcLine()
        var content = cell.defaultContentConfiguration()
        content.text = "Home address"
        content.textProperties.font = .systemFont(ofSize: 17, weight: .regular)
        content.textProperties.color = UIColor(hex: "#888888")
        cell.contentConfiguration = content
        cell.backgroundColor = UIColor(hex: "#FFFFFF")
        return cell
    }

    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        // 34. Expect no result. The header above the rows.
        let header = UITableViewHeaderFooterView(reuseIdentifier: nil).srcLine()
        var content = header.defaultContentConfiguration()
        content.text = "Saved places"
        content.textProperties.font = .systemFont(ofSize: 20, weight: .bold)
        content.textProperties.color = UIColor(hex: "#888888")
        header.contentConfiguration = content
        var background = UIBackgroundConfiguration.clear()
        background.backgroundColor = UIColor(hex: "#FFFFFF")
        header.backgroundConfiguration = background
        header.accessibilityTraits.insert(.header)
        return header
    }

    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat { 50 }
}

// MARK: - The collection (row 40)

extension AccessibleTextContrastPartialViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int { 1 }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        // 40. Expect BB40018. A cell of a collection view.
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath).srcLine()
        var content = UIListContentConfiguration.cell()
        content.text = "Gift cards"
        content.textProperties.font = .systemFont(ofSize: 17, weight: .regular)
        content.textProperties.color = UIColor(hex: "#888888")
        cell.contentConfiguration = content
        cell.backgroundColor = UIColor(hex: "#FFFFFF")
        return cell
    }
}

/// Gives the picker wheel, the table, and the collection of BB40008 and BB40009 their content.
/// The view controller does the same for rows 29, 33, 34, and 40.
private final class ManualCheckSource: NSObject {}

// MARK: - The picker wheel of BB40008 and BB40009 (row 69)

extension ManualCheckSource: UIPickerViewDataSource, UIPickerViewDelegate {
    func numberOfComponents(in pickerView: UIPickerView) -> Int { 1 }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int { 1 }

    func pickerView(_ pickerView: UIPickerView, attributedTitleForRow row: Int, forComponent component: Int) -> NSAttributedString? {
        NSAttributedString(string: "Spanish", attributes: [.foregroundColor: UIColor(hex: "#595959")])
    }
}

// MARK: - The table of BB40008 and BB40009 (rows 73 and 74)

extension ManualCheckSource: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { 1 }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        // 73. Expect BB40008. A row of a table.
        let cell = UITableViewCell(style: .default, reuseIdentifier: nil).srcLine()
        var content = cell.defaultContentConfiguration()
        content.text = "Paris in spring"
        content.textProperties.font = .systemFont(ofSize: 17, weight: .regular)
        content.textProperties.color = UIColor(hex: "#595959")
        cell.contentConfiguration = content
        cell.backgroundColor = .secondarySystemBackground
        return cell
    }

    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        // 74. Expect BB40009. The header above the rows.
        let header = UITableViewHeaderFooterView(reuseIdentifier: nil).srcLine()
        var content = header.defaultContentConfiguration()
        content.text = "Recent trips"
        content.textProperties.font = .systemFont(ofSize: 20, weight: .bold)
        content.textProperties.color = UIColor(hex: "#595959")
        header.contentConfiguration = content
        var background = UIBackgroundConfiguration.clear()
        background.backgroundColor = .secondarySystemBackground
        header.backgroundConfiguration = background
        header.accessibilityTraits.insert(.header)
        return header
    }

    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat { 50 }
}

// MARK: - The collection of BB40008 and BB40009 (row 80)

extension ManualCheckSource: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int { 1 }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        // 80. Expect BB40008. A cell of a collection view.
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath).srcLine()
        var content = UIListContentConfiguration.cell()
        content.text = "Travel cards"
        content.textProperties.font = .systemFont(ofSize: 17, weight: .regular)
        content.textProperties.color = UIColor(hex: "#595959")
        cell.contentConfiguration = content
        cell.backgroundColor = .secondarySystemBackground
        return cell
    }
}

// MARK: - The table and the collection of BB40022 and BB40024 (rows 106, 107, and 108)

/// Gives the table and the collection of rows 106, 107, and 108 their content.
private final class SizeSource: NSObject, UITableViewDataSource, UITableViewDelegate, UICollectionViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { 1 }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        // 106. Expect BB40022. A row of a table.
        let cell = UITableViewCell(style: .default, reuseIdentifier: nil).srcLine()
        var content = cell.defaultContentConfiguration()
        content.text = "Stretching"
        content.textProperties.font = .systemFont(ofSize: 24, weight: .regular)
        content.textProperties.color = UIColor(hex: "#888888")
        cell.contentConfiguration = content
        cell.backgroundColor = UIColor(hex: "#FFFFFF")
        return cell
    }

    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        // 107. Expect BB40018. The header above the row.
        let header = UITableViewHeaderFooterView(reuseIdentifier: nil).srcLine()
        var content = header.defaultContentConfiguration()
        content.text = "Before you start"
        content.textProperties.font = .systemFont(ofSize: 13, weight: .regular)
        content.textProperties.color = UIColor(hex: "#888888")
        header.contentConfiguration = content
        var background = UIBackgroundConfiguration.clear()
        background.backgroundColor = UIColor(hex: "#FFFFFF")
        header.backgroundConfiguration = background
        header.accessibilityTraits.insert(.header)
        return header
    }

    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat { 50 }

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int { 1 }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        // 108. Expect BB40022. A cell of a collection view.
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "sport", for: indexPath).srcLine()
        var content = UIListContentConfiguration.cell()
        content.text = "Table tennis"
        content.textProperties.font = .systemFont(ofSize: 24, weight: .regular)
        content.textProperties.color = UIColor(hex: "#888888")
        cell.contentConfiguration = content
        cell.backgroundColor = UIColor(hex: "#FFFFFF")
        return cell
    }
}
