import SwiftUI
struct SettingsView: View {
    @EnvironmentObject var settingsManager: AppSettings
    @State private var serviceEnabled: Bool = true
    @State private var notificationFrequency: String = "حسب الحدث فورياً"
    @State private var dailyTime: Date = Calendar.current.date(bySettingHour: 9, minute: 0, second: 0, of: Date())!
    
    @State private var showingAIAvailabilityAlert = false
        let frequencies = ["حسب الحدث فورياً", "يومياً", "أسبوعياً"]
    
    var body: some View {
            ZStack {
                Color.appBackground.ignoresSafeArea()
                
                List {
                    Section(header: Text("حالة الخدمة").foregroundColor(.appPrimary)) {
                        Toggle("تشغيل/إيقاف خدمة \"نَبّه\"", isOn: $settingsManager.serviceEnabled)
                                                .tint(.appPrimary)
                                                .listRowBackground(Color.appCard)
                                        }
                
                    Section(header: Text("تكرار وتوقيت التنبيهات").foregroundColor(.appPrimary)) {
                        Picker("نوع وصول الإشعارات", selection: $settingsManager.notificationMethod) {
                                                ForEach(settingsManager.notificationMethods, id: \.self) { freq in
                                                    Text(freq)
                                                }
                                            }
                                            .listRowBackground(Color.appCard)
                        if settingsManager.notificationMethod != "حسب الحدث فورياً" {
                                                DatePicker("تحديد توقيت", selection: $dailyTime, displayedComponents: .hourAndMinute)
                                                    .listRowBackground(Color.appCard)
                                            }
                                        }
                    Section(header: Text("إدارة الاهتمامات").foregroundColor(.appPrimary)) {
                                        // الروابط ستذهب إلى PreferencesView التي يجب تعديلها أيضاً
                                        NavigationLink("تعديل فئات الاهتمامات المختارة", destination: PreferencesView())
                                            .listRowBackground(Color.appCard)
                                        
                                        NavigationLink("تعديل المدن والمناطق الجغرافية", destination: PreferencesView())
                                            .listRowBackground(Color.appCard)
                                    }
                
                    Section(header: Text("الإجراءات").foregroundColor(.appPrimary)) {
                                        Button("مسح سجل التنبيهات") { settingsManager.clearAlertsHistory() }
                                            .foregroundColor(.red).listRowBackground(Color.appCard)
                    Button {
                        showingAIAvailabilityAlert = true
                    } label: {
                        HStack {
                            Text("شاهد كيف سيظهر الإشعار في هاتفك")
                            Spacer()
                            Image(systemName: "eye.fill")
                        }
                    }
                    .listRowBackground(Color.appCard)
                }
            }
            .scrollContentBackground(.hidden)
            .colorScheme(.dark)
            .environment(\.layoutDirection, .rightToLeft)
            .navigationTitle("الإعدادات")
            .navigationBarTitleDisplayMode(.large)
        }
        .alert("معاينة الإشعار", isPresented: $showingAIAvailabilityAlert) {
            Button("حسناً") { }
        } message: {
            Text("هذا نص مُحاكي لإشعار جديد يصلك.")
        }
    }
}
