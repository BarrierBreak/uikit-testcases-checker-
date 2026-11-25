import UIKit

/// A dialog view that handles the VoiceOver escape gesture itself. Only a dialog that is meant to
/// handle it is built from this class: the scan reads whether the class overrides the method.
final class EscapableDialogView: UIView {
    override func accessibilityPerformEscape() -> Bool { true }
}

extension NewRuleScreen {
    /// A dialog whose view carries `accessibilityViewIsModal`, with a heading, a line of text and
    /// any of its buttons. `escape` makes it handle the VoiceOver escape gesture itself.
    func modalDialog(_ heading: String, message: String, buttons: [String], escape: Bool = false, tag: Int) {
        let dialog = (escape ? EscapableDialogView() : UIView()).srcLine()
        dialog.tag = tag
        dialog.backgroundColor = .secondarySystemBackground
        dialog.layer.cornerRadius = 12
        dialog.accessibilityViewIsModal = true

        let title = UILabel(frame: CGRect(x: 16, y: 12, width: 300, height: 24))
        title.text = heading
        title.font = .preferredFont(forTextStyle: .headline)
        let body = UILabel(frame: CGRect(x: 16, y: 40, width: 300, height: 22))
        body.text = message
        dialog.addSubview(title)
        dialog.addSubview(body)
        for (index, name) in buttons.enumerated() {
            let button = UIButton(type: .system)
            button.setTitle(name, for: .normal)
            button.frame = CGRect(x: 16 + index * 114, y: 72, width: 100, height: 44)
            dialog.addSubview(button)
        }
        place(dialog, height: 128, gap: 24)
    }

    /// A short line of status wording. `live` marks it as a live region (.updatesFrequently).
    func statusLabel(_ text: String, live: Bool, tag: Int) {
        let label = UILabel().srcLine()
        label.tag = tag
        label.text = text
        if live { label.accessibilityTraits.insert(.updatesFrequently) }
        place(label, height: 28, gap: 16)
    }

    /// Ordinary text that must never be taken for a status message.
    func plainLabel(_ text: String, tag: Int) {
        let label = UILabel().srcLine()
        label.tag = tag
        label.text = text
        place(label, height: 28, gap: 16)
    }
}
