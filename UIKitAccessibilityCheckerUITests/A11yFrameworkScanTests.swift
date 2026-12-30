//
//  A11yFrameworkScanTests.swift
//  UIKitAccessibilityCheckerUITests
//
//  One test function per example screen, each named after that screen's class, so a
//  single screen can be scanned on its own — put the caret in the function and press
//  ⌃⌘U, or click the diamond next to it in the Test navigator. Running the whole class
//  runs each screen as its own test, plus testAllScreens() for the combined report.
//
//  Each function launches the app with --a11y-scan and --a11y-screen=<ClassName>, waits
//  for the framework to finish, then attaches the report to the test result (Report
//  Navigator → the test → "A11y Demo Scan Report"). The report is also written to
//  ~/Documents/a11y-demo-report.txt in the simulator container.
//
//  XCTest only discovers methods whose name begins with "test", so each function is the
//  screen's class name with that prefix.
//

import XCTest

final class A11yDemoScanTests: XCTestCase {

    // MARK: - One function per screen

    func testAccessibleNamePassViewController() throws {
        try runScan(screen: "AccessibleNamePassViewController")
    }

    func testAccessibleNameFailViewController() throws {
        try runScan(screen: "AccessibleNameFailViewController")
    }

    func testAccessibleNamePartialViewController() throws {
        try runScan(screen: "AccessibleNamePartialViewController")
    }

    func testAccessibleNameExtrasPassViewController() throws {
        try runScan(screen: "AccessibleNameExtrasPassViewController")
    }

    func testAccessibleNameExtrasFailViewController() throws {
        try runScan(screen: "AccessibleNameExtrasFailViewController")
    }

    func testAccessibleNameExtrasPartialViewController() throws {
        try runScan(screen: "AccessibleNameExtrasPartialViewController")
    }

    // MARK: - Role screens

    func testAccessibleNativeRolePassViewController() throws {
        try runScan(screen: "AccessibleNativeRolePassViewController")
    }

    func testAccessibleNativeRoleFailViewController() throws {
        try runScan(screen: "AccessibleNativeRoleFailViewController")
    }

    func testAccessibleNativeRolePartialViewController() throws {
        try runScan(screen: "AccessibleNativeRolePartialViewController")
    }

    func testAccessibleRolePassViewController() throws {
        try runScan(screen: "AccessibleRolePassViewController")
    }

    func testAccessibleRoleFailViewController() throws {
        try runScan(screen: "AccessibleRoleFailViewController")
    }

    func testAccessibleRolePartialViewController() throws {
        try runScan(screen: "AccessibleRolePartialViewController")
    }

    // MARK: - State screens

    func testAccessibleStatePassViewController() throws {
        try runScan(screen: "AccessibleStatePassViewController")
    }

    func testAccessibleStateFailViewController() throws {
        try runScan(screen: "AccessibleStateFailViewController")
    }

    func testAccessibleStatePartialViewController() throws {
        try runScan(screen: "AccessibleStatePartialViewController")
    }

    // MARK: - Native State screens

    func testAccessibleNativeStatePassViewController() throws {
        try runScan(screen: "AccessibleNativeStatePassViewController")
    }

    func testAccessibleNativeStateFailViewController() throws {
        try runScan(screen: "AccessibleNativeStateFailViewController")
    }

    func testAccessibleNativeStatePartialViewController() throws {
        try runScan(screen: "AccessibleNativeStatePartialViewController")
    }

    // MARK: - Keyboard screens

    func testAccessibleKeyboardPassViewController() throws {
        try runScan(screen: "AccessibleKeyboardPassViewController")
    }

    func testAccessibleKeyboardFailViewController() throws {
        try runScan(screen: "AccessibleKeyboardFailViewController")
    }

    func testAccessibleKeyboardPartialViewController() throws {
        try runScan(screen: "AccessibleKeyboardPartialViewController")
    }

    // MARK: - Orientation screens (BB40055 / BB40056)

    func testAccessibleOrientationPassViewController() throws {
        try expect([(1, "Validate", Title.orientationCheck)], screen: "AccessibleOrientationPassViewController")
    }

    /// The ORIENT-FAIL menu. It rotates freely and holds no failure itself: the eight cases are
    /// the screens it opens, each scanned below as its own screen.
    func testAccessibleOrientationFailViewController() throws {
        try expect([(1, "Validate", Title.orientationCheck)], screen: "AccessibleOrientationFailViewController")
    }

    // MARK: - ORIENT-FAIL-01…08 (BB40055 / BB40056)
    //
    // Only a screen locked to one orientation fails (BB40056). A screen that rotates gets the
    // manual check (BB40055), even when its content is blocked, sideways, disabled or cut off
    // in one orientation: the tester confirms that by rotating the device.

    /// 01: locked to portrait.
    func testPortraitOnlyLockDemo() throws {
        try expect([(1, "Fail", Title.orientationLocked)], screen: "PortraitOnlyLockDemo", family: "orientation")
    }

    /// 02: locked to landscape.
    func testLandscapeOnlyLockDemo() throws {
        try expect([(1, "Fail", Title.orientationLocked)], screen: "LandscapeOnlyLockDemo", family: "orientation")
    }

    /// 03: allows every orientation until the device turns, then forces portrait from
    /// viewWillTransition. A scan never rotates the device, so it sees a screen that rotates
    /// and can only ask for the manual check.
    func testRuntimeForcedPortraitDemo() throws {
        try expect([(1, "Validate", Title.orientationCheck)], screen: "RuntimeForcedPortraitDemo", family: "orientation")
    }

    /// 04: a full-screen "Please rotate your device to portrait" overlay in landscape.
    func testRotateDeviceOverlayDemo() throws {
        try expect([(1, "Validate", Title.orientationCheck)], screen: "RotateDeviceOverlayDemo", family: "orientation")
    }

