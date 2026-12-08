//
//  AccessibleLoadingContrastFailViewController.swift
//  A11yInspect – UIKit fixtures
//
//  FAIL fixtures for WCAG 2.1 SC 1.4.11 Non-text Contrast (Level AA)
//  applied to loading indicators.
//
//  Rule: a graphic needed to understand the screen (here: "something is loading"
//  and, for determinate indicators, "how far along it is") must have a contrast
//  ratio of at least 3:1 against the colours next to it.
//
//  Every case below uses NO text, so the indicator is the only sign of loading.
//  Every case keeps an accessibility label, so only contrast fails.
//  Colours are fixed and screens are forced to Light Mode so ratios are the same
//  on every device.
//
//  Auditability (why the fixture is built this way):
//    • Every indicator is rendered INLINE on this screen, so an audit of
//      AccessibleLoadingContrastFailViewController finds all of them without
//      tapping into a modal first. "Open" buttons still show each case full screen.
//    • Every indicator is visible from the moment it is built: spinners use
//      hidesWhenStopped = false and start immediately, progress views start at a
//      non-zero value, refresh controls stay refreshing (no idle cycle).
//      This holds even when the view is never put on screen (unit tests),
//      where viewDidAppear never runs.
//    • Every indicator sits directly on an opaque white "stage" view, so the
//      background colour is on its parent, not inherited from a transparent
//      ancestor.
//
//  Cases:
//    LOAD-CONTRAST-FAIL-01  Spinner (UIActivityIndicatorView)          #D3D3D3 on #FFFFFF   1.5 : 1
//    LOAD-CONTRAST-FAIL-02  Progress bar (UIProgressView .default)     #CCCCCC on #F0F0F0   1.41 : 1 (fill vs track)
//    LOAD-CONTRAST-FAIL-03  Progress bar (UIProgressView .bar)         #CCCCCC on #FFFFFF   1.61 : 1
//    LOAD-CONTRAST-FAIL-04  Pull-to-refresh (UIRefreshControl)         #D3D3D3 on #FFFFFF   1.5 : 1
//    LOAD-CONTRAST-FAIL-05  Spinner inside a button                    #FFFFFF on #9DB8E8   2.01 : 1
//    LOAD-CONTRAST-FAIL-06  Circular progress ring (custom)            #CCCCCC on #F0F0F0   1.41 : 1 (ring vs track)
//    LOAD-CONTRAST-FAIL-07  Animated dots (custom)                     #D9D9D9 on #FFFFFF   1.41 : 1
//    LOAD-CONTRAST-FAIL-08  Skeleton placeholders (custom)             #EBEBEB on #FFFFFF   1.19 : 1
//
 
import UIKit
 
// MARK: - Shared colours
 
private enum FailColor {
    static let white     = UIColor(hex: 0xFFFFFF)
    static let lightGrey = UIColor(hex: 0xD3D3D3) // 1.5 : 1 on white
    static let grey      = UIColor(hex: 0xCCCCCC) // 1.61 : 1 on white, 1.41 : 1 on #F0F0F0
    static let track     = UIColor(hex: 0xF0F0F0)
    static let dot       = UIColor(hex: 0xD9D9D9) // 1.41 : 1 on white
    static let skeleton  = UIColor(hex: 0xEBEBEB) // 1.19 : 1 on white
    static let paleBlue  = UIColor(hex: 0x9DB8E8) // white on this = 2.01 : 1
}
 
private extension UIColor {
    convenience init(hex: UInt32) {
        self.init(red: CGFloat((hex >> 16) & 0xFF) / 255,
                  green: CGFloat((hex >> 8) & 0xFF) / 255,
                  blue: CGFloat(hex & 0xFF) / 255,
                  alpha: 1)
    }
}
 
// MARK: - Case catalogue
 
enum LoadingContrastFailCase: Int, CaseIterable {
    case spinner = 1
    case progressDefault
    case progressBar
    case refreshControl
    case buttonSpinner
    case progressRing
    case animatedDots
    case skeleton
 
