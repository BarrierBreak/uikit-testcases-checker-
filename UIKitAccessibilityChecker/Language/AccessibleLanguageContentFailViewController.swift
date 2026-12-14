//
//  AccessibleIncorrectLanguageFailViewController.swift
//  A11yInspect – UIKit fixtures
//
//  FAIL fixtures for "Incorrect language attribute provided for content".
//  WCAG 2.1 SC 3.1.2 Language of Parts (Level AA).
//
//  Rule: when content declares its language, the declared language must match
//  the language the content is actually written in, and must be a valid
//  BCP-47 code. A wrong code makes VoiceOver switch to the wrong voice, which
//  is often worse than no code at all.
//  In UIKit the language is declared with:
//    • view.accessibilityLanguage = "<BCP-47 code>"           (whole element)
//    • NSAttributedString.Key.accessibilitySpeechLanguage      (a part of the text)
//
//  In this file every element DOES declare a language, but it is the wrong one
//  (or not a valid code).
//
//  All elements are on THIS screen and visible at launch (no menu, no
//  navigation), so one scan of the screen finds all of them.
//
//  Elements covered (8):
//    ILANG-FAIL-01  UILabel        Hindi text     declared "en-US"           → Fail (should be "hi-IN")
//    ILANG-FAIL-02  UILabel        French text    declared "es-ES"           → Fail (should be "fr-FR")
//    ILANG-FAIL-03  UIButton       Spanish text   declared "fr-FR"           → Fail (should be "es-ES")
//    ILANG-FAIL-04  UITextField    Arabic text    declared "he-IL"           → Fail (should be "ar-SA")
//    ILANG-FAIL-05  UITextView     English sentence; Japanese part declared
//                                  "zh-CN"                                   → Fail (should be "ja-JP")
//    ILANG-FAIL-06  Custom UIView  German text    declared "german"
//                                  (not a valid BCP-47 code)                 → Fail (should be "de-DE")
//    ILANG-FAIL-07  UILabel        English text   declared "hi-IN"           → Fail (should be "en-US" or none)
//    ILANG-CTRL-08  UILabel        French text    declared "fr-FR" (correct) → no row
//
 
import UIKit
 
final class AccessibleLanguageContentFailViewController: UIViewController {
 
    private let stack = UIStackView()
 
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "IncorrectLanguageFail"
        view.backgroundColor = .systemBackground
        view.accessibilityIdentifier = "AccessibleIncorrectLanguageFail.root"
 
