import Foundation
import Combine
    public struct Event: Identifiable, Codable {
        public let id: UUID;
        public let title: String;
        public let time: String;
        public let location: String
    public let organization: String?; public let description: String?; public let category: String; public let reason: String?

    public init(id: UUID = UUID(), title: String, time: String, location: String, organization: String?, description: String?, category: String, reason: String?) {
        self.id = id; self.title = title; self.time = time; self.location = location
        self.organization = organization; self.description = description; self.category = category; self.reason = reason
    }
}

public struct ScheduledNotification: Identifiable, Codable {
    
    public let id: String;
    public let eventTitle: String;
    public let category: String;
    public let scheduledDate: Date;
    public let isRecurring: Bool;
    public let type: NotificationType
}
public enum NotificationType: String, Codable {
    case timeBased = "time"
    case locationBased = "location"
}

public struct AIKeyword: Decodable { public let keyword: String; public let response: String }

public struct AIRegionData: Decodable {
    private enum CodingKeys: String, CodingKey { case region = "المنطقة"; case keywords = "Keywords" }
    public let region: String; public let keywords: [AIKeyword]
}

public class BotResponseGenerator {
    
    public static func generateResponse(for message: String, in city: String) async -> String {
        do {
            let response = try await ChatBotAPIService.sendMessage(prompt: message, city: city)
            return response
        } catch {
            print("API Error: \(error)")
            return "عذراً، حدث خطأ في الاتصال بالمساعد الذكي. يرجى التحقق من اتصال الإنترنت أو مفتاح الـ API."
        }
    }
    
}

public class DataProvider: ObservableObject {
    public static var mockEvents: [Event] = [
        Event(title: "اجتماع فريق التصميم", time: "10:00 AM", location: "قاعة B", organization: "التسويق", description: nil, category: "عمل", reason: nil)
    ]
}