    var id: String { String(format: "LOAD-CONTRAST-FAIL-%02d", rawValue) }
 
    var title: String {
        switch self {
        case .spinner:         return "Spinner (UIActivityIndicatorView)"
        case .progressDefault: return "Progress bar (UIProgressView, default)"
        case .progressBar:     return "Progress bar (UIProgressView, bar style)"
        case .refreshControl:  return "Pull-to-refresh (UIRefreshControl)"
        case .buttonSpinner:   return "Spinner inside a button"
        case .progressRing:    return "Circular progress ring"
        case .animatedDots:    return "Animated dots"
        case .skeleton:        return "Skeleton placeholders"
        }
    }
 
    var failureDescription: String {
        switch self {
        case .spinner:
            return "Light grey spinner #D3D3D3 on white #FFFFFF. Contrast 1.5:1, needs 3:1."
        case .progressDefault:
            return "Progress fill #CCCCCC on track #F0F0F0. Contrast 1.41:1, so the amount loaded cannot be seen."
        case .progressBar:
            return "Bar-style progress fill #CCCCCC on white #FFFFFF. Contrast 1.61:1, needs 3:1."
        case .refreshControl:
            return "Pull-to-refresh spinner #D3D3D3 on white #FFFFFF. Contrast 1.5:1, needs 3:1."
        case .buttonSpinner:
            return "White spinner #FFFFFF inside a pale blue button #9DB8E8. Contrast 2.01:1, needs 3:1."
        case .progressRing:
            return "Ring stroke #CCCCCC on track #F0F0F0. Contrast 1.41:1, so the amount loaded cannot be seen."
        case .animatedDots:
            return "Three pulsing dots #D9D9D9 on white #FFFFFF. Contrast 1.41:1, needs 3:1."
        case .skeleton:
            return "Shimmering placeholder blocks #EBEBEB on white #FFFFFF. Contrast 1.19:1, so the loading layout is nearly invisible."
        }
    }
 
    /// Height of the inline stage on the menu screen.
    var stageHeight: CGFloat {
        switch self {
        case .spinner:         return 120
        case .progressDefault: return 80
        case .progressBar:     return 80
        case .refreshControl:  return 220
        case .buttonSpinner:   return 100
        case .progressRing:    return 140
        case .animatedDots:    return 100
        case .skeleton:        return 320
        }
    }
 
    /// A white stage view that already contains this case's visible indicator.
    func makeStage() -> LoadingIndicatorStage {
        switch self {
        case .spinner:         return SpinnerStage(failCase: self)
        case .progressDefault: return ProgressStage(failCase: self, style: .default)
        case .progressBar:     return ProgressStage(failCase: self, style: .bar)
        case .refreshControl:  return RefreshControlStage(failCase: self)
        case .buttonSpinner:   return ButtonSpinnerStage(failCase: self)
        case .progressRing:    return ProgressRingStage(failCase: self)
        case .animatedDots:    return DotsStage(failCase: self)
        case .skeleton:        return SkeletonStage(failCase: self)
        }
    }
 
    /// Full-screen version of the same case, for manual / VoiceOver checks.
    func makeDemo() -> UIViewController {
        LoadingContrastDemoViewController(failCase: self)
    }
}
 
// MARK: - Main fixture screen (all cases inline)
 
final class AccessibleLoadingContrastFailViewController: UIViewController {
 