        stack.axis = .vertical
        stack.alignment = .fill
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
 
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            stack.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20),
            stack.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20)
        ])
 
        // 01 — Hindi label.
        // ❌ FAIL: declared as English ("en-US").
        stack.addArrangedSubview(makeLabel("नमस्ते, आपका स्वागत है", id: "ILANG-FAIL-01", language: "en-US"))
 
        // 02 — French label.
        // ❌ FAIL: declared as Spanish ("es-ES").
        stack.addArrangedSubview(makeLabel("Bienvenue dans votre compte", id: "ILANG-FAIL-02", language: "es-ES"))
 
        // 03 — Spanish button.
        // ❌ FAIL: declared as French ("fr-FR").
        var config = UIButton.Configuration.filled()
        // A full phrase, not the single word "Continuar": one word is too short for
        // language detection and is read as French, which hides this failure.
        config.title = "Continuar con el pago"
        let continueButton = UIButton(configuration: config)
        continueButton.accessibilityLanguage = "fr-FR"
        continueButton.accessibilityIdentifier = "ILANG-FAIL-03"
        stack.addArrangedSubview(continueButton)
 
        // 04 — Arabic text field placeholder.
        // ❌ FAIL: declared as Hebrew ("he-IL").
        let search = UITextField()
        search.placeholder = "ابحث هنا"
        search.textAlignment = .right
        search.borderStyle = .roundedRect
        search.font = .preferredFont(forTextStyle: .body)
        search.adjustsFontForContentSizeCategory = true
        search.accessibilityLanguage = "he-IL"
        search.accessibilityIdentifier = "ILANG-FAIL-04"
        stack.addArrangedSubview(search)
 
        // 05 — English sentence containing a Japanese phrase.
        // ❌ FAIL: the Japanese part is declared as Chinese ("zh-CN").
        let sentence = "Say ありがとう to thank someone."
        let attributed = NSMutableAttributedString(
            string: sentence,
            attributes: [.font: UIFont.preferredFont(forTextStyle: .body),
                         .foregroundColor: UIColor.label]
        )
        let japaneseRange = (sentence as NSString).range(of: "ありがとう")
        attributed.addAttribute(.accessibilitySpeechLanguage, value: "zh-CN", range: japaneseRange)
 
        let textView = UITextView()
        textView.attributedText = attributed
        textView.adjustsFontForContentSizeCategory = true
        textView.isEditable = false
        textView.isScrollEnabled = false
        textView.backgroundColor = .clear
        textView.textContainerInset = .zero
        textView.textContainer.lineFragmentPadding = 0
        textView.accessibilityIdentifier = "ILANG-FAIL-05"
        stack.addArrangedSubview(textView)
 
        // 06 — Custom view with a German accessibility label.
        // ❌ FAIL: "german" is not a valid BCP-47 language code.
        stack.addArrangedSubview(makeStatusBadge(language: "german", id: "ILANG-FAIL-06"))
 
        // 07 — English label.
        // ❌ FAIL: English content declared as Hindi ("hi-IN").
        stack.addArrangedSubview(makeLabel("Your order has been placed", id: "ILANG-FAIL-07", language: "hi-IN"))
 
        // 08 — Control: French label with the correct code. Not a failure.
        stack.addArrangedSubview(makeLabel("Merci pour votre commande", id: "ILANG-CTRL-08", language: "fr-FR"))
    }
 
    // MARK: - Helpers
 
    private func makeLabel(_ text: String, id: String,
                           style: UIFont.TextStyle = .body,
                           language: String? = nil) -> UILabel {
        let label = UILabel()
        label.text = text
        label.font = .preferredFont(forTextStyle: style)
        label.adjustsFontForContentSizeCategory = true
        label.numberOfLines = 0
        label.accessibilityLanguage = language
        label.accessibilityIdentifier = id
        return label
    }
 
    /// A small status badge: icon + German text, exposed as one element.
    private func makeStatusBadge(language: String, id: String) -> UIView {
        let badge = UIView()
        badge.backgroundColor = .secondarySystemBackground
        badge.layer.cornerRadius = 10
        badge.isAccessibilityElement = true
        badge.accessibilityLabel = "Bestellung versandt"
        badge.accessibilityLanguage = language
        badge.accessibilityIdentifier = id
 
        let icon = UIImageView(image: UIImage(systemName: "shippingbox.fill"))
        icon.tintColor = .label
        let text = UILabel()
        text.text = "Bestellung versandt"
        text.font = .preferredFont(forTextStyle: .body)
        text.adjustsFontForContentSizeCategory = true
        text.numberOfLines = 0
 
        let row = UIStackView(arrangedSubviews: [icon, text])
        row.spacing = 10
        row.alignment = .center
        row.translatesAutoresizingMaskIntoConstraints = false
        badge.addSubview(row)
 
        NSLayoutConstraint.activate([
            icon.widthAnchor.constraint(equalToConstant: 24),
            icon.heightAnchor.constraint(equalToConstant: 24),
            row.topAnchor.constraint(equalTo: badge.topAnchor, constant: 12),
            row.bottomAnchor.constraint(equalTo: badge.bottomAnchor, constant: -12),
            row.leadingAnchor.constraint(equalTo: badge.leadingAnchor, constant: 12),
            row.trailingAnchor.constraint(equalTo: badge.trailingAnchor, constant: -12)
        ])
        return badge
    }
}
 