    /// 05: the content container is turned −90° in landscape.
    func testCounterRotatedContentDemo() throws {
        try expect([(1, "Validate", Title.orientationCheck)], screen: "CounterRotatedContentDemo", family: "orientation")
    }

    /// 06: the terms and Submit button are hidden in landscape. Hidden content leaves nothing
    /// to inspect, so this stays the manual check.
    func testContentHiddenInLandscapeDemo() throws {
        try expect([(1, "Validate", Title.orientationCheck)], screen: "ContentHiddenInLandscapeDemo", family: "orientation")
    }

    /// 07: UPI ID, Amount and Pay are disabled in landscape under "Available in portrait only".
    func testControlsDisabledInLandscapeDemo() throws {
        try expect([(1, "Validate", Title.orientationCheck)], screen: "ControlsDisabledInLandscapeDemo", family: "orientation")
    }

    /// 08: in landscape the fixed-height, clipping container cuts off Phone and Save address.
    func testContentClippedInLandscapeDemo() throws {
        try expect([(1, "Validate", Title.orientationCheck)], screen: "ContentClippedInLandscapeDemo", family: "orientation")
    }

    func testAccessibleOrientationPartialViewController() throws {
        try expect([(1, "Fail", Title.orientationLocked)], screen: "AccessibleOrientationPartialViewController")
    }

    // MARK: - Keyboard Control screens (BB40066, was BB41036)

    func testAccessibleKeyboardControlPassViewController() throws {
        try expect([], screen: "AccessibleKeyboardControlPassViewController", family: "keyboard")
    }

    func testAccessibleKeyboardControlPartialViewController() throws {
        try expect([(1, "Fail", Title.controlNoFocus)], screen: "AccessibleKeyboardControlPartialViewController", family: "keyboard")
    }

    func testAccessibleKeyboardControlFailViewController() throws {
        try expect([(2, "Fail", Title.controlNoFocus)], screen: "AccessibleKeyboardControlFailViewController", family: "keyboard")
    }

    /// FO-01..03. Every control on it CAN take keyboard focus, so BB40066 says nothing; the four
    /// Register controls covered by the opaque Sign in panel are hidden content that still
    /// takes focus (BB41015).
    func testAccessibleFocusOrderCasesFailViewController() throws {
        // Counted here rather than through `allTitles`, so adding BB41015's title does not change
        // what every other screen's `expect` compares.
        let rows = try runScan(screen: "AccessibleFocusOrderCasesFailViewController", family: "keyboard", includePasses: true)
        let counted = rows.filter { [Title.controlNoFocus, Title.hiddenFocus].contains($0.rule) }
            .map { "\($0.status) \($0.rule)" }.sorted()
        XCTAssertEqual(counted, Array(repeating: "Fail \(Title.hiddenFocus)", count: 4))
    }

    // MARK: - Keyboard Focus screen (BB40066) — probe

    func testAccessibleKeyboardFocusFailViewController() throws {
        let all = try runScan(screen: "AccessibleKeyboardFocusFailViewController", family: "keyboard", includePasses: true)
        for row in all { print("KFPROBE \(row.status) \(row.rule) | \(row.class) | \(row.element) | \(row.detail)") }
        print("KFPROBE total \(all.count)")
    }

    // MARK: - Keyboard Link screens (BB41067) — a Fail-only rule

    func testAccessibleKeyboardLinkPassViewController() throws {
        try expect([], screen: "AccessibleKeyboardLinkPassViewController")
    }

    func testAccessibleKeyboardLinkFailViewController() throws {
        try expect([(2, "Fail", Title.linkNotOperable)], screen: "AccessibleKeyboardLinkFailViewController")
    }

    func testAccessibleKeyboardLinkPartialViewController() throws {
        try expect([(1, "Fail", Title.linkNotOperable)], screen: "AccessibleKeyboardLinkPartialViewController")
    }

    // MARK: - Keyboard Extras screens

    func testAccessibleKeyboardExtrasPassViewController() throws {
        try runScan(screen: "AccessibleKeyboardExtrasPassViewController")
    }

    func testAccessibleKeyboardExtrasFailViewController() throws {
        try runScan(screen: "AccessibleKeyboardExtrasFailViewController")
    }

    func testAccessibleKeyboardExtrasPartialViewController() throws {
        try runScan(screen: "AccessibleKeyboardExtrasPartialViewController")
    }

    // MARK: - Native Keyboard screens

    func testAccessibleNativeKeyboardPassViewController() throws {
        try runScan(screen: "AccessibleNativeKeyboardPassViewController")
    }

    func testAccessibleNativeKeyboardFailViewController() throws {
        try runScan(screen: "AccessibleNativeKeyboardFailViewController")
    }

    func testAccessibleNativeKeyboardPartialViewController() throws {
        try runScan(screen: "AccessibleNativeKeyboardPartialViewController")
    }

    // MARK: - Target Size screens

    func testAccessibleTargetSizePassViewController() throws {
        try runScan(screen: "AccessibleTargetSizePassViewController")
    }

    func testAccessibleTargetSizeFailViewController() throws {
        try runScan(screen: "AccessibleTargetSizeFailViewController")
    }

    func testAccessibleTargetSizePartialViewController() throws {
        try runScan(screen: "AccessibleTargetSizePartialViewController")
    }

    // MARK: - Text Contrast screens (solid backgrounds)

    func testAccessibleTextContrastPassViewController() throws {
        try runScan(screen: "AccessibleTextContrastPassViewController")
    }

    func testAccessibleTextContrastFailViewController() throws {
        try runScan(screen: "AccessibleTextContrastFailViewController")
    }

