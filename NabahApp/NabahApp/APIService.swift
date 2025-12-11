// [ملف: APIService.swift]
import Foundation

class ChatBotAPIService {
    
    // ⚠️ 1. نقطة النهاية (Endpoint URL) الافتراضية للتشات بوت (OpenAI-compatible service)
    private static let apiURL = URL(string: "https://api.openai.com/v1/chat/completions")!
    
    // ⚠️ 2. مفتاح API السري الخاص بك للمصادقة (Bearer Token)
    private static let apiKey = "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"

    // نماذج Codable لطلب API
    struct ChatRequest: Codable {
        let model: String = "gpt-3.5-turbo"
        let messages: [MessagePayload]
        let stream: Bool = false
    }

    struct MessagePayload: Codable {
        let role: String
        let content: String
    }

    // نماذج Codable لاستقبال استجابة API
    struct ChatResponse: Codable {
        let choices: [Choice]
    }

    struct Choice: Codable {
        let message: MessagePayload
    }

    // 🚀 دالة إرسال الرسالة غير المتزامنة (async)
    public static func sendMessage(prompt: String, city: String) async throws -> String {
        
        let requestBody = ChatRequest(messages: [
            // رسالة النظام لإعداد النموذج
            MessagePayload(role: "system", content: "أنت مساعد ذكي متخصص في فعاليات ومبادرات السعودية، الرد يجب أن يكون مرتبطاً بمنطقة: \(city)"),
            // رسالة المستخدم
            MessagePayload(role: "user", content: prompt)
        ])

        var request = URLRequest(url: apiURL)
        request.httpMethod = "POST"
        request.setValue("Bearer \(apiKey)", forHTTPHeaderField: "Authorization")
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        let encoder = JSONEncoder()
        request.httpBody = try encoder.encode(requestBody)

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
            let errorDetails = String(data: data, encoding: .utf8) ?? "تفاصيل الخطأ غير متوفرة."
            print("API Error Response (\((response as? HTTPURLResponse)?.statusCode ?? 0)): \(errorDetails)")
            throw URLError(.badServerResponse)
        }

        let decodedResponse = try JSONDecoder().decode(ChatResponse.self, from: data)
        
        return decodedResponse.choices.first?.message.content ?? "لم أتلق ردًا واضحًا من الخادم."
    }
}
