import SwiftUI

struct ProfileView: View {
        @EnvironmentObject var settingsManager: AppSettings
    @Environment(\.dismiss) var dismiss 
    
    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()
            
            VStack(alignment: .trailing, spacing: 20) {
                
                HStack {
                    Spacer()
                    Button("تم") {
                        dismiss()
                    }
                    .foregroundColor(.appPrimary)
                    .padding(.top)
                }
                
                Text("الملف الشخصي والحالة")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.appMainText)
                
                ProfileDetailRow(label: "حالة التنبيهات",
                                 value: settingsManager.serviceEnabled ? "مفعلة ✅" : "متوقفة 🛑")
                ProfileDetailRow(label: "المدينة الجغرافية",
                                 value: settingsManager.selectedCity)
                
                ProfileDetailRow(label: "طريقة الإشعار",
                                 value: settingsManager.notificationMethod)
                
                VStack(alignment: .trailing, spacing: 8) {
                    Text("الاهتمامات المختارة")
                        .font(.headline)
                        .foregroundColor(.appPrimary)
                    
                    Text(settingsManager.selectedInterests.isEmpty ?
                          "لا توجد اهتمامات مختارة." :
                          settingsManager.selectedInterests.joined(separator: "، "))
                        .foregroundColor(.appMainText)
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .trailing)
                .background(Color.appCard)
                .cornerRadius(10)

                Spacer()
            }
            .padding(20)
        }
    }
}

struct ProfileDetailRow: View {
    let label: String
    let value: String
    
    var body: some View {
        HStack {
            Text(value)
                .fontWeight(.medium)
                .foregroundColor(.appPrimary)
            Spacer()
            Text(label)
                .font(.headline)
                .foregroundColor(.appSecondaryText)
        }
        .padding()
        .background(Color.appCard)
        .cornerRadius(10)
    }
}
struct ProfileView_Previews: PreviewProvider {
    static var previews: some View {
        ProfileView()
            .environmentObject(AppSettings())
    }
}
