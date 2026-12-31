import UIKit

/// TEXT CONTRAST — Pass tier, solid backgrounds.
///
/// WCAG 1.4.3 (AA) requires a contrast ratio of at least 4.5:1 for normal
/// text and 3:1 for large text. WCAG 1.4.6 (AAA) raises those to 7:1 and
/// 4.5:1. "Large" means 18pt or larger, or 14pt or larger when bold —
/// measured at the size the text is actually RENDERED, not the size in the
/// source, which matters once Dynamic Type is involved.
///
/// Every colour in rows 1 to 41 is a hardcoded hex with its computed ratio in the
/// comment, so the ruleset has ground truth to assert against rather than a
/// value that has to be eyeballed. Ratios were computed with the WCAG
/// relative-luminance formula against the stated background.
///
/// Rows 11 to 14 test the two rules by ID: BB40018 (standard text, 4.5:1)
/// and BB40020 (large text, 3:1). Neither ID may be reported on this screen.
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
/// Scenarios covered (41), all passing AA; those marked AAA pass 1.4.6 too:
///   1.  Body text, 17pt regular        #595959 on #FFFFFF — 7.00:1  (AAA)
///   2.  Large text, 18pt regular       #767676 on #FFFFFF — 4.54:1  (AAA)
///   3.  Bold text, 14pt bold           #767676 on #FFFFFF — 4.54:1  (AAA)
///   4.  Button title, white on tint    #FFFFFF on #0B5FA5 — 6.57:1
///   5.  Caption, 13pt regular          #595959 on #FFFFFF — 7.00:1  (AAA)
///   6.  Cell subtitle, 15pt regular    #666666 on #FFFFFF — 5.74:1
///   7.  Section header, 13pt semibold  #595959 on #FFFFFF — 7.00:1  (AAA)
///   8.  Badge text, 11pt on green      #FFFFFF on #1E6B36 — 6.54:1
///   9.  Error text, 13pt regular       #B3261E on #FFFFFF — 6.54:1
///   10. Disabled button title          #767676 on #FFFFFF — 4.54:1
///   11. Typed text, 17pt regular       #3D3D3D on #FFFFFF — 10.86:1 expect no result
///   12. Light on dark, 15pt regular    #D1D1D6 on #1C1C1E — 11.18:1 expect no result
///   13. Large text, 24pt regular       #8A8A8E on #FFFFFF — 3.44:1  expect no result
///   14. Button title, 20pt bold        #FFFFFF on #2F80ED — 3.87:1  expect no result
///   15. Text box 17pt           #595959 on #FFFFFF — 7.00:1  expect no result
///   16. Text box 24pt           #8A8A8E on #FFFFFF — 3.44:1  expect no result
///   17. Text field 24pt         #8A8A8E on #FFFFFF — 3.44:1  expect no result
///   18. Placeholder 17pt        #595959 on #FFFFFF — 7.00:1  expect no result
///   19. Password hint 17pt      #595959 on #FFFFFF — 7.00:1  expect no result
///   20. Search text 17pt        #595959 on #FFFFFF — 7.00:1  expect no result
///   21. Link in text 17pt       #595959 on #FFFFFF — 7.00:1  expect no result
///   22. Link 20pt bold          #8A8A8E on #FFFFFF — 3.44:1  expect no result
///   23. Colored word 17pt       #595959 on #FFFFFF — 7.00:1  expect no result
///   24. Colored word 24pt       #8A8A8E on #FFFFFF — 3.44:1  expect no result
///   25. Filled button 17pt      #FFFFFF on #0B5FA5 — 6.57:1  expect no result
///   26. Filled button 20pt bold #FFFFFF on #2F80ED — 3.87:1  expect no result
///   27. Menu button 17pt        #595959 on #FFFFFF — 7.00:1  expect no result
///   28. Segments 13pt           #595959 on #FFFFFF — 7.00:1  expect no result
///   29. Picker wheel 23pt       #707076 on #F4F4F5 — 4.48:1  expect no result
///   30. Tab bar item            #1E1E20 on #EBEBEB — 13.96:1  expect no result
///   31. Bar title 17pt          #595959 on #FFFFFF — 7.00:1  expect no result
///   32. Toolbar button 17pt     #1D1D1F on #FDFDFD — 16.55:1  expect no result
///   33. List row 17pt           #595959 on #FFFFFF — 7.00:1  expect no result
///   34. List header 20pt bold   #8A8A8E on #FFFFFF — 3.44:1  expect no result
///   35. Large bar title 34pt bold #8A8A8E on #FFFFFF — 3.44:1  expect no result
///   36. Button subtitle 15pt    #595959 on #FFFFFF — 7.00:1  expect no result
///   37. Tab badge 13pt          #FFFFFF on #0B5FA5 — 6.57:1  expect no result
///   38. Search hint 17pt        #595959 on #FFFFFF — 7.00:1  expect no result
///   39. Search scopes 13pt      #5B5B5B on #E6E6E6 — 5.44:1  expect no result
///   40. Collection cell 17pt    #595959 on #FFFFFF — 7.00:1  expect no result
///   41. Empty state 15pt        #595959 on #FFFFFF — 7.00:1  expect no result
///
/// Scenario 10 is the exemption case. WCAG 1.4.3 exempts text that is part
/// of an inactive control, so a disabled title has no minimum ratio at all.
/// It is legible here anyway, which is good practice — but a rule that
/// FLAGS a low-contrast disabled control is producing a false positive, and
/// this row exists to prove the rule knows the difference.
///
/// CHECKS BY A PERSON: BB40008 and BB40009, rows 42 to 81.
///
/// BB40008 (standard text) and BB40009 (large text) ask a person to check the contrast. No
/// row below needs that check: the colors are fixed, or they are the system's own pair of
/// text and background, or WCAG 1.4.3 doesn't apply. So the contrast is the same in every
/// mode.
///
/// A check that nobody needs costs time, and people start to ignore the useful ones. An
/// error (BB40018 or BB40020) would be wrong too, because every text passes or doesn't have
/// to.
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
///   42. Text 17pt, no color set         #000000 on #FFFFFF, 21.00:1     expect no result
///   43. Text 24pt                       #000000 on #FFFFFF, 21.00:1     expect no result
///   44. Text 14pt bold                  #000000 on #FFFFFF, 21.00:1     expect no result
///   45. Text 13pt bold                  #000000 on #FFFFFF, 21.00:1     expect no result
///   46. Text 18pt                       #000000 on #FFFFFF, 21.00:1     expect no result
///   47. Variable name 15pt              #3D3D3D on #FFFFFF, 10.86:1     expect no result
///   48. Black on white 17pt             #000000 on #FFFFFF, 21.00:1     expect no result
///   49. White on black 17pt             #FFFFFF on #000000, 21.00:1     expect no result
///   50. Border and shadow 17pt          #3D3D3D on #FFFFFF, 10.86:1     expect no result
///   51. Color word in the text 17pt     #3D3D3D on #FFFFFF, 10.86:1     expect no result
///   52. Icon                                                            expect no result
///   53. Divider line                                                    expect no result
///   54. Disabled button 17pt            #8E8E93 on #FFFFFF, 3.26:1      expect no result
///   55. Text box 17pt                   #000000 on #FFFFFF, 21.00:1     expect no result
///   56. Text box 24pt                   #000000 on #FFFFFF, 21.00:1     expect no result
///   57. Text field 24pt                 #000000 on #FFFFFF, 21.00:1     expect no result
///   58. Placeholder 17pt                #000000 on #FFFFFF, 21.00:1     expect no result
///   59. Password hint 17pt              #000000 on #FFFFFF, 21.00:1     expect no result
///   60. Search text 17pt                #000000 on #FFFFFF, 21.00:1     expect no result
///   61. Link in text 17pt               #000000 on #FFFFFF, 21.00:1     expect no result
///   62. Link 20pt bold                  #000000 on #FFFFFF, 21.00:1     expect no result
///   63. Colored word 17pt               #000000 on #FFFFFF, 21.00:1     expect no result
///   64. Colored word 24pt               #000000 on #FFFFFF, 21.00:1     expect no result
///   65. Filled button 17pt              #FFFFFF on #000000, 21.00:1     expect no result
///   66. Filled button 20pt bold         #FFFFFF on #000000, 21.00:1     expect no result
///   67. Menu button 17pt                #000000 on #FFFFFF, 21.00:1     expect no result
///   68. Segments 13pt                   #000000 on #FFFFFF, 21.00:1     expect no result
///   69. Picker wheel 23pt               #0B0B0C on #F4F4F5, 17.90:1     expect no result
///   70. Tab bar item                    #020202 on #EBEBEB, 17.40:1     expect no result
///   71. Bar title 17pt                  #000000 on #FFFFFF, 21.00:1     expect no result
///   72. Toolbar button 17pt             #111111 on #FDFDFD, 18.56:1     expect no result
///   73. List row 17pt                   #000000 on #FFFFFF, 21.00:1     expect no result
///   74. List header 20pt bold           #000000 on #FFFFFF, 21.00:1     expect no result
///   75. Large bar title 34pt bold       #000000 on #FFFFFF, 21.00:1     expect no result
///   76. Button subtitle 15pt            #000000 on #FFFFFF, 21.00:1     expect no result
///   77. Tab badge 13pt                  #FFFFFF on #000000, 21.00:1     expect no result
///   78. Search hint 17pt                #000000 on #FFFFFF, 21.00:1     expect no result
///   79. Search scopes 13pt              #020202 on #EBEBEB, 17.40:1     expect no result
///   80. Collection cell 17pt            #000000 on #FFFFFF, 21.00:1     expect no result
///   81. Empty state 15pt                #000000 on #FFFFFF, 21.00:1     expect no result
///
/// TEXT THAT PASSES: BB40022 and BB40024, rows 11 to 110.
///
/// BB40022 (large text) and BB40024 (standard text) say that the contrast is sufficient. They
/// are passed checks, not problems. Large text is at least 18pt, or at least 14pt and bold, and
/// needs 3:1. Standard text needs 4.5:1.
///
/// The XCTest library and the overlay number these two checks BB40522 and BB40524.
///
/// Rows 11 to 81 test these two IDs as well. In the lists above, "no result" is about the other
/// IDs. Expect BB40022 for rows 13, 14, 16, 17, 22, 24, 26, 29, 34, 35, 43, 44, 46, 56, 57, 62,
/// 64, 66, 69, 74, and 75. Expect no result for rows 52 to 54: an icon, a line, and a button
/// that nobody can use. Expect BB40024 for all others.
///
/// Every visible text below passes. A product must tell the two sizes apart to choose the right
/// ID.
///
/// Rows 82 to 92 set the size in different ways. Rows 93 to 110 show each component in the size
/// that it doesn't have in rows 15 to 41. The picker wheel and the large bar title aren't
/// there, because their text is always large.
///
/// Each row tests one text. The others, such as the caption, the label of a field, the dark
/// message of an empty screen, or the tab that isn't chosen, pass and aren't part of the test.
///
/// Rows for BB40022 and BB40024 (29 new):
///   82. Text 17pt                 #767676 on #FFFFFF, 4.54:1    expect BB40024
///   83. Text 18pt                 #949494 on #FFFFFF, 3.03:1    expect BB40022
///   84. Text 13pt bold            #767676 on #FFFFFF, 4.54:1    expect BB40024
///   85. Text 14pt bold            #949494 on #FFFFFF, 3.03:1    expect BB40022
///   86. Text 14pt heavy           #949494 on #FFFFFF, 3.03:1    expect BB40022
///   87. Body style 17pt           #767676 on #FFFFFF, 4.54:1    expect BB40024
///   88. Title style 28pt          #949494 on #FFFFFF, 3.03:1    expect BB40022
///   89. Custom font 18pt          #949494 on #FFFFFF, 3.03:1    expect BB40022
///   90. Light on dark 17pt        #8E8E93 on #1C1C1E, 5.22:1    expect BB40024
///   91. Light on dark 24pt        #6C6C70 on #1C1C1E, 3.25:1    expect BB40022
///   92. Invisible text 17pt                                     expect no result
///   93. Placeholder 24pt          #595959 on #FFFFFF, 7.00:1    expect BB40022
///   94. Password hint 24pt        #595959 on #FFFFFF, 7.00:1    expect BB40022
///   95. Search text 20pt          #595959 on #FFFFFF, 7.00:1    expect BB40022
///   96. Search hint 20pt          #595959 on #FFFFFF, 7.00:1    expect BB40022
///   97. Link in text 24pt         #595959 on #FFFFFF, 7.00:1    expect BB40022
///   98. Link 17pt                 #595959 on #FFFFFF, 7.00:1    expect BB40024
///   99. Menu button 20pt bold     #595959 on #FFFFFF, 7.00:1    expect BB40022
///   100. Button subtitle 18pt      #595959 on #FFFFFF, 7.00:1    expect BB40022
///   101. Segments 14pt bold        #595959 on #FFFFFF, 7.00:1    expect BB40022
///   102. Search scopes 14pt bold   #595959 on #E6E6E6, 5.61:1    expect BB40022
///   103. Tab bar item 14pt bold    #1C1C1E on #EBEBEB, 14.27:1   expect BB40022
///   104. Tab badge 14pt bold       #FFFFFF on #0B5FA5, 6.57:1    expect BB40022
///   105. Bar title 20pt bold       #595959 on #FFFFFF, 7.00:1    expect BB40022
///   106. Toolbar button 20pt bold  #1C1C1E on #FFFFFF, 17.01:1   expect BB40022
///   107. Table row 24pt            #595959 on #FFFFFF, 7.00:1    expect BB40022
///   108. Table header 13pt         #595959 on #FFFFFF, 7.00:1    expect BB40024
///   109. Collection cell 24pt      #595959 on #FFFFFF, 7.00:1    expect BB40022
///   110. Empty state 22pt bold     #595959 on #FFFFFF, 7.00:1    expect BB40022
final class AccessibleTextContrastPassViewController: UIViewController {

