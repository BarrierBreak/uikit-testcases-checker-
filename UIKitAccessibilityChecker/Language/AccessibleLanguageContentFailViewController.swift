import UIKit

final class AccessibleLanguageContentFailViewController: LanguageContentCardViewController {
//    override var screenTitle: String { "Paramètres (Fail)" }
//    override var heading: Text { Text(string: "Paramètres du compte", language: nil) }
//    override var body: Text {
//        Text(string: "Modifiez vos préférences ci-dessous. Les changements seront enregistrés immédiatement.", language: nil)
//    }
//    override var switchName: Text { Text(string: "Recevoir les notifications", language: nil) }
//    override var fieldName: Text { Text(string: "Nom d'utilisateur", language: nil) }
//    override var saveTitle: Text { Text(string: "Enregistrer les modifications", language: nil) }
//    override var savedMessage: Text { Text(string: "Vos modifications ont été enregistrées.", language: nil) }
//}


    private let stack = UIStackView()
 
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "LanguageContentFail"
        view.backgroundColor = .systemBackground
        view.accessibilityIdentifier = "AccessibleLanguageContentFail.root"
 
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
        stack.addArrangedSubview(overview)
 
        // 01 — Hindi label.
        // ❌ FAIL: no accessibilityLanguage ("hi-IN").
        stack.addArrangedSubview(makeLabel("नमस्ते, आपका स्वागत है", id: "LANG-FAIL-01"))
        
        // 02 — French label.
        // ❌ FAIL: no accessibilityLanguage ("fr-FR").
        stack.addArrangedSubview(makeLabel("Bienvenue dans votre compte", id: "LANG-FAIL-02"))
 
        // 03 — Spanish button.
        // ❌ FAIL: no accessibilityLanguage ("es-ES").
        var config = UIButton.Configuration.filled()
        config.title = "Continuar"
        let continueButton = UIButton(configuration: config)
        continueButton.accessibilityIdentifier = "LANG-FAIL-03"
        stack.addArrangedSubview(continueButton)
 
        // 04 — Arabic text field placeholder.
        // ❌ FAIL: no accessibilityLanguage ("ar-SA").
        let search = UITextField()
        search.placeholder = "ابحث هنا"
        search.textAlignment = .right
        search.borderStyle = .roundedRect
        search.font = .preferredFont(forTextStyle: .body)
        search.adjustsFontForContentSizeCategory = true
        search.accessibilityIdentifier = "LANG-FAIL-04"
        stack.addArrangedSubview(search)
 
        // 05 — English sentence containing a Japanese phrase.
        // ❌ FAIL: the Japanese part has no .accessibilitySpeechLanguage ("ja-JP").
        let textView = UITextView()
        textView.attributedText = NSAttributedString(
            string: "Say ありがとう to thank someone.",
            attributes: [.font: UIFont.preferredFont(forTextStyle: .body),
                         .foregroundColor: UIColor.label]
        )
        textView.adjustsFontForContentSizeCategory = true
        textView.isEditable = false
        textView.isScrollEnabled = false
        textView.backgroundColor = .clear
        textView.textContainerInset = .zero
        textView.textContainer.lineFragmentPadding = 0
        textView.accessibilityIdentifier = "LANG-FAIL-05"
        stack.addArrangedSubview(textView)
 
        // 06 — Custom view with a German accessibility label.
        // ❌ FAIL: no accessibilityLanguage ("de-DE").
        stack.addArrangedSubview(makeStatusBadge())
    }
 
    // MARK: - Helpers
 
    private func makeLabel(_ text: String, id: String, style: UIFont.TextStyle = .body) -> UILabel {
        let label = UILabel()
        label.text = text
        label.font = .preferredFont(forTextStyle: style)
        label.adjustsFontForContentSizeCategory = true
        label.numberOfLines = 0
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
        badge.accessibilityIdentifier = "LANG-FAIL-06"
 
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