    func testAccessibleTextContrastPartialViewController() throws {
        try runScan(screen: "AccessibleTextContrastPartialViewController")
    }

    // MARK: - Composited Contrast screens (alpha, layers, materials, adaptation)

    func testAccessibleTextContrastCompositedPassViewController() throws {
        try runScan(screen: "AccessibleTextContrastCompositedPassViewController")
    }

    func testAccessibleTextContrastCompositedFailViewController() throws {
        try runScan(screen: "AccessibleTextContrastCompositedFailViewController")
    }

    func testAccessibleTextContrastCompositedPartialViewController() throws {
        try runScan(screen: "AccessibleTextContrastCompositedPartialViewController")
    }

    // MARK: - Focus screens

    func testAccessibleFocusPassViewController() throws {
        try runScan(screen: "AccessibleFocusPassViewController")
    }

    func testAccessibleFocusFailViewController() throws {
        try runScan(screen: "AccessibleFocusFailViewController")
    }

    func testAccessibleFocusPartialViewController() throws {
        try runScan(screen: "AccessibleFocusPartialViewController")
    }

    // MARK: - Link screens

    func testAccessibleLinkPassViewController() throws {
        try runScan(screen: "AccessibleLinkPassViewController")
    }

    func testAccessibleLinkFailViewController() throws {
        try runScan(screen: "AccessibleLinkFailViewController")
    }

    func testAccessibleLinkPartialViewController() throws {
        try runScan(screen: "AccessibleLinkPartialViewController")
    }

    // MARK: - Reading Order screens

    func testAccessibleReadingOrderPassViewController() throws {
        try runScan(screen: "AccessibleReadingOrderPassViewController")
    }

    func testAccessibleReadingOrderFailViewController() throws {
        try runScan(screen: "AccessibleReadingOrderFailViewController")
    }

    func testAccessibleReadingOrderPartialViewController() throws {
        try runScan(screen: "AccessibleReadingOrderPartialViewController")
    }

    // MARK: - Image screens

    func testAccessibleImagesPassViewController() throws {
        try runScan(screen: "AccessibleImagesPassViewController")
    }

    func testAccessibleImagesFailViewController() throws {
        try runScan(screen: "AccessibleImagesFailViewController")
    }

    func testAccessibleImagesPartialViewController() throws {
        try runScan(screen: "AccessibleImagesPartialViewController")
    }

    // MARK: - Motion screens

    func testAccessibleMotionPassViewController() throws {
        try runScan(screen: "AccessibleMotionPassViewController")
    }

    func testAccessibleMotionFailViewController() throws {
        try runScan(screen: "AccessibleMotionFailViewController")
    }

    func testAccessibleMotionPartialViewController() throws {
        try runScan(screen: "AccessibleMotionPartialViewController")
    }

    // MARK: - Language screens

    func testAccessibleLanguagePassViewController() throws {
        try runScan(screen: "AccessibleLanguagePassViewController")
    }

    func testAccessibleLanguageFailViewController() throws {
        try runScan(screen: "AccessibleLanguageFailViewController")
    }

    func testAccessibleLanguagePartialViewController() throws {
        try runScan(screen: "AccessibleLanguagePartialViewController")
    }

    // MARK: - Language of content vs app language (BB40109)
    //
    // The app is English. Counted by title within the language family, so the other language
    // rows a screen also earns (BB40106 "App language is defined") do not change the count.

    private enum LanguageTitle {
        static let mismatch = "Language of content does not match app language"   // BB40109
        static let missing = "Missing language attribute for content"             // BB40110
        static let wrong = "Incorrect language attribute specified for content"   // BB40111
        static let matches = "Language of content matches the language attribute" // BB40112
    }

    private func languageRows(_ screen: String) throws -> [String] {
        let titles: Set<String> = [LanguageTitle.mismatch, LanguageTitle.missing, LanguageTitle.wrong, LanguageTitle.matches]
        return try runScan(screen: screen, family: "language", includePasses: true)
            .filter { titles.contains($0.rule) }
            .map { "\($0.status) \($0.rule)" }
            .sorted()
    }

    func testAccessibleLanguageContentPassViewController() throws {
        XCTAssertEqual(try languageRows("AccessibleLanguageContentPassViewController"),
                       Array(repeating: "Pass \(LanguageTitle.matches)", count: 5))
    }

    func testAccessibleLanguageContentPartialViewController() throws {
        XCTAssertEqual(try languageRows("AccessibleLanguageContentPartialViewController"),
                       (Array(repeating: "Fail \(LanguageTitle.missing)", count: 3)
                        + Array(repeating: "Pass \(LanguageTitle.matches)", count: 2)).sorted())
    }

    /// Every element declares a language, but the wrong one (BB40111), plus one correct
    /// control (ILANG-CTRL-08, BB40112).
    ///
    /// ILANG-FAIL-05 is not counted: A11yInspectTestCases 1.3.9 does not check the
    /// .accessibilitySpeechLanguage of a part of an attributed string, so the Japanese phrase
    /// tagged "zh-CN" gets no row. When the framework learns to check it, this becomes 7 fails.
    func testAccessibleLanguageContentFailViewController() throws {
        XCTAssertEqual(try languageRows("AccessibleLanguageContentFailViewController"),
                       (Array(repeating: "Fail \(LanguageTitle.wrong)", count: 6)
                        + ["Pass \(LanguageTitle.matches)"]).sorted())
    }

    // MARK: - Hidden from Screen Reader screens

    func testAccessibleHiddenPassViewController() throws {
        try runScan(screen: "AccessibleHiddenPassViewController")
    }

    func testAccessibleHiddenFailViewController() throws {
        try runScan(screen: "AccessibleHiddenFailViewController")
    }

