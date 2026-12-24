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

    // MARK: - Interactive control name screens

    func testAccessibleInteractiveControlPassViewController() throws {
        try runScan(screen: "AccessibleInteractiveControlPassViewController")
    }

    func testAccessibleInteractiveControlFailViewController() throws {
        try runScan(screen: "AccessibleInteractiveControlFailViewController")
    }

    func testAccessibleInteractiveControlPartialViewController() throws {
        try runScan(screen: "AccessibleInteractiveControlPartialViewController")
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
        let c = try counts("AccessibleOrientationPassViewController")
        assertCount(c, Title.orientationCheck, 1)
        assertCount(c, Title.orientationLocked, 0)
    }

    /// The ORIENT-FAIL menu. It rotates freely and holds no failure itself: the eight cases are
    /// the screens it opens, each scanned below as its own screen.
    func testAccessibleOrientationFailViewController() throws {
        let c = try counts("AccessibleOrientationFailViewController")
        assertCount(c, Title.orientationCheck, 1)
        assertCount(c, Title.orientationLocked, 0)
    }

    // MARK: - ORIENT-FAIL-01…08 (BB40055 / BB40056)
    //
    // Only a screen locked to one orientation fails (BB40056). A screen that rotates gets the
    // manual check (BB40055), even when its content is blocked, sideways, disabled or cut off
    // in one orientation: the tester confirms that by rotating the device.

    /// 01: locked to portrait.
    func testPortraitOnlyLockDemo() throws {
        let c = try counts("PortraitOnlyLockDemo", family: "orientation")
        assertCount(c, Title.orientationLocked, 1)
        assertCount(c, Title.orientationCheck, 0)
    }

    /// 02: locked to landscape.
    func testLandscapeOnlyLockDemo() throws {
        let c = try counts("LandscapeOnlyLockDemo", family: "orientation")
        assertCount(c, Title.orientationLocked, 1)
        assertCount(c, Title.orientationCheck, 0)
    }

    /// 03: allows every orientation until the device turns, then forces portrait from
    /// viewWillTransition. A scan never rotates the device, so it sees a screen that rotates
    /// and can only ask for the manual check.
    func testRuntimeForcedPortraitDemo() throws {
        let c = try counts("RuntimeForcedPortraitDemo", family: "orientation")
        assertCount(c, Title.orientationCheck, 1)
        assertCount(c, Title.orientationLocked, 0)
    }

    /// 04: a full-screen "Please rotate your device to portrait" overlay in landscape.
    func testRotateDeviceOverlayDemo() throws {
        let c = try counts("RotateDeviceOverlayDemo", family: "orientation")
        assertCount(c, Title.orientationCheck, 1)
        assertCount(c, Title.orientationLocked, 0)
    }

    /// 05: the content container is turned −90° in landscape.
    func testCounterRotatedContentDemo() throws {
        let c = try counts("CounterRotatedContentDemo", family: "orientation")
        assertCount(c, Title.orientationCheck, 1)
        assertCount(c, Title.orientationLocked, 0)
    }

    /// 06: the terms and Submit button are hidden in landscape. Hidden content leaves nothing
    /// to inspect, so this stays the manual check.
    func testContentHiddenInLandscapeDemo() throws {
        let c = try counts("ContentHiddenInLandscapeDemo", family: "orientation")
        assertCount(c, Title.orientationCheck, 1)
        assertCount(c, Title.orientationLocked, 0)
    }

    /// 07: UPI ID, Amount and Pay are disabled in landscape under "Available in portrait only".
    func testControlsDisabledInLandscapeDemo() throws {
        let c = try counts("ControlsDisabledInLandscapeDemo", family: "orientation")
        assertCount(c, Title.orientationCheck, 1)
        assertCount(c, Title.orientationLocked, 0)
    }

    /// 08: in landscape the fixed-height, clipping container cuts off Phone and Save address.
    func testContentClippedInLandscapeDemo() throws {
        let c = try counts("ContentClippedInLandscapeDemo", family: "orientation")
        assertCount(c, Title.orientationCheck, 1)
        assertCount(c, Title.orientationLocked, 0)
    }

    func testAccessibleOrientationPartialViewController() throws {
        let c = try counts("AccessibleOrientationPartialViewController")
        assertCount(c, Title.orientationLocked, 1)
        assertCount(c, Title.orientationCheck, 0)
    }

    // MARK: - Keyboard Control screens (BB40066, was BB41036)

    func testAccessibleKeyboardControlPassViewController() throws {
        let c = try counts("AccessibleKeyboardControlPassViewController", family: "keyboard")
        assertCount(c, Title.controlNoFocus, 0)
    }

    func testAccessibleKeyboardControlPartialViewController() throws {
        let c = try counts("AccessibleKeyboardControlPartialViewController", family: "keyboard")
        assertCount(c, Title.controlNoFocus, 1)
    }

    func testAccessibleKeyboardControlFailViewController() throws {
        let c = try counts("AccessibleKeyboardControlFailViewController", family: "keyboard")
        assertCount(c, Title.controlNoFocus, 2)
    }

    /// FO-01..03. Every control on it CAN take keyboard focus, so BB40066 says nothing; the four
    /// Register controls covered by the opaque Sign in panel are hidden content that still
    /// takes focus (BB41015).
    func testAccessibleFocusOrderCasesFailViewController() throws {
        let c = try counts("AccessibleFocusOrderCasesFailViewController", family: "keyboard")
        assertCount(c, Title.hiddenFocus, 4)
        assertCount(c, Title.controlNoFocus, 0)
    }

    // MARK: - Keyboard Focus screen (BB40066) — probe

    func testAccessibleKeyboardFocusFailViewController() throws {
        let all = try runScan(screen: "AccessibleKeyboardFocusFailViewController", family: "keyboard", includePasses: true)
        for row in all { print("KFPROBE \(row.status) \(row.rule) | \(row.class) | \(row.element) | \(row.detail)") }
        print("KFPROBE total \(all.count)")
    }

    // MARK: - Keyboard Link screens (BB41067) — a Fail-only rule

    func testAccessibleKeyboardLinkPassViewController() throws {
        let c = try counts("AccessibleKeyboardLinkPassViewController")
        assertCount(c, Title.linkNotOperable, 0)
    }

    func testAccessibleKeyboardLinkFailViewController() throws {
        let c = try counts("AccessibleKeyboardLinkFailViewController")
        assertCount(c, Title.linkNotOperable, 2)
    }

    func testAccessibleKeyboardLinkPartialViewController() throws {
        let c = try counts("AccessibleKeyboardLinkPartialViewController")
        assertCount(c, Title.linkNotOperable, 1)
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

    func testAccessibleImageDescriptionPassViewController() throws {
        try runScan(screen: "AccessibleImageDescriptionPassViewController")
    }

    func testAccessibleImageDescriptionFailViewController() throws {
        try runScan(screen: "AccessibleImageDescriptionFailViewController")
    }

    func testAccessibleImageDescriptionPartialViewController() throws {
        try runScan(screen: "AccessibleImageDescriptionPartialViewController")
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

    func testAccessibleLanguageContentPassViewController() throws {
        let c = try counts("AccessibleLanguageContentPassViewController", family: "language")
        assertCount(c, LanguageTitle.matches, 5)
        assertCount(c, LanguageTitle.missing, 0)
        assertCount(c, LanguageTitle.wrong, 0)
        assertCount(c, LanguageTitle.mismatch, 0)
    }

    func testAccessibleLanguageContentPartialViewController() throws {
        let c = try counts("AccessibleLanguageContentPartialViewController", family: "language")
        assertCount(c, LanguageTitle.missing, 3)
        assertCount(c, LanguageTitle.matches, 2)
        assertCount(c, LanguageTitle.wrong, 0)
        assertCount(c, LanguageTitle.mismatch, 0)
    }

    /// Every element declares a language, but the wrong one (BB40111), plus one correct
    /// control (ILANG-CTRL-08, BB40112).
    ///
    /// ILANG-FAIL-05 is not counted: A11yInspectTestCases 1.3.9 does not check the
    /// .accessibilitySpeechLanguage of a part of an attributed string, so the Japanese phrase
    /// tagged "zh-CN" gets no row. When the framework learns to check it, this becomes 7 fails.
    func testAccessibleLanguageContentFailViewController() throws {
        let c = try counts("AccessibleLanguageContentFailViewController", family: "language")
        assertCount(c, LanguageTitle.wrong, 6)
        assertCount(c, LanguageTitle.matches, 1)
        assertCount(c, LanguageTitle.missing, 0)
        assertCount(c, LanguageTitle.mismatch, 0)
    }

    // MARK: - Hidden from Screen Reader screens

    func testAccessibleHiddenPassViewController() throws {
        try runScan(screen: "AccessibleHiddenPassViewController")
    }

    func testAccessibleHiddenFailViewController() throws {
        try runScan(screen: "AccessibleHiddenFailViewController")
    }

    /// Segments and custom tabs VoiceOver cannot reach are BB40046 Fails, one per control:
    /// cases 01, 02 and 07 give one each, 05 gives two tabs and 06 three. The two tab bars
    /// (03, 04) are BB40036, which asks a person to confirm. 08 is reachable and gives none.
    func testAccessibleHiddenTabsFailViewController() throws {
        let screen = "AccessibleHiddenTabsFailViewController"
        let hidden = try counts(screen, family: "screenReaderHidden")
        assertCount(hidden, Title.hiddenControl, 8)
        let tabs = try counts(screen, family: "tabControl")
        assertCount(tabs, Title.tabHidden, 2)
    }

    func testAccessibleHiddenPartialViewController() throws {
        try runScan(screen: "AccessibleHiddenPartialViewController")
    }


    // MARK: - Rule titles and counting helpers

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
        static let tabHidden = "Check if tab control needs to be hidden for screen reader user"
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
        static let segmentedDescriptive = "Verify if accessible name specified for segmented control is descriptive"  // BB40037
        static let segmentedMissingName = "Missing accessible name for segmented control"                             // BB40038
        static let segmentedImageMissingName = "Missing accessible name for image segmented control"                  // BB40039
        static let hiddenControl = "Interactive controls hidden from screen reader user"           // BB40046
    }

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

    // counts(...) scans one screen and returns how many rows the scanner reported for each
    // rule title (Fail, Pass and Validate rows alike). assertCount(...) then checks one title.
    // A title the scanner did not report counts as 0, so `assertCount(c, X, 0)` asserts that
    // rule stayed silent. When an assertCount fails, its message lists everything the
    // scanner did report for that screen, so a wrong family or a renamed title shows at once.
    //
    //     let c = try counts("AccessibleTouchEventFailViewController")
    //     assertCount(c, Title.touchDown, 3)
    //     assertCount(c, Title.touchUp, 0)

    private typealias Counts = [String: Int]

    /// Rows per rule title. `family` defaults to the one derived from the screen name.
    private func counts(_ screen: String, family: String? = nil,
                        file: StaticString = #filePath, line: UInt = #line) throws -> Counts {
        let rows = try runScan(screen: screen, family: family ?? Self.family(of: screen),
                               includePasses: true, file: file, line: line)
        return rows.reduce(into: Counts()) { $0[$1.rule, default: 0] += 1 }
    }

    /// Asserts the scanner reported `title` exactly `expected` times.
    private func assertCount(_ c: Counts, _ title: String, _ expected: Int,
                             file: StaticString = #filePath, line: UInt = #line) {
        let found = c.sorted { $0.key < $1.key }
            .map { "    \($0.value) × \($0.key)" }
            .joined(separator: "\n")
        XCTAssertEqual(c[title, default: 0], expected,
                       "\"\(title)\" — the scanner reported:\n\(found.isEmpty ? "    nothing" : found)",
                       file: file, line: line)
    }

    // MARK: - Modal screen reader (BB40116), modal keyboard (BB40245), loading contrast (BB40065), live region (BB40103 / BB40104)
    // Each screen is scanned in the family of the rule it demonstrates; the failing side of the two modal
    // rules is read from family "modal".

    func testAccessibleModalScreenReaderPassViewController() throws {
        let c = try counts("AccessibleModalScreenReaderPassViewController")
        assertCount(c, Title.modalScreenReaderPass, 2)
        let modal = try counts("AccessibleModalScreenReaderPassViewController", family: "modal")
        assertCount(modal, Title.modalInaccessible, 0)
        assertCount(modal, Title.modalNoControls, 0)
    }

    func testAccessibleModalScreenReaderPartialViewController() throws {
        let c = try counts("AccessibleModalScreenReaderPartialViewController")
        assertCount(c, Title.modalScreenReaderPass, 1)
        let modal = try counts("AccessibleModalScreenReaderPartialViewController", family: "modal")
        assertCount(modal, Title.modalInaccessible, 1)
        assertCount(modal, Title.modalNoControls, 0)
    }

    func testAccessibleModalScreenReaderFailViewController() throws {
        let c = try counts("AccessibleModalScreenReaderFailViewController")
        assertCount(c, Title.modalScreenReaderPass, 0)
        let modal = try counts("AccessibleModalScreenReaderFailViewController", family: "modal")
        assertCount(modal, Title.modalInaccessible, 1)
        assertCount(modal, Title.modalNoControls, 0)
    }

    func testAccessibleModalKeyboardPassViewController() throws {
        let c = try counts("AccessibleModalKeyboardPassViewController")
        assertCount(c, Title.modalKeyboardPass, 1)
        let modal = try counts("AccessibleModalKeyboardPassViewController", family: "modal")
        assertCount(modal, Title.modalNoControls, 0)
        assertCount(modal, Title.modalInaccessible, 0)
    }

    func testAccessibleModalKeyboardPartialViewController() throws {
        let c = try counts("AccessibleModalKeyboardPartialViewController")
        assertCount(c, Title.modalKeyboardPass, 1)
        let modal = try counts("AccessibleModalKeyboardPartialViewController", family: "modal")
        assertCount(modal, Title.modalNoControls, 1)
        assertCount(modal, Title.modalInaccessible, 1)
    }

    func testAccessibleModalKeyboardFailViewController() throws {
        let c = try counts("AccessibleModalKeyboardFailViewController")
        assertCount(c, Title.modalKeyboardPass, 0)
        let modal = try counts("AccessibleModalKeyboardFailViewController", family: "modal")
        assertCount(modal, Title.modalNoControls, 1)
        assertCount(modal, Title.modalInaccessible, 1)
    }

    func testAccessibleLoadingContrastPassViewController() throws {
        let c = try counts("AccessibleLoadingContrastPassViewController")
        assertCount(c, Title.loadingContrastPass, 2)
        assertCount(c, Title.loadingContrast, 0)
    }

    func testAccessibleLoadingContrastPartialViewController() throws {
        let c = try counts("AccessibleLoadingContrastPartialViewController")
        assertCount(c, Title.loadingContrast, 1)
        assertCount(c, Title.loadingContrastPass, 1)
    }

    func testAccessibleLoadingContrastFailViewController() throws {
        // Eight cases, LOAD-CONTRAST-FAIL-01…08, each one Fail (BB40064): spinner, progress default,
        // progress bar, pull-to-refresh, button spinner, progress ring, animated dots, skeleton.
        let c = try counts("AccessibleLoadingContrastFailViewController")
        assertCount(c, Title.loadingContrast, 8)
        assertCount(c, Title.loadingContrastPass, 0)
    }

    func testAccessibleLiveRegionPassViewController() throws {
        let c = try counts("AccessibleLiveRegionPassViewController")
        assertCount(c, Title.liveRegionPass, 2)
        assertCount(c, Title.liveRegionFail, 0)
    }

    func testAccessibleLiveRegionPartialViewController() throws {
        let c = try counts("AccessibleLiveRegionPartialViewController")
        assertCount(c, Title.liveRegionPass, 1)
        assertCount(c, Title.liveRegionFail, 1)
    }

    func testAccessibleLiveRegionSpinnerFailViewController() throws {
        let c = try counts("AccessibleLiveRegionSpinnerFailViewController", family: "liveRegion")
        assertCount(c, Title.liveRegionFail, 1)
        assertCount(c, Title.liveRegionPass, 0)
    }

    func testAccessibleLiveRegionAutoUpdateFailViewController() throws {
        let c = try counts("AccessibleLiveRegionAutoUpdateFailViewController", family: "liveRegion")
        assertCount(c, Title.liveRegionFail, 1)
        assertCount(c, Title.liveRegionPass, 0)
    }

    func testAccessibleLiveRegionFailViewController() throws {
        // The screen is one custom status card (DeliveryStatusCardView) with no live region: one Fail (BB40103).
        let c = try counts("AccessibleLiveRegionFailViewController")
        assertCount(c, Title.liveRegionFail, 1)
        assertCount(c, Title.liveRegionPass, 0)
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
        let c = try counts("AccessibleAdjustableValuePassViewController")
        assertCount(c, Title.adjustablePass, 4)
        assertCount(c, Title.adjustableFail, 0)
    }

    func testAccessibleAdjustableValueFailViewController() throws {
        let c = try counts("AccessibleAdjustableValueFailViewController")
        assertCount(c, Title.adjustableFail, 3)
        assertCount(c, Title.adjustablePass, 0)
    }

    func testAccessibleAdjustableValuePartialViewController() throws {
        let c = try counts("AccessibleAdjustableValuePartialViewController")
        assertCount(c, Title.adjustablePass, 2)
        assertCount(c, Title.adjustableFail, 1)
    }

    // MARK: - Error suggestion (BB40097) — a Pass-only rule

    func testAccessibleErrorSuggestionPassViewController() throws {
        let c = try counts("AccessibleErrorSuggestionPassViewController")
        assertCount(c, Title.errorSuggestion, 2)
    }

    // No error both reaches VoiceOver and suggests a fix; the hidden one is BB40095's.
    func testAccessibleErrorSuggestionFailViewController() throws {
        let c = try counts("AccessibleErrorSuggestionFailViewController")
        assertCount(c, Title.errorSuggestion, 0)
    }

    func testAccessibleErrorSuggestionPartialViewController() throws {
        let c = try counts("AccessibleErrorSuggestionPartialViewController")
        assertCount(c, Title.errorSuggestion, 1)
    }

    // MARK: - Role trait (BB40274 / BB40275)

    func testAccessibleRoleTraitPassViewController() throws {
        let c = try counts("AccessibleRoleTraitPassViewController")
        assertCount(c, Title.rolePass, 5)
        assertCount(c, Title.roleFail, 0)
    }

    func testAccessibleRoleTraitFailViewController() throws {
        let c = try counts("AccessibleRoleTraitFailViewController")
        assertCount(c, Title.roleFail, 5)
        assertCount(c, Title.rolePass, 0)
    }

    func testAccessibleRoleTraitPartialViewController() throws {
        let c = try counts("AccessibleRoleTraitPartialViewController")
        assertCount(c, Title.rolePass, 2)
        assertCount(c, Title.roleFail, 2)
    }

    // MARK: - State trait (BB40277) — a Pass-only rule

    func testAccessibleStateTraitPassViewController() throws {
        let c = try counts("AccessibleStateTraitPassViewController")
        assertCount(c, Title.statePass, 2)
    }

    // Wrong state is not a BB40277 row; the disabled button that dropped .notEnabled is the
    // Button group's finding (BB40079).
    func testAccessibleStateTraitFailViewController() throws {
        let c = try counts("AccessibleStateTraitFailViewController")
        assertCount(c, Title.statePass, 0)
    }

    func testAccessibleStateTraitPartialViewController() throws {
        let c = try counts("AccessibleStateTraitPartialViewController")
        assertCount(c, Title.statePass, 1)
    }

    // MARK: - Button (BB40001 / BB40079; BB40078 is suppressed in favour of BB40046)

    func testAccessibleButtonPassViewController() throws {
        let c = try counts("AccessibleButtonPassViewController")
        assertCount(c, Title.notInteractive, 0)
        assertCount(c, Title.disabledUndefined, 0)
        assertCount(c, Title.hiddenButton, 0)
    }

    func testAccessibleButtonFailViewController() throws {
        let c = try counts("AccessibleButtonFailViewController")
        assertCount(c, Title.notInteractive, 2)
        assertCount(c, Title.disabledUndefined, 2)
        assertCount(c, Title.hiddenButton, 0)
    }

    func testAccessibleButtonPartialViewController() throws {
        let c = try counts("AccessibleButtonPartialViewController")
        assertCount(c, Title.notInteractive, 1)
        assertCount(c, Title.disabledUndefined, 1)
        assertCount(c, Title.hiddenButton, 0)
    }

    // MARK: - Button disabled state (BB40079)

    func testAccessibleButtonDisabledPassViewController() throws {
        let c = try counts("AccessibleButtonDisabledPassViewController")
        assertCount(c, Title.disabledUndefined, 0)
        assertCount(c, Title.notInteractive, 0)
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
        let c = try counts("AccessibleButtonDisabledPartialViewController")
        assertCount(c, Title.disabledUndefined, 1)
    }

    // MARK: - Form label (BB40093) — the Pass id, BB40094, is not reported

    func testAccessibleFormLabelPassViewController() throws {
        let c = try counts("AccessibleFormLabelPassViewController")
        assertCount(c, Title.missingVisualLabel, 0)
    }

    func testAccessibleFormLabelFailViewController() throws {
        let c = try counts("AccessibleFormLabelFailViewController")
        assertCount(c, Title.missingVisualLabel, 2)
    }

    func testAccessibleFormLabelPartialViewController() throws {
        let c = try counts("AccessibleFormLabelPartialViewController")
        assertCount(c, Title.missingVisualLabel, 1)
    }

    // MARK: - Custom action (BB40190 / BB40191)

    func testAccessibleCustomActionPassViewController() throws {
        let c = try counts("AccessibleCustomActionPassViewController")
        assertCount(c, Title.gestureAlternative, 4)
        assertCount(c, Title.gestureNoAlternative, 0)
    }

    func testAccessibleCustomActionFailViewController() throws {
        let c = try counts("AccessibleCustomActionFailViewController")
        assertCount(c, Title.gestureNoAlternative, 4)
        assertCount(c, Title.gestureAlternative, 0)
    }

    func testAccessibleCustomActionPartialViewController() throws {
        let c = try counts("AccessibleCustomActionPartialViewController")
        assertCount(c, Title.gestureAlternative, 2)
        assertCount(c, Title.gestureNoAlternative, 2)
    }

    // MARK: - Touch event (BB40136 / BB40137)

    func testAccessibleTouchEventPassViewController() throws {
        let c = try counts("AccessibleTouchEventPassViewController")
        assertCount(c, Title.touchUp, 3)
        assertCount(c, Title.touchDown, 0)
    }

    func testAccessibleTouchEventFailViewController() throws {
        let c = try counts("AccessibleTouchEventFailViewController")
        assertCount(c, Title.touchDown, 3)
        assertCount(c, Title.touchUp, 0)
    }

    func testAccessibleTouchEventPartialViewController() throws {
        let c = try counts("AccessibleTouchEventPartialViewController")
        assertCount(c, Title.touchUp, 2)
        assertCount(c, Title.touchDown, 2)
    }

    // MARK: - Batch 2: error message, non-text contrast, focus obscured, modal, tab control, screen title

    // Error message

    func testAccessibleErrorMessagePassViewController() throws {
        let c = try counts("AccessibleErrorMessagePassViewController")
        assertCount(c, Title.errorNotAnnounced, 0)
    }

    func testAccessibleErrorMessagePartialViewController() throws {
        let c = try counts("AccessibleErrorMessagePartialViewController")
        assertCount(c, Title.errorNotAnnounced, 2)
    }

    func testAccessibleErrorMessageFailViewController() throws {
        let c = try counts("AccessibleErrorMessageFailViewController")
        assertCount(c, Title.errorNotAnnounced, 3)
    }

    // Non-text contrast

    func testAccessibleNonTextContrastPassViewController() throws {
        let c = try counts("AccessibleNonTextContrastPassViewController")
        assertCount(c, Title.loadingContrastPass, 2)
        assertCount(c, Title.nonTextContrastPass, 2)
        assertCount(c, Title.loadingContrast, 0)
        assertCount(c, Title.nonTextContrast, 0)
        assertCount(c, Title.borderContrast, 0)
    }

    func testAccessibleNonTextContrastPartialViewController() throws {
        let c = try counts("AccessibleNonTextContrastPartialViewController")
        assertCount(c, Title.loadingContrast, 1)
        assertCount(c, Title.loadingContrastPass, 1)
        assertCount(c, Title.nonTextContrast, 1)
        assertCount(c, Title.nonTextContrastPass, 1)
        assertCount(c, Title.borderContrast, 0)
    }

    func testAccessibleNonTextContrastFailViewController() throws {
        let c = try counts("AccessibleNonTextContrastFailViewController")
        assertCount(c, Title.borderContrast, 1)
        assertCount(c, Title.loadingContrast, 2)
        assertCount(c, Title.nonTextContrast, 2)
        assertCount(c, Title.loadingContrastPass, 0)
        assertCount(c, Title.nonTextContrastPass, 0)
    }

    // Focus obscured

    func testAccessibleFocusObscuredPassViewController() throws {
        let c = try counts("AccessibleFocusObscuredPassViewController")
        assertCount(c, Title.focusObscured, 0)
    }

    func testAccessibleFocusObscuredPartialViewController() throws {
        let c = try counts("AccessibleFocusObscuredPartialViewController")
        assertCount(c, Title.focusObscured, 1)
    }

    func testAccessibleFocusObscuredFailViewController() throws {
        let c = try counts("AccessibleFocusObscuredFailViewController")
        assertCount(c, Title.focusObscured, 3)
    }

    // Modal

    func testAccessibleModalPassViewController() throws {
        let c = try counts("AccessibleModalPassViewController")
        assertCount(c, Title.modalNoControls, 0)
        assertCount(c, Title.modalInaccessible, 0)
    }

    func testAccessibleModalPartialViewController() throws {
        let c = try counts("AccessibleModalPartialViewController")
        assertCount(c, Title.modalNoControls, 1)
        assertCount(c, Title.modalInaccessible, 2)
    }

    func testAccessibleModalFailViewController() throws {
        let c = try counts("AccessibleModalFailViewController")
        assertCount(c, Title.modalNoControls, 2)
        assertCount(c, Title.modalInaccessible, 2)
    }

    // Tab control (BB40037 / BB40038 / BB40039)
    // All cases sit on one screen: segmented controls, UITabBar, a custom tab strip and
    // scrolling tabs. BB40038 = no name at all (text tabs), BB40039 = icon tabs with no name,
    // BB40037 = named tabs, which a person checks are descriptive.

    func testAccessibleTabControlPassViewController() throws {
        let c = try counts("AccessibleTabControlPassViewController")
        assertCount(c, Title.segmentedDescriptive, 16)
        assertCount(c, Title.segmentedMissingName, 0)
        assertCount(c, Title.segmentedImageMissingName, 0)
    }

    func testAccessibleTabControlPartialViewController() throws {
        let c = try counts("AccessibleTabControlPartialViewController")
        assertCount(c, Title.segmentedDescriptive, 8)
        assertCount(c, Title.segmentedMissingName, 2)
        assertCount(c, Title.segmentedImageMissingName, 6)
    }

    func testAccessibleTabControlFailViewController() throws {
        let c = try counts("AccessibleTabControlFailViewController")
        assertCount(c, Title.segmentedMissingName, 6)
        assertCount(c, Title.segmentedImageMissingName, 10)
        assertCount(c, Title.segmentedDescriptive, 0)
    }

    // Screen title

    func testAccessibleScreenTitlePassViewController() throws {
        let c = try counts("AccessibleScreenTitlePassViewController")
        assertCount(c, Title.titleSpecified, 1)
    }

    func testAccessibleScreenTitlePartialViewController() throws {
        let c = try counts("AccessibleScreenTitlePartialViewController")
        assertCount(c, Title.titleSpecified, 1)
    }

    func testAccessibleScreenTitleFailViewController() throws {
        let c = try counts("AccessibleScreenTitleFailViewController")
        assertCount(c, Title.titleSpecified, 0)
    }

    // MARK: - Batch 3: gesture keyboard, autocomplete, modal close, language change, focus order

    // GestureKeyboard

    func testAccessibleGestureKeyboardPassViewController() throws {
        let c = try counts("AccessibleGestureKeyboardPassViewController")
        assertCount(c, Title.gestureOperable, 2)
        assertCount(c, Title.gestureNotOperable, 0)
    }

    func testAccessibleGestureKeyboardFailViewController() throws {
        let c = try counts("AccessibleGestureKeyboardFailViewController")
        assertCount(c, Title.gestureNotOperable, 2)
        assertCount(c, Title.gestureOperable, 0)
    }

    func testAccessibleGestureKeyboardPartialViewController() throws {
        let c = try counts("AccessibleGestureKeyboardPartialViewController")
        assertCount(c, Title.gestureOperable, 1)
        assertCount(c, Title.gestureNotOperable, 1)
    }

    // Autocomplete

    func testAccessibleAutocompletePassViewController() throws {
        let c = try counts("AccessibleAutocompletePassViewController")
        assertCount(c, Title.autocompleteVerify, 0)
    }

    func testAccessibleAutocompleteFailViewController() throws {
        let c = try counts("AccessibleAutocompleteFailViewController")
        assertCount(c, Title.autocompleteVerify, 2)
    }

    func testAccessibleAutocompletePartialViewController() throws {
        let c = try counts("AccessibleAutocompletePartialViewController")
        assertCount(c, Title.autocompleteVerify, 1)
    }

    // ModalClose

    func testAccessibleModalClosePassViewController() throws {
        let c = try counts("AccessibleModalClosePassViewController", family: "modalClose")
        assertCount(c, Title.modalCloseable, 1)
        let modal = try counts("AccessibleModalClosePassViewController", family: "modal")
        assertCount(modal, Title.modalInaccessible, 0)
        assertCount(modal, Title.modalNoControls, 0)
    }

    func testAccessibleModalCloseFailViewController() throws {
        let c = try counts("AccessibleModalCloseFailViewController", family: "modalClose")
        assertCount(c, Title.modalCloseable, 0)
        let modal = try counts("AccessibleModalCloseFailViewController", family: "modal")
        assertCount(modal, Title.modalInaccessible, 1)
        assertCount(modal, Title.modalNoControls, 0)
    }

    func testAccessibleModalClosePartialViewController() throws {
        let c = try counts("AccessibleModalClosePartialViewController", family: "modalClose")
        assertCount(c, Title.modalCloseable, 1)
        let modal = try counts("AccessibleModalClosePartialViewController", family: "modal")
        assertCount(modal, Title.modalInaccessible, 1)
        assertCount(modal, Title.modalNoControls, 0)
    }

    // LanguageChange

    func testAccessibleLanguageChangePassViewController() throws {
        let c = try counts("AccessibleLanguageChangePassViewController")
        assertCount(c, Title.languageChange, 0)
    }

    /// The French review quote, with no language set, in an English app. It is one passage in
    /// one language, not a change of language inside one text, so it is BB40109 — not BB40107.
    func testAccessibleLanguageChangeFailViewController() throws {
        let c = try counts("AccessibleLanguageChangeFailViewController")
        assertCount(c, Title.languageChange, 0)
        let mismatches = try runScan(screen: "AccessibleLanguageChangeFailViewController", family: "language", includePasses: true)
            .filter { $0.rule == LanguageTitle.mismatch }
        XCTAssertEqual(mismatches.count, 1, mismatches.map(\.detail).joined(separator: "\n"))
        XCTAssertTrue(mismatches.first?.detail.contains("(fr)") == true, mismatches.first?.detail ?? "")
    }

    func testAccessibleLanguageChangePartialViewController() throws {
        let c = try counts("AccessibleLanguageChangePartialViewController")
        assertCount(c, Title.languageChange, 1)
    }

    // FocusOrder

    func testAccessibleFocusOrderPassViewController() throws {
        let c = try counts("AccessibleFocusOrderPassViewController")
        assertCount(c, Title.focusOrderOk, 1)
        assertCount(c, Title.focusOrderCheck, 0)
    }

    func testAccessibleFocusOrderFailViewController() throws {
        let c = try counts("AccessibleFocusOrderFailViewController")
        assertCount(c, Title.focusOrderCheck, 1)
        assertCount(c, Title.focusOrderOk, 0)
    }

    // Focus order, broken through what is on screen. Each case is its own screen class
    // (the scan cannot tap the segmented control).

    /// FO-01: the covered Register panel is still focusable — the focus-obscured rule sees the
    /// four Register controls; the focus-order rule has no explicit order to judge.
    func testAccessibleFocusOrderOverlapFailViewController() throws {
        let obscured = try counts("AccessibleFocusOrderOverlapFailViewController", family: "focusObscured")
        assertCount(obscured, Title.focusObscured, 4)
        let order = try counts("AccessibleFocusOrderOverlapFailViewController", family: "focusOrder")
        assertCount(order, Title.focusOrderOk, 0)
        assertCount(order, Title.focusOrderCheck, 0)
    }

    /// FO-02: two sibling groups interleave, so focus goes Full name, PIN code, Address, City.
    func testAccessibleFocusOrderOverlapGroupsFailViewController() throws {
        let c = try counts("AccessibleFocusOrderOverlapGroupsFailViewController", family: "focusOrder")
        assertCount(c, Title.focusOrderCheck, 1)
        assertCount(c, Title.focusOrderOk, 0)
    }

    /// FO-03: the non-modal sheet is a modal-containment problem, not a focus-order one.
    func testAccessibleFocusOrderOverlapSheetFailViewController() throws {
        let c = try counts("AccessibleFocusOrderOverlapSheetFailViewController", family: "focusOrder")
        assertCount(c, Title.focusOrderOk, 0)
        assertCount(c, Title.focusOrderCheck, 0)
    }

    func testAccessibleFocusOrderPartialViewController() throws {
        let c = try counts("AccessibleFocusOrderPartialViewController")
        assertCount(c, Title.focusOrderOk, 1)
        assertCount(c, Title.focusOrderCheck, 1)
    }


    /// Every screen in one run — the combined report, as before.
    func testAllScreens() throws {
        try runScan(screen: nil)
    }
}
