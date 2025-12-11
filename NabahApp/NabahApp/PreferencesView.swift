import SwiftUI

struct PreferencesView: View {
    let interests = ["المناسبات الوطنية", "الحملات التطوعية", "المبادرات الحكومية", "الفعاليات العامة (معارض ومؤتمرات)"]
    let cities = ["الرياض", "جدة", "الدمام", "مكة المكرمة", "المدينة المنورة", "القصيم", "الشرقية", "عسير", "تبوك", "حائل", "جازان", "نجران", "الباحة", "الجوف", "الحدود الشمالية"]
    let notificationOptions = ["إشعار (Push)", "رسالة نصية (SMS)", "بريد إلكتروني (Email)"]
    
    @State private var selectedInterests: Set<String> = []
    @State private var selectedCity: String = "الرياض"
    @State private var selectedNotificationMethod: String = "إشعار (Push)"
    @State private var navigateToSuccess = false
    @EnvironmentObject var settingsManager: AppSettings
    
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            Color.appBackground.ignoresSafeArea()
            
            ScrollView {
                VStack(alignment: .trailing, spacing: 20) {
                    Text("تخصيص اهتماماتك").font(.title).fontWeight(.bold).foregroundColor(.appMainText)
                    
                    Text("اختر ما يهمك لتلقي تنبيهات مُفلترة وذكية فقط.").font(.subheadline).foregroundColor(.appSecondaryText)
                    
                    interestGrid
                    
                    Divider().background(Color.appSecondaryText)
                    
                    citySelection
                    
                    notificationPicker
                    
                    Spacer()
                    
                    Button("حفظ التفضيلات وقبول الخدمة") {
                        // 🚨 يجب حفظ الاهتمامات هنا أولاً
                        settingsManager.selectedInterests = selectedInterests
                        settingsManager.selectedCity = selectedCity
                        settingsManager.notificationMethod = selectedNotificationMethod
                        
                        navigateToSuccess = true
                    }
                    .frame(maxWidth: .infinity).padding().background(Color.appPrimary).foregroundColor(.black).font(.headline).cornerRadius(12)
                }
                .padding(.top, 20)
                .padding(.bottom, 100)
            }
            .padding(.horizontal, 20)
            
            NavigationLink(destination: ChatBotView()) {
                FloatingAIButtonContent()
            }
            .padding(.leading, 20)
            .padding(.bottom, 75)
        }
        .navigationTitle("تفضيلات الخدمة")
        .navigationBarTitleDisplayMode(.inline)
        .navigationDestination(isPresented: $navigateToSuccess) { SuccessView() }
    }
    
    func toggleInterest(_ interest: String) {
        if selectedInterests.contains(interest) { selectedInterests.remove(interest) } else { selectedInterests.insert(interest) }
    }
    
    func icon(for interest: String) -> String {
        switch interest {
        case "المناسبات الوطنية": return "flag.fill"
        case "الحملات التطوعية": return "hand.raised.fill"
        case "المبادرات الحكومية": return "building.columns.fill"
        case "الفعاليات العامة (معارض ومؤتمرات)": return "calendar.badge.plus"
        default: return "tag.fill"
        }
    }
    
    var interestGrid: some View {
        VStack(alignment: .trailing, spacing: 10) {
            Text("فئات الاهتمام").font(.headline).foregroundColor(.appMainText)
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 15) {
                ForEach(interests, id: \.self) { interest in
                    InterestCard(
                        title: interest,
                        iconName: icon(for: interest),
                        isSelected: selectedInterests.contains(interest)
                    ) {
                        toggleInterest(interest)
                    }
                }
            }
        }
    }
    
    var citySelection: some View {
        VStack(alignment: .trailing) {
            Text("المدن والمناطق الجغرافية").foregroundColor(.appSecondaryText).font(.caption)
            
            Picker("اختر مدينتك", selection: $selectedCity) {
                ForEach(cities, id: \.self) { city in
                    Text(city).tag(city).foregroundColor(.appMainText)
                }
            }
            .pickerStyle(.menu).background(Color.appCard).cornerRadius(10).colorScheme(.dark)
        }.frame(maxWidth: .infinity, alignment: .trailing)
    }
    
    var notificationPicker: some View {
        VStack(alignment: .trailing) {
            Text("نوع التنبيه المفضّل").foregroundColor(.appSecondaryText).font(.caption)
            
            Picker("الطريقة", selection: $selectedNotificationMethod) {
                ForEach(notificationOptions, id: \.self) { option in
                    Text(option).tag(option).foregroundColor(.appMainText)
                }
            }
            .pickerStyle(.menu).background(Color.appCard).cornerRadius(10).colorScheme(.dark)
        }.frame(maxWidth: .infinity, alignment: .trailing)
    }
}

struct InterestCard: View {
    let title: String
    let iconName: String
    let isSelected: Bool
    let action: () -> Void
    
    @State private var isPressed: Bool = false
    
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: iconName)
                .font(.title2)
                .foregroundColor(isSelected ? .black : .appPrimary)
            
            Text(title)
                .font(.subheadline)
                .fontWeight(.medium)
                .multilineTextAlignment(.center)
        }
        .padding(15)
        .frame(maxWidth: .infinity, minHeight: 80)
        .background(isSelected ? Color.appPrimary : Color.appCard)
        .foregroundColor(isSelected ? .black : .appMainText)
        .cornerRadius(10)
        .shadow(color: isSelected ? Color.appPrimary.opacity(0.4) : .clear, radius: 5)
        
        .scaleEffect(isPressed ? 0.95 : 1.0)
        .onLongPressGesture(minimumDuration: 0.1, pressing: { pressing in
            withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                isPressed = pressing
            }
        }, perform: action)
        .onTapGesture(perform: action)
    }
}

struct FloatingAIButtonContent: View {
    var body: some View {
        Image("RobotIcon")
            .resizable().scaledToFit().frame(width: 30)
            .padding(20)
            .background(Color.appPrimary)
            .foregroundColor(.black)
            .clipShape(Circle())
            .shadow(radius: 5)
    }
}