    /// Every tab VoiceOver cannot reach is one BB40036 row, which asks a person to confirm:
    /// cases 01 to 07 hide 3, 2, 3, 2, 2, 3 and 2 tabs. 08 is reachable and gives none. A hidden
    /// tab is not also a BB40046 Fail. 08 has names, which are one BB40037 row to check.
    func testAccessibleHiddenTabsFailViewController() throws {
        let screen = "AccessibleHiddenTabsFailViewController"
        let controls = try runScan(screen: screen, family: "screenReaderHidden")
            .filter { $0.rule == "Interactive controls hidden from screen reader user" }
        XCTAssertEqual(controls.map(\.status), [])
        try expect([(17, "Validate", Title.tabHidden), (1, "Validate", Title.segmentNames)], screen: screen, family: "tabControl")
    }

    func testAccessibleHiddenPartialViewController() throws {
        try runScan(screen: "AccessibleHiddenPartialViewController")
    }


    // MARK: - New rules: role trait, state trait, button, form label, custom action, touch event
    //
    // These scan their screen and assert the rows its doc comment promises (only the eleven
    // rules' own titles are counted; other families judge the same screens).


    private enum Title {
        static let roleFail = "Accessibility role trait does not match element type"
        static let rolePass = "Accessibility role trait correctly matches element type"
        static let statePass = "Accessibility state trait correctly reflects element's actual state"
        static let notInteractive = "Verify if button does not require interaction"
        static let disabledUndefined = "Disabled state of button not defined"
        static let hiddenButton = "Button hidden from screen reader users"
        static let missingVisualLabel = "Missing visual label for form control"
        static let gestureNoAlternative = "Complex gesture has no accessibility alternative"
        static let gestureAlternative = "Custom action present for gesture"
        static let touchDown = "Action fires on touch down instead of touch up"
        static let touchUp = "Action fires on touch up, allowing cancellation"
        static let errorNotAnnounced = "Error message not announced by screen reader"
        static let borderContrast = "Insufficient color contrast for border of form controls"
        static let nonTextContrast = "Insufficient color contrast for non-text element"
        static let loadingContrast = "Insufficient color contrast for loading indicator"
        static let focusObscured = "Check if focus indicator is obscured by another element"
        static let modalNoControls = "Modal has no keyboard-focusable interactive controls"
        static let modalInaccessible = "Modal dialog inaccessible for screen reader users"
        static let tabHidden = "Verify if Tab is hidden from assistive technologies correctly"  // BB40036
        static let segmentNames = "Verify if accessible name specified for segmented control is descriptive"  // BB40037
        static let segmentTextNoName = "Missing accessible name for segmented control"                // BB40038
        static let segmentImageNoName = "Missing accessible name for image based segmented control"   // BB40039
        static let titleSpecified = "Title is specified for screen"
        static let gestureOperable = "Gesture-only control is operable with keyboard"
        static let gestureNotOperable = "Gesture-only control not operable with keyboard"
        static let autocompleteVerify = "Verify if correct autocomplete information is provided for form field"
        static let modalCloseable = "Modal dialog can be closed"
        static let languageChange = "Change in language not defined correctly"
        static let focusOrderOk = "Screen has correct focus order"
        static let focusOrderCheck = "Check if focus order is correct on the screen"
        static let linkNotOperable = "Link not keyboard operable"
        static let controlNoFocus = "Interactive control cannot receive keyboard focus"   // BB40066
        static let hiddenFocus = "Hidden content receives keyboard focus"                // BB41015
        static let orientationCheck = "Check if all the content is available when the device orientation is changed to landscape or portrait mode"
        static let orientationLocked = "Screen is locked in orientation"
        static let mapPass = "Map view has a text alternative"
        static let mapFail = "Missing textual description for map"
        static let adjustablePass = "Adjustable element exposes accessibilityValue"
        static let adjustableFail = "Adjustable element missing accessibilityValue"
        static let errorSuggestion = "Error message is accessible and includes a suggestion to fix it"
        static let modalScreenReaderPass = "Modal dialog is accessible for screen reader users"                       // BB40116
        static let modalKeyboardPass = "Modal contains keyboard-focusable controls — keyboard focus can be contained"  // BB40245
        static let loadingContrastPass = "Loading indicator has sufficient contrast with its background"              // BB40065
        static let nonTextContrastPass = "Non-text element has sufficient contrast with its background"         //BB40061
        static let liveRegionFail = "Live region not defined for dynamic content"                                      // BB40103
        static let liveRegionPass = "Live region is defined for dynamic content"                                       // BB40104
    }

    private let allTitles: Set<String> = [
        Title.roleFail, Title.rolePass, Title.statePass, Title.notInteractive, Title.disabledUndefined,
        Title.hiddenButton, Title.missingVisualLabel, Title.gestureNoAlternative, Title.gestureAlternative,
        Title.touchDown, Title.touchUp, Title.errorNotAnnounced, Title.borderContrast, Title.nonTextContrast,
        Title.loadingContrast, Title.focusObscured, Title.modalNoControls, Title.modalInaccessible,
        Title.tabHidden, Title.segmentNames, Title.segmentTextNoName, Title.segmentImageNoName, Title.titleSpecified, Title.gestureOperable, Title.gestureNotOperable,
        Title.autocompleteVerify, Title.modalCloseable, Title.languageChange,
        Title.focusOrderOk, Title.focusOrderCheck, Title.linkNotOperable, Title.controlNoFocus,
        Title.orientationCheck, Title.orientationLocked,
        Title.mapPass, Title.mapFail, Title.adjustablePass, Title.adjustableFail, Title.errorSuggestion,
        Title.modalScreenReaderPass, Title.modalKeyboardPass, Title.loadingContrastPass,
        Title.liveRegionFail, Title.liveRegionPass,Title.nonTextContrastPass,
    ]

