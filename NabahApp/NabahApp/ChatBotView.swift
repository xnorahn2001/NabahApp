import SwiftUI
import Foundation

struct Message: Identifiable {
    let id = UUID()
    let text: String
    let isUser: Bool
}

struct ChatBotView: View {
    
    @EnvironmentObject var settingsManager: AppSettings
    
    @State private var messages: [Message] = [
        Message(text: "أهلاً بك في نظام نَبّه يمكنك سؤالي عن فعاليات منطقتك أو توصيات.", isUser: false)
    ]
    @State private var currentInput: String = ""
    @State private var isLoadingResponse = false
    
    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()
            
            VStack(spacing: 0) {
                messagesList
                inputField
            }
        }
        .navigationTitle("المساعد الذكي (AI)")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    var messagesList: some View {
        ScrollViewReader { proxy in
            ScrollView {
                VStack(alignment: .trailing, spacing: 15) {
                    ForEach(messages) { message in
                        MessageBubble(message: message)
                            .id(message.id)
                    }
                    if isLoadingResponse {
                        ProgressView()
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                }
                .padding(.horizontal)
                .padding(.top, 10)
            }
            .onChange(of: messages.count) { _ in
                withAnimation {
                    proxy.scrollTo(messages.last?.id, anchor: .bottom)
                }
            }
        }
    }
    
    var inputField: some View {
        HStack {
            TextField("اكتب سؤالك هنا...", text: $currentInput)
                .padding(10)
                .background(Color.appCard)
                .foregroundColor(.appMainText)
                .cornerRadius(10)
                .onSubmit { sendMessage() }
            
            Button { sendMessage() } label: {
                Image(systemName: "paperplane.fill")
                    .foregroundColor(.black)
                    .padding(10)
                    .background(currentInput.isEmpty || isLoadingResponse ? Color.appSecondaryText.opacity(0.4) : Color.appPrimary)
                    .cornerRadius(10)
            }
            .disabled(currentInput.isEmpty || isLoadingResponse)
        }
        .padding()
        .background(Color.appBackground)
    }
    
    func sendMessage() {
        guard !currentInput.isEmpty else { return }
        let userMessage = currentInput.trimmingCharacters(in: .whitespacesAndNewlines)
        messages.append(Message(text: userMessage, isUser: true))
        
        processBotResponse(for: userMessage)
        currentInput = ""
    }
    
    func processBotResponse(for message: String) {
        Task {
            await MainActor.run { isLoadingResponse = true }
            
            let userCity = settingsManager.selectedCity
            
            let response = await BotResponseGenerator.generateResponse(for: message, in: userCity)
            
            await MainActor.run {
                messages.append(Message(text: response, isUser: false))
                isLoadingResponse = false
            }
        }
    }
}

struct MessageBubble: View {
    let message: Message
    
    var body: some View {
        HStack {
            if message.isUser { Spacer() }
            
            Text(message.text)
                .padding(12)
                .background(message.isUser ? Color.appPrimary : Color.appCard)
                .foregroundColor(message.isUser ? .black : .appMainText)
                .cornerRadius(18, corners: message.isUser ? [.topLeft, .topRight, .bottomLeft] : [.topLeft, .topRight, .bottomRight])
                .fixedSize(horizontal: false, vertical: true)
                .frame(maxWidth: 300, alignment: message.isUser ? .trailing : .leading)

            if !message.isUser { Spacer() }
        }
    }
}

struct RoundedCorner: Shape {
    var radius: CGFloat = .infinity
    var corners: UIRectCorner = .allCorners

    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(roundedRect: rect, byRoundingCorners: corners, cornerRadii: CGSize(width: radius, height: radius))
        return Path(path.cgPath)
    }
}

extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape(RoundedCorner(radius: radius, corners: corners))
    }
}