    private let contentStack = UIStackView()
    private let manualCheckSource = ManualCheckSource()
    private let sizeSource = SizeSource()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Text Contrast (Pass)"
        // Fixed white background so every ratio in this file is computable
        // from two known colours. Nothing is translucent or layered — the
        // composited cases live in the Composited files.
        view.backgroundColor = UIColor(hex: "#FFFFFF")
        buildLayout()
    }

    private func buildLayout() {
        // 1. Body text. 17pt regular is normal text, so the AA threshold is
        // 4.5:1. #595959 clears AAA as well at 7.00:1.
        let body = label(
            "The quick brown fox jumps over the lazy dog.",
            font: .systemFont(ofSize: 17, weight: .regular),
            color: "#595959"
        ).srcLine()

        // 2. Large text. At 18pt the threshold drops to 3:1, so #767676
        // has considerable headroom at 4.54:1 — it also clears the 4.5:1
        // AAA requirement for large text.
        let large = label(
            "Large headline text",
            font: .systemFont(ofSize: 18, weight: .regular),
            color: "#767676"
        ).srcLine()

        // 3. Bold boundary. 14pt bold is the smallest size that counts as
        // large text under WCAG. One point smaller, or one weight lighter,
        // and this same colour would fail — see the Partial file.
        let boldBoundary = label(
            "Bold 14pt counts as large text",
            font: .systemFont(ofSize: 14, weight: .bold),
            color: "#767676"
        ).srcLine()

        // 4. White on a tinted button. The ratio is between the title
        // colour and the button's fill, not the screen background.
        let button = UIButton(type: .custom).srcLine()
        button.setTitle("Continue", for: .normal)
        button.setTitleColor(UIColor(hex: "#FFFFFF"), for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 17, weight: .semibold)
        button.backgroundColor = UIColor(hex: "#0B5FA5")
        button.layer.cornerRadius = 10
        button.contentEdgeInsets = UIEdgeInsets(top: 12, left: 20, bottom: 12, right: 20)

        // 5. Caption. Small text gets no relaxation — 13pt is normal text
        // and still needs 4.5:1. Secondary text is where most real
        // failures live, because designers treat "secondary" as licence to
        // lighten.
        let caption = label(
            "Last updated 3 minutes ago",
            font: .systemFont(ofSize: 13, weight: .regular),
            color: "#595959"
        ).srcLine()

        // 6. Cell subtitle. 5.74:1 passes AA comfortably but falls short
        // of the 7:1 AAA bar — deliberate, so the ruleset has a case that
        // is correct at AA and reportable at AAA.
        let subtitle = label(
            "Arriving Thursday, 14 March",
            font: .systemFont(ofSize: 15, weight: .regular),
            color: "#666666"
        ).srcLine()

        // 7. Section header. Uppercase 13pt semibold is still normal text:
        // semibold is not bold, and 13pt is below 14 regardless.
        let header = label(
            "CONNECTIVITY",
            font: .systemFont(ofSize: 13, weight: .semibold),
            color: "#595959"
        ).srcLine()

        // 8. Badge. 11pt white on a dark green fill. The bright system
        // green most apps reach for gives 2.22:1 with white — see Fail.
        let badge = paddedLabel(
            "3 NEW",
            font: .systemFont(ofSize: 11, weight: .bold),
            color: "#FFFFFF",
            background: "#1E6B36"
        )

        // 9. Error text. A darkened red rather than the system red, which
        // only reaches 3.55:1 against white.
        let error = label(
            "Enter a valid email address",
            font: .systemFont(ofSize: 13, weight: .regular),
            color: "#B3261E"
        ).srcLine()

        // 10. Disabled control — EXEMPT under 1.4.3. Legible anyway, but
        // the point of this row is that flagging it would be wrong.
        let disabledButton = UIButton(type: .custom).srcLine()
        disabledButton.setTitle("Save Draft", for: .normal)
        disabledButton.setTitleColor(UIColor(hex: "#767676"), for: .disabled)
        disabledButton.titleLabel?.font = .systemFont(ofSize: 17, weight: .regular)
        disabledButton.isEnabled = false

        // 11. Expect no result. Text that the user typed, dark enough to pass.
        let nameLabel = label(
            "Full name",
            font: .systemFont(ofSize: 13, weight: .regular),
            color: "#3D3D3D"
        )
        let nameField = UITextField().srcLine()
        nameField.borderStyle = .roundedRect
        nameField.font = .systemFont(ofSize: 17, weight: .regular)
        nameField.textColor = UIColor(hex: "#3D3D3D")
        nameField.backgroundColor = UIColor(hex: "#FFFFFF")
        nameField.text = "Jane Cooper"
        nameField.textContentType = .name
        nameField.accessibilityLabel = "Full name"
        nameField.widthAnchor.constraint(equalToConstant: 260).isActive = true
        let labeledField = UIStackView(arrangedSubviews: [nameLabel, nameField])
        labeledField.axis = .vertical
        labeledField.spacing = 4
        labeledField.alignment = .leading

        // 12. Expect no result. Light text on a dark panel. A checker that assumes a
        // light background would report it.
        let lightOnDark = paddedLabel(
            "Playing on Living Room TV",
            font: .systemFont(ofSize: 15, weight: .regular),
            color: "#D1D1D6",
            background: "#1C1C1E"
        )

        // 13. Expect no result. 3.44:1 passes ONLY because 24pt is large text. In the
        // Partial file the same gray fails at 13pt.
        let largeOnly = label(
            "Order history",
            font: .systemFont(ofSize: 24, weight: .regular),
            color: "#8A8A8E"
        ).srcLine()
        largeOnly.accessibilityTraits.insert(.header)

        // 14. Expect no result. 3.87:1 passes ONLY because 20pt bold is large text. In
        // the Partial file the same colors fail on a 17pt title.
        let largeButton = UIButton(type: .custom).srcLine()
        largeButton.setTitle("Get started", for: .normal)
        largeButton.setTitleColor(UIColor(hex: "#FFFFFF"), for: .normal)
        largeButton.titleLabel?.font = .systemFont(ofSize: 20, weight: .bold)
        largeButton.backgroundColor = UIColor(hex: "#2F80ED")
        largeButton.layer.cornerRadius = 10
        largeButton.contentEdgeInsets = UIEdgeInsets(top: 12, left: 20, bottom: 12, right: 20)

        contentStack.axis = .vertical
        contentStack.spacing = 24
        contentStack.alignment = .leading
        contentStack.translatesAutoresizingMaskIntoConstraints = false

        [
            row("1. Body 17pt — 7.00:1", body),
            row("2. Large 18pt — 4.54:1", large),
            row("3. Bold 14pt — 4.54:1", boldBoundary),
            row("4. Button title — 6.57:1", button),
            row("5. Caption 13pt — 7.00:1", caption),
            row("6. Cell subtitle 15pt — 5.74:1", subtitle),
            row("7. Section header 13pt — 7.00:1", header),
            row("8. Badge 11pt — 6.54:1", badge),
            row("9. Error 13pt — 6.54:1", error),
            row("10. Disabled title — exempt", disabledButton),
            row("11. Typed text 17pt, 10.86:1. Expect no result", labeledField),
            row("12. Light on dark 15pt, 11.18:1. Expect no result", lightOnDark),
            row("13. Large 24pt, 3.44:1. Expect no result", largeOnly),
            row("14. Button 20pt bold, 3.87:1. Expect no result", largeButton)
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

        // Rows 82 to 110 have fixed colors, like rows 1 to 41.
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
        // 15. Expect no result. A text box with several lines.
        let notesLabel = label(
            "Delivery notes",
            font: .systemFont(ofSize: 13, weight: .regular),
            color: "#3D3D3D"
        )
        let notes = UITextView().srcLine()
        notes.isScrollEnabled = false
        notes.font = .systemFont(ofSize: 17, weight: .regular)
        notes.textColor = UIColor(hex: "#595959")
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
        largeNotes.textColor = UIColor(hex: "#8A8A8E")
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
        postalCode.textColor = UIColor(hex: "#8A8A8E")
        postalCode.backgroundColor = UIColor(hex: "#FFFFFF")
        postalCode.text = "90210"
        postalCode.textContentType = .postalCode
        postalCode.accessibilityLabel = "Postal code"
        postalCode.widthAnchor.constraint(equalToConstant: 260).isActive = true

        // 18. Expect no result. A placeholder is real text and is not exempt.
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
            attributes: [.foregroundColor: UIColor(hex: "#595959")]
        )
        city.textContentType = .addressCity
        city.accessibilityLabel = "City"
        city.widthAnchor.constraint(equalToConstant: 260).isActive = true

        // 19. Expect no result. The hint of a password field.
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
            attributes: [.foregroundColor: UIColor(hex: "#595959")]
        )
        password.textContentType = .newPassword
        password.accessibilityLabel = "New password"
        password.widthAnchor.constraint(equalToConstant: 260).isActive = true

        // 20. Expect no result. The search text. The bar's own field draws it.
        let search = UISearchBar().srcLine()
        search.searchBarStyle = .minimal
        search.searchTextField.font = .systemFont(ofSize: 17, weight: .regular)
        search.searchTextField.textColor = UIColor(hex: "#595959")
        search.searchTextField.backgroundColor = UIColor(hex: "#FFFFFF")
        search.text = "Running shoes"
        search.searchTextField.accessibilityLabel = "Search products"
        search.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 21. Expect no result. Only the link has this color. The rest of the sentence is dark.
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
            .foregroundColor: UIColor(hex: "#595959"),
            .underlineStyle: NSUnderlineStyle.single.rawValue
        ]
        policy.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 22. Expect no result. A link on its own, in large text.
        let trackOrder = UIButton(type: .custom).srcLine()
        trackOrder.setTitle("Track your order", for: .normal)
        trackOrder.setTitleColor(UIColor(hex: "#8A8A8E"), for: .normal)
        trackOrder.titleLabel?.font = .systemFont(ofSize: 20, weight: .bold)
        trackOrder.backgroundColor = UIColor(hex: "#FFFFFF")
        trackOrder.accessibilityTraits = .link

        // 23. Expect no result. Only the last word has this color. A checker that reads the
        // color of the first letter judges the wrong one.
        let trialText = NSMutableAttributedString(
            string: "Your trial ends tomorrow",
            attributes: [.font: UIFont.systemFont(ofSize: 17, weight: .regular), .foregroundColor: UIColor(hex: "#3D3D3D")]
        )
        trialText.addAttribute(.foregroundColor, value: UIColor(hex: "#595959"), range: NSRange(location: 16, length: 8))
        let trial = UILabel().srcLine()
        trial.attributedText = trialText

        // 24. Expect no result. The same in large text.
        let totalText = NSMutableAttributedString(
            string: "Total 42 dollars",
            attributes: [.font: UIFont.systemFont(ofSize: 24, weight: .regular), .foregroundColor: UIColor(hex: "#3D3D3D")]
        )
        totalText.addAttribute(.foregroundColor, value: UIColor(hex: "#8A8A8E"), range: NSRange(location: 6, length: 10))
        let total = UILabel().srcLine()
        total.attributedText = totalText

        // 25. Expect no result. The newer way to make a button. The colors are in its configuration.
        var payStyle = UIButton.Configuration.filled()
        payStyle.attributedTitle = AttributedString(
            "Pay now",
            attributes: AttributeContainer([.font: UIFont.systemFont(ofSize: 17, weight: .regular)])
        )
        payStyle.baseForegroundColor = UIColor(hex: "#FFFFFF")
        payStyle.baseBackgroundColor = UIColor(hex: "#0B5FA5")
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

        // 27. Expect no result. A button that opens a menu.
        let sort = UIButton(type: .custom).srcLine()
        sort.setTitle("Sort by date", for: .normal)
        sort.setTitleColor(UIColor(hex: "#595959"), for: .normal)
        sort.titleLabel?.font = .systemFont(ofSize: 17, weight: .regular)
        sort.backgroundColor = UIColor(hex: "#FFFFFF")
        sort.menu = UIMenu(children: [
            UIAction(title: "Newest first") { _ in },
            UIAction(title: "Oldest first") { _ in }
        ])
        sort.showsMenuAsPrimaryAction = true

        // 28. Expect no result. The titles of a segmented control, on a white track.
        let period = UISegmentedControl(items: ["Day", "Week"]).srcLine()
        let periodText: [NSAttributedString.Key: Any] = [
            .foregroundColor: UIColor(hex: "#595959"),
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

        // 30. Expect no result. The titles of a tab bar.
        let tabStyle = UITabBarAppearance()
        tabStyle.configureWithOpaqueBackground()
        tabStyle.backgroundColor = UIColor(hex: "#FFFFFF")
        for item in [tabStyle.stackedLayoutAppearance, tabStyle.inlineLayoutAppearance, tabStyle.compactInlineLayoutAppearance] {
            item.normal.titleTextAttributes = [.foregroundColor: UIColor(hex: "#1C1C1E")]
            item.selected.titleTextAttributes = [.foregroundColor: UIColor(hex: "#1C1C1E")]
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

        // 31. Expect no result. The title of a navigation bar.
        let barStyle = UINavigationBarAppearance()
        barStyle.configureWithOpaqueBackground()
        barStyle.backgroundColor = UIColor(hex: "#FFFFFF")
        barStyle.titleTextAttributes = [
            .foregroundColor: UIColor(hex: "#595959"),
            .font: UIFont.systemFont(ofSize: 17, weight: .regular)
        ]
        let bar = UINavigationBar().srcLine()
        bar.standardAppearance = barStyle
        bar.scrollEdgeAppearance = barStyle
        bar.items = [UINavigationItem(title: "Account")]
        bar.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 32. Expect no result. A text button in a toolbar.
        let archive = UIBarButtonItem(title: "Archive", style: .plain, target: nil, action: nil)
        for state in [UIControl.State.normal, .highlighted] {
            archive.setTitleTextAttributes([
                .foregroundColor: UIColor(hex: "#1C1C1E"),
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
            .foregroundColor: UIColor(hex: "#8A8A8E"),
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

        // 36. Expect no result. The second line of a button. Its title is dark.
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
                .foregroundColor: UIColor(hex: "#595959")
            ])
        )
        expressStyle.background.backgroundColor = UIColor(hex: "#FFFFFF")
        let express = UIButton(configuration: expressStyle).srcLine()

        // 37. Expect no result. The badge on a tab.
        let badgeStyle = UITabBarAppearance()
        badgeStyle.configureWithOpaqueBackground()
        badgeStyle.backgroundColor = UIColor(hex: "#FFFFFF")
        for item in [badgeStyle.stackedLayoutAppearance, badgeStyle.inlineLayoutAppearance, badgeStyle.compactInlineLayoutAppearance] {
            item.normal.badgeBackgroundColor = UIColor(hex: "#0B5FA5")
            item.selected.badgeBackgroundColor = UIColor(hex: "#0B5FA5")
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

        // 38. Expect no result. The hint of an empty search bar.
        let emptySearch = UISearchBar().srcLine()
        emptySearch.searchBarStyle = .minimal
        emptySearch.searchTextField.font = .systemFont(ofSize: 17, weight: .regular)
        emptySearch.searchTextField.backgroundColor = UIColor(hex: "#FFFFFF")
        emptySearch.searchTextField.attributedPlaceholder = NSAttributedString(
            string: "Search orders",
            attributes: [.foregroundColor: UIColor(hex: "#595959")]
        )
        emptySearch.searchTextField.accessibilityLabel = "Search orders"
        emptySearch.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 39. Expect no result. The scope buttons below a search bar.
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
                .foregroundColor: UIColor(hex: "#595959"),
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

        // 41. Expect no result. The message of an empty screen. Its title is dark.
        var emptyStyle = UIContentUnavailableConfiguration.empty()
        emptyStyle.text = "No reviews yet"
        emptyStyle.textProperties.font = .systemFont(ofSize: 20, weight: .bold)
        emptyStyle.textProperties.color = UIColor(hex: "#3D3D3D")
        emptyStyle.secondaryText = "Your reviews appear here"
        emptyStyle.secondaryTextProperties.font = .systemFont(ofSize: 15, weight: .regular)
        emptyStyle.secondaryTextProperties.color = UIColor(hex: "#595959")
        emptyStyle.background.backgroundColor = UIColor(hex: "#FFFFFF")
        let emptyState = UIContentUnavailableView(configuration: emptyStyle).srcLine()
        emptyState.heightAnchor.constraint(equalToConstant: 110).isActive = true
        emptyState.widthAnchor.constraint(equalToConstant: 300).isActive = true

        return [
            row("15. Text box 17pt, 7.00:1. Expect no result", labeled(notesLabel, notes)),
            row("16. Text box 24pt, 3.44:1. Expect no result", labeled(largeNotesLabel, largeNotes)),
            row("17. Text field 24pt, 3.44:1. Expect no result", labeled(postalCodeLabel, postalCode)),
            row("18. Placeholder 17pt, 7.00:1. Expect no result", labeled(cityLabel, city)),
            row("19. Password hint 17pt, 7.00:1. Expect no result", labeled(passwordLabel, password)),
            row("20. Search text 17pt, 7.00:1. Expect no result", search),
            row("21. Link in text 17pt, 7.00:1. Expect no result", policy),
            row("22. Link 20pt bold, 3.44:1. Expect no result", trackOrder),
            row("23. Colored word 17pt, 7.00:1. Expect no result", trial),
            row("24. Colored word 24pt, 3.44:1. Expect no result", total),
            row("25. Filled button 17pt, 6.57:1. Expect no result", pay),
            row("26. Filled button 20pt bold, 3.87:1. Expect no result", checkout),
            row("27. Menu button 17pt, 7.00:1. Expect no result", sort),
            row("28. Segments 13pt, 7.00:1. Expect no result", period),
            row("29. Picker wheel 23pt, 4.48:1. Expect no result", labeled(countryLabel, country)),
            row("30. Tab bar item, 13.96:1. Expect no result", tabs),
            row("31. Bar title 17pt, 7.00:1. Expect no result", bar),
            row("32. Toolbar button 17pt, 16.55:1. Expect no result", toolbar),
            row("33. List row 17pt, 7.00:1. Expect no result. 34. List header 20pt bold, 3.44:1. Expect no result", table),
            row("35. Large bar title 34pt bold, 3.44:1. Expect no result", largeBar),
            row("36. Button subtitle 15pt, 7.00:1. Expect no result", express),
            row("37. Tab badge 13pt, 6.57:1. Expect no result", badgeTabs),
            row("38. Search hint 17pt, 7.00:1. Expect no result", emptySearch),
            row("39. Search scopes 13pt, 5.44:1. Expect no result", scopedSearch),
            row("40. Collection cell 17pt, 7.00:1. Expect no result", collection),
            row("41. Empty state 15pt, 7.00:1. Expect no result", emptyState)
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
        // 42. Expect no result. iOS uses black in light mode and white in dark mode.
        let shipped = UILabel().srcLine()
        shipped.text = "Your order has shipped"
        shipped.font = .systemFont(ofSize: 17, weight: .regular)
        shipped.backgroundColor = .systemBackground

        // 43. Expect no result. The system's own pair of text and background. It is 21:1 in both
        // modes.
        let offers = UILabel().srcLine()
        offers.text = "Weekend offers"
        offers.font = .systemFont(ofSize: 24, weight: .regular)
        offers.textColor = .label
        offers.backgroundColor = .systemBackground

        // 44. Expect no result. The same pair at the smallest size that counts as large text.
        let arrivals = UILabel().srcLine()
        arrivals.text = "New arrivals"
        arrivals.font = .systemFont(ofSize: 14, weight: .bold)
        arrivals.textColor = .label
        arrivals.backgroundColor = .systemBackground

        // 45. Expect no result. The same pair, one point smaller.
        let ending = UILabel().srcLine()
        ending.text = "Ends on Sunday"
        ending.font = .systemFont(ofSize: 13, weight: .bold)
        ending.textColor = .label
        ending.backgroundColor = .systemBackground

        // 46. Expect no result. The same pair in 18pt regular.
        let returns = UILabel().srcLine()
        returns.text = "Free returns"
        returns.font = .systemFont(ofSize: 18, weight: .regular)
        returns.textColor = .label
        returns.backgroundColor = .systemBackground

        // 47. Expect no result. Only the variable has the name of a color. Both colors are
        // fixed.
        let secondaryLabel = UILabel().srcLine()
        secondaryLabel.text = "Updated an hour ago"
        secondaryLabel.font = .systemFont(ofSize: 15, weight: .regular)
        secondaryLabel.textColor = UIColor(hex: "#3D3D3D")
        secondaryLabel.backgroundColor = UIColor(hex: "#FFFFFF")

        // 48. Expect no result. Black and white never change, so the code shows both colors.
        let approved = UILabel().srcLine()
        approved.text = "Card was approved"
        approved.font = .systemFont(ofSize: 17, weight: .regular)
        approved.textColor = .black
        approved.backgroundColor = .white

        // 49. Expect no result. The same, reversed.
        let delivery = UILabel().srcLine()
        delivery.text = "Delivery by noon"
        delivery.font = .systemFont(ofSize: 17, weight: .regular)
        delivery.textColor = .white
        delivery.backgroundColor = .black

        // 50. Expect no result. Only the border and the shadow have these colors. The text has
        // fixed colors.
        let payment = UILabel().srcLine()
        payment.text = "Payment received"
        payment.font = .systemFont(ofSize: 17, weight: .regular)
        payment.textColor = UIColor(hex: "#3D3D3D")
        payment.backgroundColor = UIColor(hex: "#FFFFFF")
        payment.layer.borderColor = UIColor(hex: "#767676").cgColor
        payment.layer.borderWidth = 1
        payment.layer.shadowColor = UIColor.gray.cgColor
        payment.layer.shadowOpacity = 1

        // 51. Expect no result. The name of the color is only a word in the text. Both colors
        // are fixed.
        let shirt = UILabel().srcLine()
        shirt.text = "Pick the gray shirt"
        shirt.font = .systemFont(ofSize: 17, weight: .regular)
        shirt.textColor = UIColor(hex: "#3D3D3D")
        shirt.backgroundColor = UIColor(hex: "#FFFFFF")

        // 52. Expect no result. An icon isn't text. Another rule covers it.
        let truck = UIImageView(image: UIImage(systemName: "truck.box")).srcLine()
        truck.tintColor = .systemGray
        truck.backgroundColor = UIColor(hex: "#FFFFFF")
        truck.isAccessibilityElement = true
        truck.accessibilityTraits = .image
        truck.accessibilityLabel = "Delivery truck"

        // 53. Expect no result. A line isn't text.
        let line = UIView().srcLine()
        line.backgroundColor = .systemGray
        line.heightAnchor.constraint(equalToConstant: 1).isActive = true
        line.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 54. Expect no result. WCAG 1.4.3 doesn't apply to a control that is turned off.
        let soldOut = UIButton(type: .custom).srcLine()
        soldOut.setTitle("Sold out", for: .normal)
        soldOut.setTitleColor(UIColor(hex: "#3D3D3D"), for: .normal)
        soldOut.setTitleColor(.systemGray, for: .disabled)
        soldOut.titleLabel?.font = .systemFont(ofSize: 17, weight: .regular)
        soldOut.backgroundColor = UIColor(hex: "#FFFFFF")
        soldOut.isEnabled = false

        return [
            checkRow("42. Text 17pt, no color set. Expect no result", shipped),
            checkRow("43. Text 24pt. Expect no result", offers),
            checkRow("44. Text 14pt bold. Expect no result", arrivals),
            checkRow("45. Text 13pt bold. Expect no result", ending),
            checkRow("46. Text 18pt. Expect no result", returns),
            checkRow("47. Variable name 15pt. Expect no result", secondaryLabel),
            checkRow("48. Black on white 17pt. Expect no result", approved),
            checkRow("49. White on black 17pt. Expect no result", delivery),
            checkRow("50. Border and shadow 17pt. Expect no result", payment),
            checkRow("51. Color word in the text 17pt. Expect no result", shirt),
            checkRow("52. Icon. Expect no result", truck),
            checkRow("53. Divider line. Expect no result", line),
            checkRow("54. Disabled button 17pt. Expect no result", soldOut)
        ]
    }

    // MARK: - BB40008 and BB40009: the other components that show text

    /// Not here, because UIKit has no setting for the color: the text of a date picker, an
    /// alert, and a context menu.
    private func manualCheckComponentRows() -> [UIView] {
        // 55. Expect no result. A text box with several lines.
        let giftLabel = fieldLabel("Gift message")
        let gift = UITextView().srcLine()
        gift.isScrollEnabled = false
        gift.font = .systemFont(ofSize: 17, weight: .regular)
        gift.textColor = .label
        gift.backgroundColor = .systemBackground
        gift.text = "Happy birthday to you both"
        gift.accessibilityLabel = "Gift message"
        gift.layer.borderColor = UIColor.label.cgColor
        gift.layer.borderWidth = 1
        gift.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 56. Expect no result. The same text box with large text.
        let greetingLabel = fieldLabel("Card greeting")
        let greeting = UITextView().srcLine()
        greeting.isScrollEnabled = false
        greeting.font = .systemFont(ofSize: 24, weight: .regular)
        greeting.textColor = .label
        greeting.backgroundColor = .systemBackground
        greeting.text = "See you very soon"
        greeting.accessibilityLabel = "Card greeting"
        greeting.layer.borderColor = UIColor.label.cgColor
        greeting.layer.borderWidth = 1
        greeting.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 57. Expect no result. Large text that the user typed.
        let phoneLabel = fieldLabel("Phone number")
        let phone = UITextField().srcLine()
        phone.borderStyle = .roundedRect
        phone.font = .systemFont(ofSize: 24, weight: .regular)
        phone.textColor = .label
        phone.backgroundColor = .systemBackground
        phone.text = "555 0100"
        phone.textContentType = .telephoneNumber
        phone.accessibilityLabel = "Phone number"
        phone.widthAnchor.constraint(equalToConstant: 260).isActive = true

        // 58. Expect no result. A placeholder is real text and is not exempt.
        let companyLabel = fieldLabel("Company")
        let company = UITextField().srcLine()
        company.borderStyle = .roundedRect
        company.font = .systemFont(ofSize: 17, weight: .regular)
        company.textColor = .label
        company.backgroundColor = .systemBackground
        company.attributedPlaceholder = NSAttributedString(
            string: "Company name",
            attributes: [.foregroundColor: UIColor.label]
        )
        company.textContentType = .organizationName
        company.accessibilityLabel = "Company"
        company.widthAnchor.constraint(equalToConstant: 260).isActive = true

        // 59. Expect no result. The hint of a password field.
        let repeatLabel = fieldLabel("Repeat password")
        let repeatPassword = UITextField().srcLine()
        repeatPassword.borderStyle = .roundedRect
        repeatPassword.isSecureTextEntry = true
        repeatPassword.font = .systemFont(ofSize: 17, weight: .regular)
        repeatPassword.textColor = .label
        repeatPassword.backgroundColor = .systemBackground
        repeatPassword.attributedPlaceholder = NSAttributedString(
            string: "Same password again",
            attributes: [.foregroundColor: UIColor.label]
        )
        repeatPassword.textContentType = .newPassword
        repeatPassword.accessibilityLabel = "Repeat password"
        repeatPassword.widthAnchor.constraint(equalToConstant: 260).isActive = true

        // 60. Expect no result. The search text. The bar's own field draws it.
        let storeSearch = UISearchBar().srcLine()
        storeSearch.searchBarStyle = .minimal
        storeSearch.searchTextField.font = .systemFont(ofSize: 17, weight: .regular)
        storeSearch.searchTextField.textColor = .label
        storeSearch.searchTextField.backgroundColor = .systemBackground
        storeSearch.text = "Flower shops"
        storeSearch.searchTextField.accessibilityLabel = "Search stores"
        storeSearch.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 61. Expect no result. The link has its own color setting.
        let returnsText = NSMutableAttributedString(
            string: "Read the returns policy first.",
            attributes: [.font: UIFont.systemFont(ofSize: 17, weight: .regular), .foregroundColor: UIColor.label]
        )
        returnsText.addAttribute(.link, value: "https://example.com/returns", range: NSRange(location: 9, length: 14))
        let returnsPolicy = UITextView().srcLine()
        returnsPolicy.isScrollEnabled = false
        returnsPolicy.isEditable = false
        returnsPolicy.backgroundColor = .systemBackground
        returnsPolicy.attributedText = returnsText
        returnsPolicy.linkTextAttributes = [
            .foregroundColor: UIColor.label,
            .underlineStyle: NSUnderlineStyle.single.rawValue
        ]
        returnsPolicy.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 62. Expect no result. A link on its own, in large text.
        let changeOrder = UIButton(type: .custom).srcLine()
        changeOrder.setTitle("Change your order", for: .normal)
        changeOrder.setTitleColor(.label, for: .normal)
        changeOrder.titleLabel?.font = .systemFont(ofSize: 20, weight: .bold)
        changeOrder.backgroundColor = .systemBackground
        changeOrder.accessibilityTraits = .link

        // 63. Expect no result. The last word has its own color setting.
        let offerText = NSMutableAttributedString(
            string: "Your offer ends Thursday",
            attributes: [.font: UIFont.systemFont(ofSize: 17, weight: .regular), .foregroundColor: UIColor.label]
        )
        offerText.addAttribute(.foregroundColor, value: UIColor.label, range: NSRange(location: 16, length: 8))
        let offerEnds = UILabel().srcLine()
        offerEnds.attributedText = offerText
        offerEnds.backgroundColor = .systemBackground

        // 64. Expect no result. The same in large text.
        let savingText = NSMutableAttributedString(
            string: "Save 15 dollars",
            attributes: [.font: UIFont.systemFont(ofSize: 24, weight: .regular), .foregroundColor: UIColor.label]
        )
        savingText.addAttribute(.foregroundColor, value: UIColor.label, range: NSRange(location: 5, length: 10))
        let saving = UILabel().srcLine()
        saving.attributedText = savingText
        saving.backgroundColor = .systemBackground

        // 65. Expect no result. The newer way to make a button. The colors are in its configuration.
        var bookStyle = UIButton.Configuration.filled()
        bookStyle.attributedTitle = AttributedString(
            "Book now",
            attributes: AttributeContainer([.font: UIFont.systemFont(ofSize: 17, weight: .regular)])
        )
        bookStyle.baseForegroundColor = .white
        bookStyle.baseBackgroundColor = .black
        let book = UIButton(configuration: bookStyle).srcLine()

        // 66. Expect no result. The same button with a large title.
        var joinStyle = UIButton.Configuration.filled()
        joinStyle.attributedTitle = AttributedString(
            "Join today",
            attributes: AttributeContainer([.font: UIFont.systemFont(ofSize: 20, weight: .bold)])
        )
        joinStyle.baseForegroundColor = .white
        joinStyle.baseBackgroundColor = .black
        let join = UIButton(configuration: joinStyle).srcLine()

        // 67. Expect no result. A button that opens a menu.
        let sortByPrice = UIButton(type: .custom).srcLine()
        sortByPrice.setTitle("Sort by price", for: .normal)
        sortByPrice.setTitleColor(.label, for: .normal)
        sortByPrice.titleLabel?.font = .systemFont(ofSize: 17, weight: .regular)
        sortByPrice.backgroundColor = .systemBackground
        sortByPrice.menu = UIMenu(children: [
            UIAction(title: "Lowest first") { _ in },
            UIAction(title: "Highest first") { _ in }
        ])
        sortByPrice.showsMenuAsPrimaryAction = true

        // 68. Expect no result. The titles of a segmented control, on a plain track.
        let billing = UISegmentedControl(items: ["Month", "Year"]).srcLine()
        let billingText: [NSAttributedString.Key: Any] = [
            .foregroundColor: UIColor.label,
            .font: UIFont.systemFont(ofSize: 13, weight: .regular)
        ]
        billing.setTitleTextAttributes(billingText, for: .normal)
        billing.setTitleTextAttributes(billingText, for: .selected)
        billing.setBackgroundImage(UIImage(), for: .normal, barMetrics: .default)
        billing.backgroundColor = .systemBackground
        billing.selectedSegmentIndex = 0
        billing.heightAnchor.constraint(equalToConstant: 36).isActive = true
        billing.widthAnchor.constraint(equalToConstant: 200).isActive = true

        // 69. Expect no result. The rows of a picker wheel. iOS draws them at about 23pt, with a
        // gray band behind the chosen one.
        let languageLabel = fieldLabel("Language")
        let language = UIPickerView().srcLine()
        language.dataSource = manualCheckSource
        language.delegate = manualCheckSource
        language.accessibilityLabel = "Language"
        language.backgroundColor = .systemBackground
        language.heightAnchor.constraint(equalToConstant: 120).isActive = true
        language.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 70. Expect no result. The titles of a tab bar.
        let feedTabStyle = UITabBarAppearance()
        feedTabStyle.configureWithOpaqueBackground()
        feedTabStyle.backgroundColor = .systemBackground
        for item in [feedTabStyle.stackedLayoutAppearance, feedTabStyle.inlineLayoutAppearance, feedTabStyle.compactInlineLayoutAppearance] {
            item.normal.titleTextAttributes = [.foregroundColor: UIColor.label]
            item.selected.titleTextAttributes = [.foregroundColor: UIColor.label]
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

        // 71. Expect no result. The title of a navigation bar.
        let messagesBarStyle = UINavigationBarAppearance()
        messagesBarStyle.configureWithOpaqueBackground()
        messagesBarStyle.backgroundColor = .systemBackground
        messagesBarStyle.titleTextAttributes = [
            .foregroundColor: UIColor.label,
            .font: UIFont.systemFont(ofSize: 17, weight: .regular)
        ]
        let messagesBar = UINavigationBar().srcLine()
        messagesBar.standardAppearance = messagesBarStyle
        messagesBar.scrollEdgeAppearance = messagesBarStyle
        messagesBar.items = [UINavigationItem(title: "Messages")]
        messagesBar.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 72. Expect no result. A text button in a toolbar.
        let edit = UIBarButtonItem(title: "Edit", style: .plain, target: nil, action: nil)
        for state in [UIControl.State.normal, .highlighted] {
            edit.setTitleTextAttributes([
                .foregroundColor: UIColor.label,
                .font: UIFont.systemFont(ofSize: 17, weight: .regular)
            ], for: state)
        }
        let editToolbarStyle = UIToolbarAppearance()
        editToolbarStyle.configureWithOpaqueBackground()
        editToolbarStyle.backgroundColor = .systemBackground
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
        trips.backgroundColor = .systemBackground
        trips.heightAnchor.constraint(equalToConstant: 110).isActive = true
        trips.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 75. Expect no result. The large title of a navigation bar.
        let albumsBarStyle = UINavigationBarAppearance()
        albumsBarStyle.configureWithOpaqueBackground()
        albumsBarStyle.backgroundColor = .systemBackground
        albumsBarStyle.largeTitleTextAttributes = [
            .foregroundColor: UIColor.label,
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

        // 76. Expect no result. The second line of a button. Its title is dark.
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
                .foregroundColor: UIColor.label
            ])
        )
        standardStyle.background.backgroundColor = .systemBackground
        let standard = UIButton(configuration: standardStyle).srcLine()

        // 77. Expect no result. The badge on a tab.
        let dealsTabStyle = UITabBarAppearance()
        dealsTabStyle.configureWithOpaqueBackground()
        dealsTabStyle.backgroundColor = .systemBackground
        for item in [dealsTabStyle.stackedLayoutAppearance, dealsTabStyle.inlineLayoutAppearance, dealsTabStyle.compactInlineLayoutAppearance] {
            item.normal.badgeBackgroundColor = .black
            item.selected.badgeBackgroundColor = .black
            for state in [item.normal, item.selected] {
                state.badgeTextAttributes = [
                    .foregroundColor: UIColor.white,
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

        // 78. Expect no result. The hint of an empty search bar.
        let recipeSearch = UISearchBar().srcLine()
        recipeSearch.searchBarStyle = .minimal
        recipeSearch.searchTextField.font = .systemFont(ofSize: 17, weight: .regular)
        recipeSearch.searchTextField.backgroundColor = .systemBackground
        recipeSearch.searchTextField.attributedPlaceholder = NSAttributedString(
            string: "Search recipes",
            attributes: [.foregroundColor: UIColor.label]
        )
        recipeSearch.searchTextField.accessibilityLabel = "Search recipes"
        recipeSearch.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 79. Expect no result. The scope buttons below a search bar.
        let drinkSearch = UISearchBar().srcLine()
        drinkSearch.searchBarStyle = .minimal
        drinkSearch.searchTextField.textColor = .label
        drinkSearch.searchTextField.backgroundColor = .systemBackground
        drinkSearch.text = "Coffee"
        drinkSearch.searchTextField.accessibilityLabel = "Search by type"
        drinkSearch.scopeButtonTitles = ["Drinks", "Snacks"]
        drinkSearch.showsScopeBar = true
        for state in [UIControl.State.normal, .selected] {
            drinkSearch.setScopeBarButtonTitleTextAttributes([
                .foregroundColor: UIColor.label,
                .font: UIFont.systemFont(ofSize: 13, weight: .regular)
            ], for: state)
        }
        drinkSearch.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // The collection for row 80. The color of its cell is in the collection's methods below.
        var cardListStyle = UICollectionLayoutListConfiguration(appearance: .plain)
        cardListStyle.backgroundColor = .systemBackground
        let travelCards = UICollectionView(
            frame: .zero,
            collectionViewLayout: UICollectionViewCompositionalLayout.list(using: cardListStyle)
        ).srcLine()
        travelCards.register(UICollectionViewListCell.self, forCellWithReuseIdentifier: "cell")
        travelCards.dataSource = manualCheckSource
        travelCards.isScrollEnabled = false
        travelCards.backgroundColor = .systemBackground
        travelCards.heightAnchor.constraint(equalToConstant: 60).isActive = true
        travelCards.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 81. Expect no result. The message of an empty screen. Its title is dark.
        var noPhotosStyle = UIContentUnavailableConfiguration.empty()
        noPhotosStyle.text = "No photos yet"
        noPhotosStyle.textProperties.font = .systemFont(ofSize: 20, weight: .bold)
        noPhotosStyle.textProperties.color = .label
        noPhotosStyle.secondaryText = "Your photos appear here"
        noPhotosStyle.secondaryTextProperties.font = .systemFont(ofSize: 15, weight: .regular)
        noPhotosStyle.secondaryTextProperties.color = .label
        noPhotosStyle.background.backgroundColor = .systemBackground
        let noPhotos = UIContentUnavailableView(configuration: noPhotosStyle).srcLine()
        noPhotos.heightAnchor.constraint(equalToConstant: 110).isActive = true
        noPhotos.widthAnchor.constraint(equalToConstant: 300).isActive = true

        return [
            checkRow("55. Text box 17pt. Expect no result", labeled(giftLabel, gift)),
            checkRow("56. Text box 24pt. Expect no result", labeled(greetingLabel, greeting)),
            checkRow("57. Text field 24pt. Expect no result", labeled(phoneLabel, phone)),
            checkRow("58. Placeholder 17pt. Expect no result", labeled(companyLabel, company)),
            checkRow("59. Password hint 17pt. Expect no result", labeled(repeatLabel, repeatPassword)),
            checkRow("60. Search text 17pt. Expect no result", storeSearch),
            checkRow("61. Link in text 17pt. Expect no result", returnsPolicy),
            checkRow("62. Link 20pt bold. Expect no result", changeOrder),
            checkRow("63. Colored word 17pt. Expect no result", offerEnds),
            checkRow("64. Colored word 24pt. Expect no result", saving),
            checkRow("65. Filled button 17pt. Expect no result", book),
            checkRow("66. Filled button 20pt bold. Expect no result", join),
            checkRow("67. Menu button 17pt. Expect no result", sortByPrice),
            checkRow("68. Segments 13pt. Expect no result", billing),
            checkRow("69. Picker wheel 23pt. Expect no result", labeled(languageLabel, language)),
            checkRow("70. Tab bar item. Expect no result", feedTabs),
            checkRow("71. Bar title 17pt. Expect no result", messagesBar),
            checkRow("72. Toolbar button 17pt. Expect no result", editToolbar),
            checkRow("73. List row 17pt. Expect no result. 74. List header 20pt bold. Expect no result", trips),
            checkRow("75. Large bar title 34pt bold. Expect no result", albumsBar),
            checkRow("76. Button subtitle 15pt. Expect no result", standard),
            checkRow("77. Tab badge 13pt. Expect no result", dealsTabs),
            checkRow("78. Search hint 17pt. Expect no result", recipeSearch),
            checkRow("79. Search scopes 13pt. Expect no result", drinkSearch),
            checkRow("80. Collection cell 17pt. Expect no result", travelCards),
            checkRow("81. Empty state 15pt. Expect no result", noPhotos)
        ]
    }

    // MARK: - BB40022 and BB40024: text that passes

    private func sizeTextRows() -> [UIView] {
        // 82. Expect BB40024. Standard text needs 4.5:1.
        let poolHours = UILabel().srcLine()
        poolHours.text = "The pool closes at ten"
        poolHours.font = .systemFont(ofSize: 17, weight: .regular)
        poolHours.textColor = UIColor(hex: "#767676")
        poolHours.backgroundColor = UIColor(hex: "#FFFFFF")

        // 83. Expect BB40022. From 18pt, text is large and needs only 3:1.
        let timetable = UILabel().srcLine()
        timetable.text = "Class timetable"
        timetable.font = .systemFont(ofSize: 18, weight: .regular)
        timetable.textColor = UIColor(hex: "#949494")
        timetable.backgroundColor = UIColor(hex: "#FFFFFF")

        // 84. Expect BB40024. Bold text is large from 14pt. This is one point smaller.
        let towels = UILabel().srcLine()
        towels.text = "Towels are free"
        towels.font = .systemFont(ofSize: 13, weight: .bold)
        towels.textColor = UIColor(hex: "#767676")
        towels.backgroundColor = UIColor(hex: "#FFFFFF")

        // 85. Expect BB40022. The smallest bold text that is large.
        let holidays = UILabel().srcLine()
        holidays.text = "Open on holidays"
        holidays.font = .systemFont(ofSize: 14, weight: .bold)
        holidays.textColor = UIColor(hex: "#949494")
        holidays.backgroundColor = UIColor(hex: "#FFFFFF")

        // 86. Expect BB40022. Heavy is bolder than bold, so 14pt is large text.
        let beginners = UILabel().srcLine()
        beginners.text = "Beginners are welcome"
        beginners.font = .systemFont(ofSize: 14, weight: .heavy)
        beginners.textColor = UIColor(hex: "#949494")
        beginners.backgroundColor = UIColor(hex: "#FFFFFF")

        // 87. Expect BB40024. The size comes from a text style.
        let mat = UILabel().srcLine()
        mat.text = "Bring your own mat"
        mat.font = .preferredFont(forTextStyle: .body)
        mat.textColor = UIColor(hex: "#767676")
        mat.backgroundColor = UIColor(hex: "#FFFFFF")

        // 88. Expect BB40022. The size comes from a text style.
        let winterCourse = UILabel().srcLine()
        winterCourse.text = "Winter course"
        winterCourse.font = .preferredFont(forTextStyle: .title1)
        winterCourse.textColor = UIColor(hex: "#949494")
        winterCourse.backgroundColor = UIColor(hex: "#FFFFFF")

        // 89. Expect BB40022. A font from its name and size.
        let swim = UILabel().srcLine()
        swim.text = "Swim with us"
        swim.font = UIFont(name: "Georgia", size: 18)
        swim.textColor = UIColor(hex: "#949494")
        swim.backgroundColor = UIColor(hex: "#FFFFFF")

        // 90. Expect BB40024. The background is darker than the text.
        let lightsOff = UILabel().srcLine()
        lightsOff.text = "Lights go off at eleven"
        lightsOff.font = .systemFont(ofSize: 17, weight: .regular)
        lightsOff.textColor = UIColor(hex: "#8E8E93")
        lightsOff.backgroundColor = UIColor(hex: "#1C1C1E")

        // 91. Expect BB40022. The background is darker than the text.
        let nightSession = UILabel().srcLine()
        nightSession.text = "Night session"
        nightSession.font = .systemFont(ofSize: 24, weight: .regular)
        nightSession.textColor = UIColor(hex: "#6C6C70")
        nightSession.backgroundColor = UIColor(hex: "#1C1C1E")

        // 92. Expect no result. Nobody can see this text, so there is nothing to pass.
        let updated = UILabel().srcLine()
        updated.text = "Updated by the coach"
        updated.font = .systemFont(ofSize: 17, weight: .regular)
        updated.textColor = UIColor(hex: "#595959")
        updated.backgroundColor = UIColor(hex: "#FFFFFF")
        updated.alpha = 0

        return [
            row("82. Text 17pt. Expect BB40024", poolHours),
            row("83. Text 18pt. Expect BB40022", timetable),
            row("84. Text 13pt bold. Expect BB40024", towels),
            row("85. Text 14pt bold. Expect BB40022", holidays),
            row("86. Text 14pt heavy. Expect BB40022", beginners),
            row("87. Body style 17pt. Expect BB40024", mat),
            row("88. Title style 28pt. Expect BB40022", winterCourse),
            row("89. Custom font 18pt. Expect BB40022", swim),
            row("90. Light on dark 17pt. Expect BB40024", lightsOff),
            row("91. Light on dark 24pt. Expect BB40022", nightSession),
            row("92. Invisible text 17pt. Expect no result", updated)
        ]
    }

    // MARK: - BB40022 and BB40024: the other components that show text

    private func sizeComponentRows() -> [UIView] {
        // 93. Expect BB40022. The hint of an empty field takes the size of the field.
        let firstNameLabel = fieldLabel("First name")
        let firstName = UITextField().srcLine()
        firstName.borderStyle = .roundedRect
        firstName.font = .systemFont(ofSize: 24, weight: .regular)
        firstName.textColor = UIColor(hex: "#3D3D3D")
        firstName.backgroundColor = UIColor(hex: "#FFFFFF")
        firstName.attributedPlaceholder = NSAttributedString(
            string: "As on your card",
            attributes: [.foregroundColor: UIColor(hex: "#595959")]
        )
        firstName.textContentType = .givenName
        firstName.accessibilityLabel = "First name"
        firstName.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 94. Expect BB40022. The hint of a password field.
        let clubPasswordLabel = fieldLabel("Club password")
        let clubPassword = UITextField().srcLine()
        clubPassword.borderStyle = .roundedRect
        clubPassword.isSecureTextEntry = true
        clubPassword.font = .systemFont(ofSize: 24, weight: .regular)
        clubPassword.textColor = UIColor(hex: "#3D3D3D")
        clubPassword.backgroundColor = UIColor(hex: "#FFFFFF")
        clubPassword.attributedPlaceholder = NSAttributedString(
            string: "Your password",
            attributes: [.foregroundColor: UIColor(hex: "#595959")]
        )
        clubPassword.textContentType = .password
        clubPassword.accessibilityLabel = "Club password"
        clubPassword.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 95. Expect BB40022. The search text. The bar's own field draws it.
        let classSearch = UISearchBar().srcLine()
        classSearch.searchBarStyle = .minimal
        classSearch.searchTextField.font = .systemFont(ofSize: 20, weight: .regular)
        classSearch.searchTextField.backgroundColor = UIColor(hex: "#FFFFFF")
        classSearch.searchTextField.textColor = UIColor(hex: "#595959")
        classSearch.text = "Yoga for two"
        classSearch.searchTextField.accessibilityLabel = "Search classes"
        classSearch.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 96. Expect BB40022. The hint of an empty search bar.
        let coachSearch = UISearchBar().srcLine()
        coachSearch.searchBarStyle = .minimal
        coachSearch.searchTextField.font = .systemFont(ofSize: 20, weight: .regular)
        coachSearch.searchTextField.backgroundColor = UIColor(hex: "#FFFFFF")
        coachSearch.searchTextField.attributedPlaceholder = NSAttributedString(
            string: "Search coaches",
            attributes: [.foregroundColor: UIColor(hex: "#595959")]
        )
        coachSearch.searchTextField.accessibilityLabel = "Search coaches"
        coachSearch.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 97. Expect BB40022. Only the link has this color. The rest of the sentence is dark.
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
            .foregroundColor: UIColor(hex: "#595959"),
            .underlineStyle: NSUnderlineStyle.single.rawValue
        ]
        houseRules.widthAnchor.constraint(equalToConstant: 320).isActive = true

        // 98. Expect BB40024. A link on its own, in standard text.
        let findClub = UIButton(type: .custom).srcLine()
        findClub.setTitle("Find a club near you", for: .normal)
        findClub.setTitleColor(UIColor(hex: "#595959"), for: .normal)
        findClub.titleLabel?.font = .systemFont(ofSize: 17, weight: .regular)
        findClub.backgroundColor = UIColor(hex: "#FFFFFF")
        findClub.accessibilityTraits = .link

        // 99. Expect BB40022. A button that opens a menu.
        let level = UIButton(type: .custom).srcLine()
        level.setTitle("Choose a level", for: .normal)
        level.setTitleColor(UIColor(hex: "#595959"), for: .normal)
        level.titleLabel?.font = .systemFont(ofSize: 20, weight: .bold)
        level.backgroundColor = UIColor(hex: "#FFFFFF")
        level.menu = UIMenu(children: [
            UIAction(title: "Easy") { _ in },
            UIAction(title: "Hard") { _ in }
        ])
        level.showsMenuAsPrimaryAction = true

        // 100. Expect BB40022. The second line of a button. Its title is dark.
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
                .foregroundColor: UIColor(hex: "#595959")
            ])
        )
        dayPassStyle.background.backgroundColor = UIColor(hex: "#FFFFFF")
        let dayPass = UIButton(configuration: dayPassStyle).srcLine()

        // 101. Expect BB40022. The titles of a segmented control, on a white track.
        let duration = UISegmentedControl(items: ["Short", "Long"]).srcLine()
        let durationText: [NSAttributedString.Key: Any] = [
            .foregroundColor: UIColor(hex: "#595959"),
            .font: UIFont.systemFont(ofSize: 14, weight: .bold)
        ]
        duration.setTitleTextAttributes(durationText, for: .normal)
        duration.setTitleTextAttributes(durationText, for: .selected)
        duration.setBackgroundImage(UIImage(), for: .normal, barMetrics: .default)
        duration.backgroundColor = UIColor(hex: "#FFFFFF")
        duration.selectedSegmentIndex = 0
        duration.heightAnchor.constraint(greaterThanOrEqualToConstant: 44).isActive = true
        duration.widthAnchor.constraint(equalToConstant: 200).isActive = true

        // 102. Expect BB40022. The scope buttons below a search bar.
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
                .foregroundColor: UIColor(hex: "#595959"),
                .font: UIFont.systemFont(ofSize: 14, weight: .bold)
            ], for: state)
        }
        kindSearch.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 103. Expect BB40022. The chosen tab. iOS draws the title of the other tab in a color of
        // its own.
        let trainingTabsStyle = UITabBarAppearance()
        trainingTabsStyle.configureWithOpaqueBackground()
        trainingTabsStyle.backgroundColor = UIColor(hex: "#FFFFFF")
        for item in [trainingTabsStyle.stackedLayoutAppearance, trainingTabsStyle.inlineLayoutAppearance, trainingTabsStyle.compactInlineLayoutAppearance] {
            item.normal.titleTextAttributes = [
                .foregroundColor: UIColor(hex: "#1C1C1E"),
                .font: UIFont.systemFont(ofSize: 14, weight: .bold)
            ]
            item.selected.titleTextAttributes = [
                .foregroundColor: UIColor(hex: "#1C1C1E"),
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

        // 104. Expect BB40022. The badge on a tab.
        let clubTabsStyle = UITabBarAppearance()
        clubTabsStyle.configureWithOpaqueBackground()
        clubTabsStyle.backgroundColor = UIColor(hex: "#FFFFFF")
        for item in [clubTabsStyle.stackedLayoutAppearance, clubTabsStyle.inlineLayoutAppearance, clubTabsStyle.compactInlineLayoutAppearance] {
            for state in [item.normal, item.selected] {
                state.badgeBackgroundColor = UIColor(hex: "#0B5FA5")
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

        // 105. Expect BB40022. The title of a navigation bar.
        let planBarStyle = UINavigationBarAppearance()
        planBarStyle.configureWithOpaqueBackground()
        planBarStyle.backgroundColor = UIColor(hex: "#FFFFFF")
        planBarStyle.titleTextAttributes = [
            .foregroundColor: UIColor(hex: "#595959"),
            .font: UIFont.systemFont(ofSize: 20, weight: .bold)
        ]
        let planBar = UINavigationBar().srcLine()
        planBar.standardAppearance = planBarStyle
        planBar.scrollEdgeAppearance = planBarStyle
        planBar.items = [UINavigationItem(title: "Training plan")]
        planBar.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 106. Expect BB40022. A text button in a toolbar. iOS lightens a pure gray here, so this
        // one is slightly blue.
        let pause = UIBarButtonItem(title: "Pause", style: .plain, target: nil, action: nil)
        for state in [UIControl.State.normal, .highlighted] {
            pause.setTitleTextAttributes([
                .foregroundColor: UIColor(hex: "#1C1C1E"),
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

        // 107. Expect BB40022. A row of a table.
        // 108. Expect BB40024. The header above it. Both are in the class at the end of this file.
        let workouts = UITableView(frame: .zero, style: .plain).srcLine()
        workouts.dataSource = sizeSource
        workouts.delegate = sizeSource
        workouts.isScrollEnabled = false
        workouts.backgroundColor = UIColor(hex: "#FFFFFF")
        workouts.heightAnchor.constraint(equalToConstant: 120).isActive = true
        workouts.widthAnchor.constraint(equalToConstant: 300).isActive = true

        // 109. Expect BB40022. A cell of a collection view. It is in the class at the end of this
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

        // 110. Expect BB40022. The title of an empty screen. Its message is dark.
        var noWorkoutsStyle = UIContentUnavailableConfiguration.empty()
        noWorkoutsStyle.text = "No workouts yet"
        noWorkoutsStyle.textProperties.font = .systemFont(ofSize: 22, weight: .bold)
        noWorkoutsStyle.textProperties.color = UIColor(hex: "#595959")
        noWorkoutsStyle.secondaryText = "Your workouts appear here"
        noWorkoutsStyle.secondaryTextProperties.font = .systemFont(ofSize: 15, weight: .regular)
        noWorkoutsStyle.secondaryTextProperties.color = UIColor(hex: "#3D3D3D")
        noWorkoutsStyle.background.backgroundColor = UIColor(hex: "#FFFFFF")
        let noWorkouts = UIContentUnavailableView(configuration: noWorkoutsStyle).srcLine()
        noWorkouts.heightAnchor.constraint(equalToConstant: 110).isActive = true
        noWorkouts.widthAnchor.constraint(equalToConstant: 300).isActive = true

        return [
            row("93. Placeholder 24pt. Expect BB40022", labeled(firstNameLabel, firstName)),
            row("94. Password hint 24pt. Expect BB40022", labeled(clubPasswordLabel, clubPassword)),
            row("95. Search text 20pt. Expect BB40022", classSearch),
            row("96. Search hint 20pt. Expect BB40022", coachSearch),
            row("97. Link in text 24pt. Expect BB40022", houseRules),
            row("98. Link 17pt. Expect BB40024", findClub),
            row("99. Menu button 20pt bold. Expect BB40022", level),
            row("100. Button subtitle 18pt. Expect BB40022", dayPass),
            row("101. Segments 14pt bold. Expect BB40022", duration),
            row("102. Search scopes 14pt bold. Expect BB40022", kindSearch),
            row("103. Tab bar item 14pt bold. Expect BB40022", trainingTabs),
            row("104. Tab badge 14pt bold. Expect BB40022", clubTabs),
            row("105. Bar title 20pt bold. Expect BB40022", planBar),
            row("106. Toolbar button 20pt bold. Expect BB40022", pauseBar),
            row("107. Table row 24pt. Expect BB40022. 108. Table header 13pt. Expect BB40024", workouts),
            row("109. Collection cell 24pt. Expect BB40022", sports),
            row("110. Empty state 22pt bold. Expect BB40022", noWorkouts)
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

    /// The caption above each sample is itself high-contrast, so the
    /// scaffolding of the fixture never becomes a finding.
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

extension AccessibleTextContrastPassViewController: UIPickerViewDataSource, UIPickerViewDelegate {
    func numberOfComponents(in pickerView: UIPickerView) -> Int { 1 }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int { 1 }

    func pickerView(_ pickerView: UIPickerView, attributedTitleForRow row: Int, forComponent component: Int) -> NSAttributedString? {
        NSAttributedString(string: "Canada", attributes: [.foregroundColor: UIColor(hex: "#6E6E73")])
    }
}

// MARK: - The table (rows 33 and 34)

extension AccessibleTextContrastPassViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { 1 }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        // 33. Expect no result. A row of a table.
        let cell = UITableViewCell(style: .default, reuseIdentifier: nil).srcLine()
        var content = cell.defaultContentConfiguration()
        content.text = "Home address"
        content.textProperties.font = .systemFont(ofSize: 17, weight: .regular)
        content.textProperties.color = UIColor(hex: "#595959")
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
        content.textProperties.color = UIColor(hex: "#8A8A8E")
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

extension AccessibleTextContrastPassViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int { 1 }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        // 40. Expect no result. A cell of a collection view.
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath).srcLine()
        var content = UIListContentConfiguration.cell()
        content.text = "Gift cards"
        content.textProperties.font = .systemFont(ofSize: 17, weight: .regular)
        content.textProperties.color = UIColor(hex: "#595959")
        cell.contentConfiguration = content
        cell.backgroundColor = UIColor(hex: "#FFFFFF")
        return cell
    }
}

extension UIColor {
    /// Fixed sRGB from a hex string. Deliberately NOT a dynamic or system
    /// colour, so every ratio in these fixtures is deterministic and does
    /// not shift with appearance or accessibility settings.
    convenience init(hex: String) {
        var s = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        if s.hasPrefix("#") { s.removeFirst() }
        var value: UInt64 = 0
        Scanner(string: s).scanHexInt64(&value)
        let r = CGFloat((value & 0xFF0000) >> 16) / 255
        let g = CGFloat((value & 0x00FF00) >> 8) / 255
        let b = CGFloat(value & 0x0000FF) / 255
        self.init(red: r, green: g, blue: b, alpha: 1)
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
        NSAttributedString(string: "Spanish", attributes: [.foregroundColor: UIColor.label])
    }
}

// MARK: - The table of BB40008 and BB40009 (rows 73 and 74)

extension ManualCheckSource: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { 1 }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        // 73. Expect no result. A row of a table.
        let cell = UITableViewCell(style: .default, reuseIdentifier: nil).srcLine()
        var content = cell.defaultContentConfiguration()
        content.text = "Paris in spring"
        content.textProperties.font = .systemFont(ofSize: 17, weight: .regular)
        content.textProperties.color = .label
        cell.contentConfiguration = content
        cell.backgroundColor = .systemBackground
        return cell
    }

    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        // 74. Expect no result. The header above the rows.
        let header = UITableViewHeaderFooterView(reuseIdentifier: nil).srcLine()
        var content = header.defaultContentConfiguration()
        content.text = "Recent trips"
        content.textProperties.font = .systemFont(ofSize: 20, weight: .bold)
        content.textProperties.color = .label
        header.contentConfiguration = content
        var background = UIBackgroundConfiguration.clear()
        background.backgroundColor = .systemBackground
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
        // 80. Expect no result. A cell of a collection view.
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath).srcLine()
        var content = UIListContentConfiguration.cell()
        content.text = "Travel cards"
        content.textProperties.font = .systemFont(ofSize: 17, weight: .regular)
        content.textProperties.color = .label
        cell.contentConfiguration = content
        cell.backgroundColor = .systemBackground
        return cell
    }
}

// MARK: - The table and the collection of BB40022 and BB40024 (rows 107, 108, and 109)

/// Gives the table and the collection of rows 107, 108, and 109 their content.
private final class SizeSource: NSObject, UITableViewDataSource, UITableViewDelegate, UICollectionViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { 1 }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        // 107. Expect BB40022. A row of a table.
        let cell = UITableViewCell(style: .default, reuseIdentifier: nil).srcLine()
        var content = cell.defaultContentConfiguration()
        content.text = "Stretching"
        content.textProperties.font = .systemFont(ofSize: 24, weight: .regular)
        content.textProperties.color = UIColor(hex: "#595959")
        cell.contentConfiguration = content
        cell.backgroundColor = UIColor(hex: "#FFFFFF")
        return cell
    }

    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        // 108. Expect BB40024. The header above the row.
        let header = UITableViewHeaderFooterView(reuseIdentifier: nil).srcLine()
        var content = header.defaultContentConfiguration()
        content.text = "Before you start"
        content.textProperties.font = .systemFont(ofSize: 13, weight: .regular)
        content.textProperties.color = UIColor(hex: "#595959")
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
        // 109. Expect BB40022. A cell of a collection view.
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "sport", for: indexPath).srcLine()
        var content = UIListContentConfiguration.cell()
        content.text = "Table tennis"
        content.textProperties.font = .systemFont(ofSize: 24, weight: .regular)
        content.textProperties.color = UIColor(hex: "#595959")
        cell.contentConfiguration = content
        cell.backgroundColor = UIColor(hex: "#FFFFFF")
        return cell
    }
}