    /// "<status> <title>" for every row of the eleven rules, sorted, so a screen's whole
    /// verdict is one array comparison.
    /// The rule family a new-rule screen demonstrates. The scan is narrowed to it, so another
    /// group's rules (every button also earns a role-trait Pass) cannot change a count.
    private static func family(of screen: String) -> String? {
        let families = ["RoleTrait": "roleTrait", "StateTrait": "stateTrait", "Button": "button",
                        "FormLabel": "formLabel", "CustomAction": "customAction", "TouchEvent": "pointerCancellation",
                        "ErrorMessage": "errorMessage", "NonTextContrast": "nonTextContrast", "FocusObscured": "focusObscured",
                        "Modal": "modal", "TabControl": "tabControl", "ScreenTitle": "screenTitle",
                        "GestureKeyboard": "gestureKeyboard", "Autocomplete": "autocomplete", "ModalClose": "modalClose",
                        "LanguageChange": "languageChange", "FocusOrder": "focusOrder", "FocusOrderOverlap": "focusOrder", "KeyboardLink": "keyboard", "Orientation": "orientation",
                        "Map": "map", "AdjustableValue": "adjustableValue", "ErrorSuggestion": "errorSuggestion",
                        "ModalScreenReader": "modalScreenReader", "ModalKeyboard": "modalKeyboard",
                        "LoadingContrast": "nonTextContrast", "LiveRegion": "liveRegion"]
        // Longest stem first: "AccessibleModalClose…" also contains "AccessibleModal".
        return families.filter { screen.contains("Accessible\($0.key)") }
            .max { $0.key.count < $1.key.count }?.value
    }

    private func rows(_ screen: String, family: String? = nil, file: StaticString = #filePath, line: UInt = #line) throws -> [String] {
        try runScan(screen: screen, family: family ?? Self.family(of: screen), includePasses: true, file: file, line: line)
            .filter { allTitles.contains($0.rule) }
            .map { "\($0.status) \($0.rule)" }
            .sorted()
    }

    private func expect(_ pairs: [(Int, String, String)], screen: String, family: String? = nil,
                        file: StaticString = #filePath, line: UInt = #line) throws {
        let expected = pairs.flatMap { Array(repeating: "\($0.1) \($0.2)", count: $0.0) }.sorted()
        XCTAssertEqual(try rows(screen, family: family, file: file, line: line), expected, file: file, line: line)
    }

    // MARK: - Modal screen reader (BB40116), modal keyboard (BB40245), loading contrast (BB40065), live region (BB40103 / BB40104)
    // Each screen is scanned in the family of the rule it demonstrates; the failing side of the two modal
    // rules is read from family "modal".

    func testAccessibleModalScreenReaderPassViewController() throws {
        try expect([(2, "Pass", Title.modalScreenReaderPass)], screen: "AccessibleModalScreenReaderPassViewController")
        try expect([], screen: "AccessibleModalScreenReaderPassViewController", family: "modal")
    }

    func testAccessibleModalScreenReaderPartialViewController() throws {
        try expect([(1, "Pass", Title.modalScreenReaderPass)], screen: "AccessibleModalScreenReaderPartialViewController")
        try expect([(1, "Fail", Title.modalInaccessible)], screen: "AccessibleModalScreenReaderPartialViewController", family: "modal")
    }

    func testAccessibleModalScreenReaderFailViewController() throws {
        try expect([], screen: "AccessibleModalScreenReaderFailViewController")
        try expect([(1, "Fail", Title.modalInaccessible)], screen: "AccessibleModalScreenReaderFailViewController", family: "modal")
    }

    func testAccessibleModalKeyboardPassViewController() throws {
        try expect([(1, "Pass", Title.modalKeyboardPass)], screen: "AccessibleModalKeyboardPassViewController")
        try expect([], screen: "AccessibleModalKeyboardPassViewController", family: "modal")
    }

    func testAccessibleModalKeyboardPartialViewController() throws {
        try expect([(1, "Pass", Title.modalKeyboardPass)], screen: "AccessibleModalKeyboardPartialViewController")
        try expect([(1, "Fail", Title.modalNoControls), (1, "Fail", Title.modalInaccessible)],
                   screen: "AccessibleModalKeyboardPartialViewController", family: "modal")
    }

    func testAccessibleModalKeyboardFailViewController() throws {
        try expect([], screen: "AccessibleModalKeyboardFailViewController")
        try expect([(1, "Fail", Title.modalNoControls), (1, "Fail", Title.modalInaccessible)],
                   screen: "AccessibleModalKeyboardFailViewController", family: "modal")
    }

    func testAccessibleLoadingContrastPassViewController() throws {
        try expect([(2, "Pass", Title.loadingContrastPass)], screen: "AccessibleLoadingContrastPassViewController")
    }

    func testAccessibleLoadingContrastPartialViewController() throws {
        try expect([(1, "Fail", Title.loadingContrast), (1, "Pass", Title.loadingContrastPass)],
                   screen: "AccessibleLoadingContrastPartialViewController")
    }

    func testAccessibleLoadingContrastFailViewController() throws {
        // Eight cases, LOAD-CONTRAST-FAIL-01…08, each one Fail (BB40064): spinner, progress default,
        // progress bar, pull-to-refresh, button spinner, progress ring, animated dots, skeleton.
        try expect([(8, "Fail", Title.loadingContrast)], screen: "AccessibleLoadingContrastFailViewController")
    }

    func testAccessibleLiveRegionPassViewController() throws {
        try expect([(2, "Pass", Title.liveRegionPass)], screen: "AccessibleLiveRegionPassViewController")
    }