    private let scrollView = UIScrollView()
    private let stack = UIStackView()
 
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Loading Contrast – Fail"
        overrideUserInterfaceStyle = .light
        view.backgroundColor = .systemBackground
        view.accessibilityIdentifier = "AccessibleLoadingContrastFail.root"
 
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        stack.axis = .vertical
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)
        scrollView.addSubview(stack)
 
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
 
            stack.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor, constant: 20),
            stack.leadingAnchor.constraint(equalTo: scrollView.frameLayoutGuide.leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: scrollView.frameLayoutGuide.trailingAnchor, constant: -16),
            stack.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor, constant: -20)
        ])
 
        let header = UILabel()
        header.text = "WCAG 2.1 SC 1.4.11 Non-text Contrast – loading indicators (fail)"
        header.font = .preferredFont(forTextStyle: .title2)
        header.adjustsFontForContentSizeCategory = true
        header.numberOfLines = 0
        header.accessibilityTraits = .header
        stack.addArrangedSubview(header)
 
        LoadingContrastFailCase.allCases.forEach { stack.addArrangedSubview(makeCard(for: $0)) }
    }
 
    private func makeCard(for failCase: LoadingContrastFailCase) -> UIView {
        let card = UIStackView()
        card.axis = .vertical
        card.spacing = 8
        card.isLayoutMarginsRelativeArrangement = true
        card.layoutMargins = UIEdgeInsets(top: 12, left: 12, bottom: 12, right: 12)
        card.backgroundColor = .secondarySystemBackground
        card.layer.cornerRadius = 12
 
        let title = UILabel()
        title.text = "\(failCase.id): \(failCase.title)"
        title.font = .preferredFont(forTextStyle: .headline)
        title.adjustsFontForContentSizeCategory = true
        title.numberOfLines = 0
        title.accessibilityTraits = .header
 
        let detail = UILabel()
        detail.text = failCase.failureDescription
        detail.font = .preferredFont(forTextStyle: .subheadline)
        detail.adjustsFontForContentSizeCategory = true
        detail.textColor = .secondaryLabel
        detail.numberOfLines = 0
 
        // Live indicator, on its own opaque white stage.
        let stage = failCase.makeStage()
        stage.layer.cornerRadius = 8
        stage.clipsToBounds = true
        stage.heightAnchor.constraint(equalToConstant: failCase.stageHeight).isActive = true
 
        var config = UIButton.Configuration.filled()
        config.title = "Open \(failCase.id) full screen"
        let button = UIButton(configuration: config, primaryAction: UIAction { [weak self] _ in
            let demo = failCase.makeDemo()
            demo.modalPresentationStyle = .fullScreen
            self?.present(demo, animated: true)
        })
        button.accessibilityIdentifier = "\(failCase.id).open"
 
        [title, detail, stage, button].forEach { card.addArrangedSubview($0) }
        return card
    }
}
 
// MARK: - Full-screen demo (same stage, used for manual checks)
 
final class LoadingContrastDemoViewController: UIViewController {
 
    let failCase: LoadingContrastFailCase
    private lazy var stage = failCase.makeStage()
 
    init(failCase: LoadingContrastFailCase) {
        self.failCase = failCase
        super.init(nibName: nil, bundle: nil)
    }
 
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
 
    override func viewDidLoad() {
        super.viewDidLoad()
        overrideUserInterfaceStyle = .light
        view.backgroundColor = FailColor.white
        view.accessibilityIdentifier = "\(failCase.id).root"
 
        var closeConfig = UIButton.Configuration.filled()
        closeConfig.title = "Close"
        closeConfig.baseBackgroundColor = .black
        let close = UIButton(configuration: closeConfig, primaryAction: UIAction { [weak self] _ in
            self?.dismiss(animated: true)
        })
        close.accessibilityIdentifier = "\(failCase.id).close"
        close.translatesAutoresizingMaskIntoConstraints = false
 
        stage.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(close)
        view.addSubview(stage)
 
        NSLayoutConstraint.activate([
            close.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            close.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 16),
 
            stage.topAnchor.constraint(equalTo: close.bottomAnchor, constant: 16),
            stage.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            stage.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor),
            stage.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
        ])
    }
}
 
// MARK: - Stage base
 
/// Opaque white container holding one indicator.
/// The indicator is visible as soon as the stage is built; animation is only a
/// bonus that runs while the stage is in a window.
class LoadingIndicatorStage: UIView {
 
