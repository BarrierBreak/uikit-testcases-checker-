import UIKit

/// LOADING CONTRAST — Pass tier.
///
/// Elements covered (2) — none is a defect:
///   1. Activity indicator — dark, about 14:1  → BB40065 Pass (family nonTextContrast)
///   2. Progress bar       — dark fill         → BB40065 Pass
final class AccessibleLoadingContrastPassViewController: NewRuleScreen {

    override var screenTitle: String { "Loading Contrast (Pass)" }

    private let dark = UIColor(red: 0x1F/255, green: 0x2A/255, blue: 0x44/255, alpha: 1)   // about 14:1 on white
    private let pale = UIColor(red: 0xC8/255, green: 0xC8/255, blue: 0xCC/255, alpha: 1)   // about 1.6:1 on white

    private func spinner(_ color: UIColor, tag: Int) {
        let spinner = UIActivityIndicatorView(style: .medium).srcLine()
        spinner.tag = tag
        spinner.color = color
        spinner.startAnimating()
        place(spinner, height: 30, width: 30)
    }

    private func progress(_ color: UIColor, tag: Int) {
        let bar = UIProgressView(progressViewStyle: .default).srcLine()
        bar.tag = tag
        bar.progress = 0.6
        bar.progressTintColor = color
        bar.trackTintColor = .clear
        place(bar, height: 8)
    }

    override func build() {
        view.backgroundColor = .white
        spinner(dark, tag: 0)
        progress(dark, tag: 1)
    }
}