    func testAccessibleLiveRegionPartialViewController() throws {
        try expect([(1, "Pass", Title.liveRegionPass), (1, "Fail", Title.liveRegionFail)],
                   screen: "AccessibleLiveRegionPartialViewController")
    }

    func testAccessibleLiveRegionSpinnerFailViewController() throws {
        try expect([(1, "Fail", Title.liveRegionFail)], screen: "AccessibleLiveRegionSpinnerFailViewController", family: "liveRegion")
    }

    func testAccessibleLiveRegionAutoUpdateFailViewController() throws {
        try expect([(1, "Fail", Title.liveRegionFail)], screen: "AccessibleLiveRegionAutoUpdateFailViewController", family: "liveRegion")
    }

    func testAccessibleLiveRegionFailViewController() throws {
        // The screen is one custom status card (DeliveryStatusCardView) with no live region: one Fail (BB40103).
        try expect([(1, "Fail", Title.liveRegionFail)], screen: "AccessibleLiveRegionFailViewController")
    }


    // MARK: - Map text alternative (BB40140 / BB40141)

    func testAccessibleMapPassViewController() throws {
        try runScan(screen: "AccessibleMapPassViewController", family: "map")
    }

    func testAccessibleMapFailViewController() throws {
        try runScan (screen: "AccessibleMapFailViewController", family: "map")
    }

    func testAccessibleMapPartialViewController() throws {
        try runScan(screen: "AccessibleMapPartialViewController", family: "map")
    }

    // MARK: - Adjustable value (BB40278 / BB40279)

    func testAccessibleAdjustableValuePassViewController() throws {
        try expect([(4, "Pass", Title.adjustablePass)], screen: "AccessibleAdjustableValuePassViewController")
    }

    func testAccessibleAdjustableValueFailViewController() throws {
        try expect([(3, "Fail", Title.adjustableFail)], screen: "AccessibleAdjustableValueFailViewController")
    }

    func testAccessibleAdjustableValuePartialViewController() throws {
        try expect([(2, "Pass", Title.adjustablePass), (1, "Fail", Title.adjustableFail)],
                   screen: "AccessibleAdjustableValuePartialViewController")
    }

    // MARK: - Error suggestion (BB40097) — a Pass-only rule

    func testAccessibleErrorSuggestionPassViewController() throws {
        try expect([(2, "Pass", Title.errorSuggestion)], screen: "AccessibleErrorSuggestionPassViewController")
    }

    func testAccessibleErrorSuggestionFailViewController() throws {
        // No error both reaches VoiceOver and suggests a fix; the hidden one is BB40095's.
        try expect([], screen: "AccessibleErrorSuggestionFailViewController")
    }

    func testAccessibleErrorSuggestionPartialViewController() throws {
        try expect([(1, "Pass", Title.errorSuggestion)], screen: "AccessibleErrorSuggestionPartialViewController")
    }

    // MARK: - Role trait (BB40274 / BB40275)

    func testAccessibleRoleTraitPassViewController() throws {
        try expect([(5, "Pass", Title.rolePass)], screen: "AccessibleRoleTraitPassViewController")
    }

    func testAccessibleRoleTraitFailViewController() throws {
        try expect([(5, "Fail", Title.roleFail)], screen: "AccessibleRoleTraitFailViewController")
    }

    func testAccessibleRoleTraitPartialViewController() throws {
        try expect([(2, "Pass", Title.rolePass), (2, "Fail", Title.roleFail)],
                   screen: "AccessibleRoleTraitPartialViewController")
    }

    // MARK: - State trait (BB40277) — a Pass-only rule

    func testAccessibleStateTraitPassViewController() throws {
        try expect([(2, "Pass", Title.statePass)], screen: "AccessibleStateTraitPassViewController")
    }

    func testAccessibleStateTraitFailViewController() throws {
        // Wrong state is not a BB40277 row; the disabled button that dropped .notEnabled is the
        // Button group's finding (BB40079).
        try expect([], screen: "AccessibleStateTraitFailViewController")
    }

    func testAccessibleStateTraitPartialViewController() throws {
        try expect([(1, "Pass", Title.statePass)], screen: "AccessibleStateTraitPartialViewController")
    }

    // MARK: - Button (BB40001 / BB40079; BB40078 is suppressed in favour of BB40046)

    func testAccessibleButtonPassViewController() throws {
        try expect([], screen: "AccessibleButtonPassViewController")
    }

    func testAccessibleButtonFailViewController() throws {
        try expect([(2, "Validate", Title.notInteractive), (2, "Fail", Title.disabledUndefined)],
                   screen: "AccessibleButtonFailViewController")
    }

    func testAccessibleButtonPartialViewController() throws {
        try expect([(1, "Validate", Title.notInteractive), (1, "Fail", Title.disabledUndefined)],
                   screen: "AccessibleButtonPartialViewController")
    }

    // MARK: - Button disabled state (BB40079)

    func testAccessibleButtonDisabledPassViewController() throws {
        try expect([], screen: "AccessibleButtonDisabledPassViewController")
    }

    /// BB40079 is the disabled state itself: a button that is disabled and had .notEnabled
    /// taken away. A button that only looks disabled (grey styling, dimmed, "disabled" in its
    /// label, a custom view) is not the state and is not reported. Here that is the "Save"
    /// button whose traits were overwritten; the one with interaction switched off is the
    /// "needs no interaction" check.
    func testAccessibleButtonDisabledFailViewController() throws {
        try runScan(screen: "AccessibleButtonDisabledFailViewController")
    }

    func testAccessibleButtonDisabledPartialViewController() throws {
        try expect([(1, "Fail", Title.disabledUndefined)], screen: "AccessibleButtonDisabledPartialViewController")
    }

    // MARK: - Form label (BB40093) — the Pass id, BB40094, is not reported