    let failCase: LoadingContrastFailCase
 
    init(failCase: LoadingContrastFailCase) {
        self.failCase = failCase
        super.init(frame: .zero)
        overrideUserInterfaceStyle = .light
        backgroundColor = FailColor.white   // explicit, so the indicator's direct parent has the real background
        accessibilityIdentifier = "\(failCase.id).stage"
        buildIndicator()
    }
 
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
 
    /// Subclasses add a VISIBLE indicator to `self`.
    func buildIndicator() {}
    /// Optional motion while on screen.
    func startAnimating() {}
    func stopAnimating() {}
 
    override func didMoveToWindow() {
        super.didMoveToWindow()
        if window != nil { startAnimating() } else { stopAnimating() }
    }
 
    func center(_ v: UIView, width: CGFloat? = nil, height: CGFloat? = nil) {
        v.translatesAutoresizingMaskIntoConstraints = false
        addSubview(v)
        var c = [v.centerXAnchor.constraint(equalTo: centerXAnchor),
                 v.centerYAnchor.constraint(equalTo: centerYAnchor)]
        if let width { c.append(v.widthAnchor.constraint(equalToConstant: width)) }
        if let height { c.append(v.heightAnchor.constraint(equalToConstant: height)) }
        NSLayoutConstraint.activate(c)
    }
}
 
// MARK: - 01 Spinner
 
final class SpinnerStage: LoadingIndicatorStage {
    private let spinner = UIActivityIndicatorView(style: .large)
 
    override func buildIndicator() {
        // ❌ FAIL: #D3D3D3 on #FFFFFF = 1.5:1
        spinner.color = FailColor.lightGrey
        spinner.hidesWhenStopped = false          // never hidden, even before viewDidAppear
        spinner.accessibilityLabel = "Loading"
        spinner.accessibilityIdentifier = "\(failCase.id).indicator"
        center(spinner)
        spinner.startAnimating()
    }
 
    override func startAnimating() { spinner.startAnimating() }
}
 
// MARK: - 02 / 03 Progress bar
 
final class ProgressStage: LoadingIndicatorStage {
    private let progressView: UIProgressView
    private var timer: Timer?
 
    init(failCase: LoadingContrastFailCase, style: UIProgressView.Style) {
        progressView = UIProgressView(progressViewStyle: style)
        super.init(failCase: failCase)
    }
 
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
 
    override func buildIndicator() {
        if progressView.progressViewStyle == .bar {
            // ❌ FAIL: fill #CCCCCC on white background = 1.61:1
            progressView.progressTintColor = FailColor.grey
            progressView.trackTintColor = .clear
        } else {
            // ❌ FAIL: fill #CCCCCC on track #F0F0F0 = 1.41:1
            progressView.progressTintColor = FailColor.grey
            progressView.trackTintColor = FailColor.track
        }
        progressView.progress = 0.6               // fill is visible from the start (0 = nothing to measure)
        progressView.accessibilityLabel = "Loading"
        progressView.accessibilityIdentifier = "\(failCase.id).indicator"
        center(progressView, width: 260, height: 8)
    }
 
    override func startAnimating() {
        guard timer == nil else { return }
        // Moves between 30 % and 100 %, never back to 0, so the fill is always present.
        timer = Timer.scheduledTimer(withTimeInterval: 0.5, repeats: true) { [weak self] _ in
            guard let self else { return }
            let next = self.progressView.progress >= 1 ? 0.3 : self.progressView.progress + 0.1
            self.progressView.setProgress(next, animated: true)
        }
    }
 
    override func stopAnimating() {
        timer?.invalidate()
        timer = nil
    }
}
 
// MARK: - 04 Pull-to-refresh
 
final class RefreshControlStage: LoadingIndicatorStage, UITableViewDataSource {
    private let tableView = UITableView(frame: .zero, style: .plain)
    private let refresh = UIRefreshControl()
 
