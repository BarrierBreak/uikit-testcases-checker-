//
//  AccessibleMapFailViewController.swift
//  A11yInspect – UIKit fixtures
//
//  FAIL fixtures for "Missing textual description for map".
//  WCAG 2.1 SC 1.1.1 Non-text Content (Level A).
//
//  Rule: a map must have a text description (accessibilityLabel) that says
//  what it shows, so a VoiceOver user knows what the map is for.
//
//  Both maps are on THIS screen and visible at launch (no menu, no
//  navigation). Plain MKMapViews only: no custom pins, overlays or snapshots.
//
//  Elements covered (2):
//    MAP-FAIL-01  MKMapView "Store locations"   no accessibilityLabel   → Fail
//    MAP-FAIL-02  MKMapView "Delivery area"     no accessibilityLabel   → Fail
//
//  Expected: 2 × "Fail Missing textual description for map"
//
 
import MapKit
import UIKit
 
final class AccessibleMapFailViewController: UIViewController {
 
    private let stack = UIStackView()
 
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "MapFail"
        view.backgroundColor = .systemBackground
        view.accessibilityIdentifier = "AccessibleMapFail.root"
 
        stack.axis = .vertical
        stack.spacing = 6
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
 
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 12),
            stack.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -16)
        ])
 
        // 01 — ❌ FAIL: map with no accessibilityLabel.
        let storeMap = makeMap(center: .init(latitude: 19.1136, longitude: 72.8697),
                               meters: 8_000, id: "MAP-FAIL-01")
        addSection("Store locations", storeMap)
 
        // 02 — ❌ FAIL: map with no accessibilityLabel.
        let deliveryMap = makeMap(center: .init(latitude: 19.0596, longitude: 72.8295),
                                  meters: 12_000, id: "MAP-FAIL-02")
        addSection("Delivery area", deliveryMap)
    }
 
    // MARK: - Helpers
 
    private func makeMap(center: CLLocationCoordinate2D, meters: CLLocationDistance, id: String) -> MKMapView {
        let map = MKMapView()
        map.setRegion(MKCoordinateRegion(center: center, latitudinalMeters: meters, longitudinalMeters: meters),
                      animated: false)
        map.layer.cornerRadius = 10
        map.accessibilityIdentifier = id
        // No accessibilityLabel.
        map.heightAnchor.constraint(equalToConstant: 220).isActive = true
        return map
    }
 
    private func addSection(_ caption: String, _ content: UIView) {
        let label = UILabel()
        label.text = caption
        label.font = .preferredFont(forTextStyle: .headline)
        label.adjustsFontForContentSizeCategory = true
        label.accessibilityTraits = .header
        stack.addArrangedSubview(label)
        stack.addArrangedSubview(content)
        stack.setCustomSpacing(18, after: content)
    }
}