    func testAccessibleFormLabelPassViewController() throws {
        try expect([], screen: "AccessibleFormLabelPassViewController")
    }

    func testAccessibleFormLabelFailViewController() throws {
        try expect([(2, "Fail", Title.missingVisualLabel)], screen: "AccessibleFormLabelFailViewController")
    }

    func testAccessibleFormLabelPartialViewController() throws {
        try expect([(1, "Fail", Title.missingVisualLabel)], screen: "AccessibleFormLabelPartialViewController")
    }

    // MARK: - Custom action (BB40190 / BB40191)

    func testAccessibleCustomActionPassViewController() throws {
        try expect([(4, "Pass", Title.gestureAlternative)], screen: "AccessibleCustomActionPassViewController")
    }

    func testAccessibleCustomActionFailViewController() throws {
        try expect([(4, "Fail", Title.gestureNoAlternative)], screen: "AccessibleCustomActionFailViewController")
    }

    func testAccessibleCustomActionPartialViewController() throws {
        try expect([(2, "Pass", Title.gestureAlternative), (2, "Fail", Title.gestureNoAlternative)],
                   screen: "AccessibleCustomActionPartialViewController")
    }

    // MARK: - Touch event (BB40136 / BB40137)

    func testAccessibleTouchEventPassViewController() throws {
        try expect([(3, "Pass", Title.touchUp)], screen: "AccessibleTouchEventPassViewController")
    }

    func testAccessibleTouchEventFailViewController() throws {
        try expect([(3, "Fail", Title.touchDown)], screen: "AccessibleTouchEventFailViewController")
    }

    func testAccessibleTouchEventPartialViewController() throws {
        try expect([(2, "Pass", Title.touchUp), (2, "Fail", Title.touchDown)],
                   screen: "AccessibleTouchEventPartialViewController")
    }

    // MARK: - Batch 2: error message, non-text contrast, focus obscured, modal, tab control, screen title

    // Error message

    func testAccessibleErrorMessagePassViewController() throws {
        try expect([], screen: "AccessibleErrorMessagePassViewController")
    }

    func testAccessibleErrorMessagePartialViewController() throws {
        try expect([(2, "Fail", Title.errorNotAnnounced)], screen: "AccessibleErrorMessagePartialViewController")
    }

    func testAccessibleErrorMessageFailViewController() throws {
        try expect([(3, "Fail", Title.errorNotAnnounced)], screen: "AccessibleErrorMessageFailViewController")
    }

    // Non-text contrast

    func testAccessibleNonTextContrastPassViewController() throws {
        try expect([(2, "Pass", Title.loadingContrastPass), (2, "Pass", Title.nonTextContrastPass)], screen: "AccessibleNonTextContrastPassViewController")
    }

    func testAccessibleNonTextContrastPartialViewController() throws {
        try expect([(1, "Fail", Title.loadingContrast), (1, "Pass", Title.loadingContrastPass), (1, "Fail", Title.nonTextContrast), (1, "Pass", Title.nonTextContrastPass)], screen: "AccessibleNonTextContrastPartialViewController")
    }

    func testAccessibleNonTextContrastFailViewController() throws {
        try expect([(1, "Fail", Title.borderContrast), (2, "Fail", Title.loadingContrast), (2, "Fail", Title.nonTextContrast)], screen: "AccessibleNonTextContrastFailViewController")
    }

    // Focus obscured

    func testAccessibleFocusObscuredPassViewController() throws {
        try expect([], screen: "AccessibleFocusObscuredPassViewController")
    }

    func testAccessibleFocusObscuredPartialViewController() throws {
        try expect([(1, "Validate", Title.focusObscured)], screen: "AccessibleFocusObscuredPartialViewController")
    }

    func testAccessibleFocusObscuredFailViewController() throws {
        try expect([(3, "Validate", Title.focusObscured)], screen: "AccessibleFocusObscuredFailViewController")
    }

    // Modal

    func testAccessibleModalPassViewController() throws {
        try expect([], screen: "AccessibleModalPassViewController")
    }

    func testAccessibleModalPartialViewController() throws {
        try expect([(1, "Fail", Title.modalNoControls), (2, "Fail", Title.modalInaccessible)], screen: "AccessibleModalPartialViewController")
    }

    func testAccessibleModalFailViewController() throws {
        try expect([(2, "Fail", Title.modalNoControls), (2, "Fail", Title.modalInaccessible)], screen: "AccessibleModalFailViewController")
    }

    // Tab control

    // One Validate row for each control whose segments all have a name, and one Fail row for each
    // segment with no name.

    /// Case 06, "Map": iOS drops a UIAction's title when it has an image too, so it has no name.
    func testAccessibleTabControlPassViewController() throws {
        try expect([(11, "Validate", Title.segmentNames), (1, "Fail", Title.segmentImageNoName)],
                   screen: "AccessibleTabControlPassViewController")
    }

    /// Text: case 02. Images: cases 04, 06, 07 (see the Pass test), 08, 10, 12 and 14.
    func testAccessibleTabControlPartialViewController() throws {
        try expect([(6, "Validate", Title.segmentNames), (2, "Fail", Title.segmentTextNoName), (13, "Fail", Title.segmentImageNoName)],
                   screen: "AccessibleTabControlPartialViewController")
    }

    /// Text: cases 02 and 03. Images: cases 01, 04, 07, 08, 09, 12, 13 and 14. The names to check are
    /// poor ones, such as "Segment 1".
    func testAccessibleTabControlFailViewController() throws {
        try expect([(4, "Validate", Title.segmentNames), (4, "Fail", Title.segmentTextNoName), (16, "Fail", Title.segmentImageNoName)],
                   screen: "AccessibleTabControlFailViewController")
    }

    // Screen title