    override func buildIndicator() {
        tableView.backgroundColor = FailColor.white
        tableView.dataSource = self
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        tableView.translatesAutoresizingMaskIntoConstraints = false
 
        // ❌ FAIL: refresh spinner #D3D3D3 on #FFFFFF = 1.5:1
        refresh.tintColor = FailColor.lightGrey
        refresh.backgroundColor = FailColor.white
        refresh.accessibilityLabel = "Refreshing"
        refresh.accessibilityIdentifier = "\(failCase.id).indicator"
        tableView.refreshControl = refresh
 
        addSubview(tableView)
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: topAnchor),
            tableView.bottomAnchor.constraint(equalTo: bottomAnchor),
            tableView.leadingAnchor.constraint(equalTo: leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: trailingAnchor)
        ])
 
        // Stays refreshing for as long as the screen exists (no idle phase),
        // so an audit never lands on a moment with no spinner.
        refresh.beginRefreshing()
    }
 
    override func startAnimating() {
        if !refresh.isRefreshing { refresh.beginRefreshing() }
        // Scroll down so the refresh spinner is visible without a user pull.
        layoutIfNeeded()
        tableView.setContentOffset(CGPoint(x: 0, y: -refresh.frame.height), animated: false)
    }
 
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { 12 }
 
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        var content = cell.defaultContentConfiguration()
        content.text = "Message \(indexPath.row + 1)"
        cell.contentConfiguration = content
        return cell
    }
}
 
// MARK: - 05 Spinner inside a button
 
final class ButtonSpinnerStage: LoadingIndicatorStage {
    private let button = UIButton(type: .system)
 
    override func buildIndicator() {
        var config = UIButton.Configuration.filled()
        // ❌ FAIL: white spinner on #9DB8E8 = 2.01:1
        config.baseBackgroundColor = FailColor.paleBlue
        config.baseForegroundColor = FailColor.white
        config.showsActivityIndicator = true
        config.contentInsets = NSDirectionalEdgeInsets(top: 14, leading: 40, bottom: 14, trailing: 40)
        button.configuration = config
        button.isUserInteractionEnabled = false
        button.accessibilityLabel = "Submitting"
        button.accessibilityIdentifier = "\(failCase.id).indicator"
        center(button)
    }
}
 
// MARK: - 06 Circular progress ring
 
final class ProgressRingStage: LoadingIndicatorStage {
    private let ringView = UIView()
    private let trackLayer = CAShapeLayer()
    private let progressLayer = CAShapeLayer()
 
    override func buildIndicator() {
        ringView.isAccessibilityElement = true
        ringView.accessibilityLabel = "Loading"
        ringView.accessibilityTraits = .updatesFrequently
        ringView.accessibilityIdentifier = "\(failCase.id).indicator"
        center(ringView, width: 96, height: 96)
 
        let path = UIBezierPath(arcCenter: CGPoint(x: 48, y: 48), radius: 40,
                                startAngle: -.pi / 2, endAngle: 1.5 * .pi, clockwise: true)
 
        // ❌ FAIL: ring #CCCCCC on track #F0F0F0 = 1.41:1
        trackLayer.path = path.cgPath
        trackLayer.strokeColor = FailColor.track.cgColor
        trackLayer.fillColor = UIColor.clear.cgColor
        trackLayer.lineWidth = 8
 
        progressLayer.path = path.cgPath
        progressLayer.strokeColor = FailColor.grey.cgColor
        progressLayer.fillColor = UIColor.clear.cgColor
        progressLayer.lineWidth = 8
        progressLayer.lineCap = .round
        progressLayer.strokeEnd = 0.6             // ring visible without animation
 
        ringView.layer.addSublayer(trackLayer)
        ringView.layer.addSublayer(progressLayer)
    }
 
    override func startAnimating() {
        guard progressLayer.animation(forKey: "fill") == nil else { return }
        let fill = CABasicAnimation(keyPath: "strokeEnd")
        fill.fromValue = 0.2
        fill.toValue = 1
        fill.duration = 4
        fill.repeatCount = .infinity
        progressLayer.add(fill, forKey: "fill")
    }
 
