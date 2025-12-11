import Foundation
import SwiftUI
import Combine

public class AppSettings: ObservableObject {
    
    @AppStorage("serviceEnabled") public var serviceEnabled: Bool = true
    @AppStorage("selectedCity") public var selectedCity: String = "الرياض"
    @AppStorage("notificationMethod") public var notificationMethod: String = "Push Notifications"
    @AppStorage("smartRecsEnabled") public var smartRecsEnabled: Bool = true
    @AppStorage("dataSharingEnabled") public var dataSharingEnabled: Bool = true
    
    @Published private var _selectedInterests: Set<String> = []
    @Published private var _alertsHistory: [String] = []
    @AppStorage("selectedInterestsJSON") private var selectedInterestsJSON: String = ""
    @AppStorage("alertsHistoryJSON") private var alertsHistoryJSON: String = ""
    
    public let availableInterests = ["المناسبات الوطنية", "الحملات التطوعية", "المبادرات الحكومية", "الفعاليات العامة (معارض ومؤتمرات)"]
    public let notificationMethods = ["Push Notifications", "SMS", "Email"]
    public let availableCities = ["الرياض", "جدة", "الدمام", "المدينة المنورة", "مكة المكرمة", "أبها", "القصيم", "تبوك", "حائل"]

    
    public var selectedInterests: Set<String> {
        get { _selectedInterests }
        set {
            _selectedInterests = newValue
            saveInterests()
        }
    }
    
    public var alertsHistory: [String] {
        get { _alertsHistory }
        set {
            _alertsHistory = newValue
            saveAlertsHistory()
        }
    }
    
    
    public init() {
        loadInterests()
        loadAlertsHistory()
    }
    
    private func loadInterests() {
        guard let data = selectedInterestsJSON.data(using: .utf8) else { return }
        do {
            _selectedInterests = try JSONDecoder().decode(Set<String>.self, from: data)
        } catch {
            print("Error decoding interests: \(error)")
        }
    }
    
    private func saveInterests() {
        do {
            let data = try JSONEncoder().encode(_selectedInterests)
            selectedInterestsJSON = String(data: data, encoding: .utf8) ?? ""
        } catch {
            print("Error encoding interests: \(error)")
        }
    }
    
    private func loadAlertsHistory() {
        guard let data = alertsHistoryJSON.data(using: .utf8) else { return }
        do {
            _alertsHistory = try JSONDecoder().decode([String].self, from: data)
        } catch {
            print("Error decoding alerts history: \(error)")
        }
    }
    
    private func saveAlertsHistory() {
        do {
            let data = try JSONEncoder().encode(_alertsHistory)
            alertsHistoryJSON = String(data: data, encoding: .utf8) ?? ""
        } catch {
            print("Error encoding alerts history: \(error)")
        }
    }
    
    public func toggleInterest(_ interest: String) {
        if selectedInterests.contains(interest) {
            selectedInterests.remove(interest)
        } else {
            selectedInterests.insert(interest)
        }
    }
    
    public func clearAlertsHistory() { alertsHistory = [] }
}