    func testAccessibleScreenTitlePassViewController() throws {
        try expect([(1, "Pass", Title.titleSpecified)], screen: "AccessibleScreenTitlePassViewController")
    }

    func testAccessibleScreenTitlePartialViewController() throws {
        try expect([(1, "Pass", Title.titleSpecified)], screen: "AccessibleScreenTitlePartialViewController")
    }

    func testAccessibleScreenTitleFailViewController() throws {
        try expect([], screen: "AccessibleScreenTitleFailViewController")
    }

    // MARK: - Batch 3: gesture keyboard, autocomplete, modal close, language change, focus order

    // GestureKeyboard

    func testAccessibleGestureKeyboardPassViewController() throws {
        try expect([(2, "Pass", Title.gestureOperable)], screen: "AccessibleGestureKeyboardPassViewController")
    }

    func testAccessibleGestureKeyboardFailViewController() throws {
        try expect([(2, "Fail", Title.gestureNotOperable)], screen: "AccessibleGestureKeyboardFailViewController")
    }

    func testAccessibleGestureKeyboardPartialViewController() throws {
        try expect([(1, "Pass", Title.gestureOperable), (1, "Fail", Title.gestureNotOperable)], screen: "AccessibleGestureKeyboardPartialViewController")
    }

    // Autocomplete

    func testAccessibleAutocompletePassViewController() throws {
        try expect([], screen: "AccessibleAutocompletePassViewController")
    }

    func testAccessibleAutocompleteFailViewController() throws {
        try expect([(2, "Validate", Title.autocompleteVerify)], screen: "AccessibleAutocompleteFailViewController")
    }

    func testAccessibleAutocompletePartialViewController() throws {
        try expect([(1, "Validate", Title.autocompleteVerify)], screen: "AccessibleAutocompletePartialViewController")
    }

    // ModalClose

    func testAccessibleModalClosePassViewController() throws {
        try expect([(1, "Pass", Title.modalCloseable)], screen: "AccessibleModalClosePassViewController", family: "modalClose")
        try expect([], screen: "AccessibleModalClosePassViewController", family: "modal")
    }

    func testAccessibleModalCloseFailViewController() throws {
        try expect([], screen: "AccessibleModalCloseFailViewController", family: "modalClose")
        try expect([(1, "Fail", Title.modalInaccessible)], screen: "AccessibleModalCloseFailViewController", family: "modal")
    }

    func testAccessibleModalClosePartialViewController() throws {
        try expect([(1, "Pass", Title.modalCloseable)], screen: "AccessibleModalClosePartialViewController", family: "modalClose")
        try expect([(1, "Fail", Title.modalInaccessible)], screen: "AccessibleModalClosePartialViewController", family: "modal")
    }

    // LanguageChange

    func testAccessibleLanguageChangePassViewController() throws {
        try expect([], screen: "AccessibleLanguageChangePassViewController")
    }

    /// The French review quote, with no language set, in an English app. It is one passage in
    /// one language, not a change of language inside one text, so it is BB40109 — not BB40107.
    func testAccessibleLanguageChangeFailViewController() throws {
        try expect([], screen: "AccessibleLanguageChangeFailViewController")
        let mismatches = try runScan(screen: "AccessibleLanguageChangeFailViewController", family: "language", includePasses: true)
            .filter { $0.rule == LanguageTitle.mismatch }
        XCTAssertEqual(mismatches.count, 1, mismatches.map(\.detail).joined(separator: "\n"))
        XCTAssertTrue(mismatches.first?.detail.contains("(fr)") == true, mismatches.first?.detail ?? "")
    }

    func testAccessibleLanguageChangePartialViewController() throws {
        try expect([(1, "Fail", Title.languageChange)], screen: "AccessibleLanguageChangePartialViewController")
    }

    // FocusOrder

    func testAccessibleFocusOrderPassViewController() throws {
        try expect([(1, "Pass", Title.focusOrderOk)], screen: "AccessibleFocusOrderPassViewController")
    }

    func testAccessibleFocusOrderFailViewController() throws {
        try expect([(1, "Validate", Title.focusOrderCheck)], screen: "AccessibleFocusOrderFailViewController")
    }

    // Focus order, broken through what is on screen. Each case is its own screen class
    // (the scan cannot tap the segmented control).

    /// FO-01: the covered Register panel is still focusable — the focus-obscured rule sees the
    /// four Register controls; the focus-order rule has no explicit order to judge.
    func testAccessibleFocusOrderOverlapFailViewController() throws {
        try expect([(4, "Validate", Title.focusObscured)],
                   screen: "AccessibleFocusOrderOverlapFailViewController", family: "focusObscured")
        try expect([], screen: "AccessibleFocusOrderOverlapFailViewController", family: "focusOrder")
    }

    /// FO-02: two sibling groups interleave, so focus goes Full name, PIN code, Address, City.
    func testAccessibleFocusOrderOverlapGroupsFailViewController() throws {
        try expect([(1, "Validate", Title.focusOrderCheck)],
                   screen: "AccessibleFocusOrderOverlapGroupsFailViewController", family: "focusOrder")
    }

    /// FO-03: the non-modal sheet is a modal-containment problem, not a focus-order one.
    func testAccessibleFocusOrderOverlapSheetFailViewController() throws {
        try expect([], screen: "AccessibleFocusOrderOverlapSheetFailViewController", family: "focusOrder")
    }

    func testAccessibleFocusOrderPartialViewController() throws {
        try expect([(1, "Pass", Title.focusOrderOk), (1, "Validate", Title.focusOrderCheck)], screen: "AccessibleFocusOrderPartialViewController")
    }

    /// Every screen in one run — the combined report, as before.
    func testAllScreens() throws {
        try runScan(screen: nil)
    }
}