    override func stopAnimating() { progressLayer.removeAllAnimations() }
}
 
// MARK: - 07 Animated dots
 
final class DotsStage: LoadingIndicatorStage {
    private let dotsStack = UIStackView()
    private var dots: [UIView] = []
 
    override func buildIndicator() {
        dotsStack.axis = .horizontal
        dotsStack.spacing = 12
        dotsStack.isAccessibilityElement = true
        dotsStack.accessibilityLabel = "Loading"
        dotsStack.accessibilityIdentifier = "\(failCase.id).indicator"
 
        for _ in 0..<3 {
            let dot = UIView()
            // ❌ FAIL: dots #D9D9D9 on #FFFFFF = 1.41:1
            dot.backgroundColor = FailColor.dot
            dot.layer.cornerRadius = 8
            dot.translatesAutoresizingMaskIntoConstraints = false
            dot.widthAnchor.constraint(equalToConstant: 16).isActive = true
            dot.heightAnchor.constraint(equalToConstant: 16).isActive = true
            dotsStack.addArrangedSubview(dot)
            dots.append(dot)
        }
        center(dotsStack)
    }
 
    override func startAnimating() {
        for (i, dot) in dots.enumerated() where dot.layer.animation(forKey: "pulse") == nil {
            let pulse = CABasicAnimation(keyPath: "transform.scale")
            pulse.fromValue = 0.6
            pulse.toValue = 1.0
            pulse.duration = 0.5
            pulse.autoreverses = true
            pulse.repeatCount = .infinity
            pulse.beginTime = CACurrentMediaTime() + Double(i) * 0.2
            dot.layer.add(pulse, forKey: "pulse")
        }
    }
 
    override func stopAnimating() { dots.forEach { $0.layer.removeAllAnimations() } }
}
 
// MARK: - 08 Skeleton placeholders
 
final class SkeletonStage: LoadingIndicatorStage {
    private let skeletonStack = UIStackView()
    private var blocks: [UIView] = []
 
    override func buildIndicator() {
        skeletonStack.axis = .vertical
        skeletonStack.spacing = 14
        skeletonStack.alignment = .leading
        skeletonStack.isAccessibilityElement = true
        skeletonStack.accessibilityLabel = "Loading content"
        skeletonStack.accessibilityIdentifier = "\(failCase.id).indicator"
 
        // Avatar + three text lines + a card, as placeholder shapes.
        let shapes: [(CGFloat, CGFloat, CGFloat)] = [
            (56, 56, 28), (260, 16, 6), (220, 16, 6), (180, 16, 6), (280, 120, 12)
        ]
        for (w, h, r) in shapes {
            let block = UIView()
            // ❌ FAIL: placeholders #EBEBEB on #FFFFFF = 1.19:1
            block.backgroundColor = FailColor.skeleton
            block.layer.cornerRadius = r
            block.translatesAutoresizingMaskIntoConstraints = false
            block.widthAnchor.constraint(equalToConstant: w).isActive = true
            block.heightAnchor.constraint(equalToConstant: h).isActive = true
            skeletonStack.addArrangedSubview(block)
            blocks.append(block)
        }
        center(skeletonStack)
    }
 
    override func startAnimating() {
        // Gentle shimmer by fading opacity (model value stays 1.0).
        for block in blocks where block.layer.animation(forKey: "shimmer") == nil {
            let shimmer = CABasicAnimation(keyPath: "opacity")
            shimmer.fromValue = 1.0
            shimmer.toValue = 0.5
            shimmer.duration = 0.9
            shimmer.autoreverses = true
            shimmer.repeatCount = .infinity
            block.layer.add(shimmer, forKey: "shimmer")
        }
    }
 
    override func stopAnimating() { blocks.forEach { $0.layer.removeAllAnimations() } }
}

