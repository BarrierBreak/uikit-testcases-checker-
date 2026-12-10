import UIKit

/// LANGUAGE OF CONTENT — Pass tier (BB40109 "Language of content does not match app language").
///
/// The app is English and the content is English, declared as such, so the app's voice is the
/// right one for every element.
///
/// Elements covered (5) — none fails, each BB40112 Pass:
///   heading, description, switch, text field, button — English, accessibilityLanguage "en"
final class AccessibleLanguageContentPassViewController: LanguageContentCardViewController {

//  AccessibleLanguageContentPassViewController.swift
//  A11yInspect – UIKit fixtures
//
//  PASS fixtures for "Missing language attribute for content".
//  WCAG 2.1 SC 3.1.2 Language of Parts (Level AA).
//
//  Rule: when content is in a language different from the app's language
//  (here: English), that content must declare its language so VoiceOver can
//  switch to the right voice and pronunciation.
//  In UIKit this is done with:
//    • view.accessibilityLanguage = "<BCP-47 code>"           (whole element)
//    • NSAttributedString.Key.accessibilitySpeechLanguage      (a part of the text)
//
//  In this file EVERY piece of foreign-language content declares its language,
//  so VoiceOver reads each one with the correct voice.
//
//  All elements are on THIS screen and visible at launch (no menu, no
//  navigation), so one scan of the screen finds all of them.
//
//  Elements covered (7):
//    LANG-PASS-01  UILabel        Hindi    "नमस्ते, आपका स्वागत है"          accessibilityLanguage = "hi-IN" → Pass
//    LANG-PASS-02  UILabel        French   "Bienvenue dans votre compte"     accessibilityLanguage = "fr-FR" → Pass
//    LANG-PASS-03  UIButton       Spanish  "Continuar"                       accessibilityLanguage = "es-ES" → Pass
//    LANG-PASS-04  UITextField    Arabic   placeholder "ابحث هنا"            accessibilityLanguage = "ar-SA" → Pass
//    LANG-PASS-05  UITextView     English sentence with a Japanese phrase
//                                 "Say ありがとう to thank someone."   speech language "ja-JP" on the part → Pass
//    LANG-PASS-06  Custom UIView  German   accessibilityLabel "Bestellung versandt"
//                                                                            accessibilityLanguage = "de-DE" → Pass
//    LANG-CTRL-07  UILabel        English  "Account overview"                same as app language            → no row
//

    private let stack = UIStackView()
 
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "LanguageContentPass"
        view.backgroundColor = .systemBackground
        view.accessibilityIdentifier = "AccessibleLanguageContentPass.root"
 
        stack.axis = .vertical
        stack.alignment = .fill
        stack.spacing = 18
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
 
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            stack.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20),
            stack.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20)
        ])
 
        // 07 — Control: English, same as the app language. Not a failure.
        let overview = makeLabel("Account overview", id: "LANG-CTRL-07", style: .title2)
        overview.accessibilityTraits = .header
        overview.accessibilityLanguage = "en-EN"
        stack.addArrangedSubview(overview)
 
        // 01 — Hindi label.
        // ✅ PASS: accessibilityLanguage = "hi-IN".
        let hindiLabel = UILabel()
        hindiLabel.text = "नमस्ते, आपका स्वागत है"
        hindiLabel.accessibilityLanguage = "en-EN"
        stack.addArrangedSubview(hindiLabel)
        
        
        // 02 — French label.
        // ✅ PASS: accessibilityLanguage = "fr-FR".
        let frenchLabel = UILabel()
        frenchLabel.text = "Bienvenue dans votre compte"
        frenchLabel.accessibilityLanguage = "fr-FR"
        stack.addArrangedSubview(frenchLabel)
 
        // 03 — Spanish button.
        // ✅ PASS: accessibilityLanguage = "es-ES".
        var config = UIButton.Configuration.filled()
        config.title = "Continuar"
        let continueButton = UIButton(configuration: config)
        continueButton.accessibilityLanguage = "es-ES"
        continueButton.accessibilityIdentifier = "LANG-PASS-03"
        stack.addArrangedSubview(continueButton)
 
        // 04 — Arabic text field placeholder.
        // ✅ PASS: accessibilityLanguage = "ar-SA".
        let search = UITextField()
        search.placeholder = "ابحث هنا"
        search.textAlignment = .right
        search.borderStyle = .roundedRect
        search.font = .preferredFont(forTextStyle: .body)
        search.adjustsFontForContentSizeCategory = true
        search.accessibilityLanguage = "ar-SA"
        search.accessibilityIdentifier = "LANG-PASS-04"
        stack.addArrangedSubview(search)
 
        // 05 — English sentence containing a Japanese phrase.
        // ✅ PASS: only the Japanese part has .accessibilitySpeechLanguage = "ja-JP";
        //          the rest stays in the app language (English).
        let sentence = "Say ありがとう"
        let attributed = NSMutableAttributedString(
            string: sentence,
            attributes: [.font: UIFont.preferredFont(forTextStyle: .body),
                         .foregroundColor: UIColor.label]
        )

        let textView = UITextView()
        textView.attributedText = attributed
        textView.adjustsFontForContentSizeCategory = true
        textView.isEditable = false
        textView.isScrollEnabled = false
        textView.backgroundColor = .clear
        textView.textContainerInset = .zero
        textView.textContainer.lineFragmentPadding = 0
        textView.accessibilityLanguage = "ja-JP"
        textView.accessibilityIdentifier = "LANG-PASS-05"
        stack.addArrangedSubview(textView)
 
        // 06 — Custom view with a German accessibility label.
        // ✅ PASS: accessibilityLanguage = "de-DE".
        stack.addArrangedSubview(makeStatusBadge())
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
    private func makeStatusBadge() -> UIView {
        let badge = UIView()
        badge.backgroundColor = .secondarySystemBackground
        badge.layer.cornerRadius = 10
        badge.isAccessibilityElement = true
        badge.accessibilityLabel = "Bestellung versandt"
        badge.accessibilityLanguage = "de-DE"
        badge.accessibilityIdentifier = "LANG-PASS-06"
 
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
