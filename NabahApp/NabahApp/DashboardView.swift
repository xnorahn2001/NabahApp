import SwiftUI

struct DashboardView: View {
    @EnvironmentObject var settingsManager: AppSettings    
    let mockAlerts = [
        ("ورشة عمل: مستقبل الذكاء الاصطناعي", "الهيئة السعودية للبيانات والذكاء الاصطناعي (سدايا)", Date()),
        ("إطلاق مبادرة سقيا 2025", "وزارة البيئة والمياه والزراعة", Date().addingTimeInterval(-86400)),
        ("هاكاثون المدن الذكية", "هيئة الحكومة الرقمية", Date().addingTimeInterval(-172800)),
        ("حملة تطوعية لتنظيف حدائق الأحياء", "المنصة الوطنية للعمل التطوعي", Date().addingTimeInterval(-259200)),
        ("المعرض الدولي للكتاب", "وزارة الثقافة", Date().addingTimeInterval(86400 * 5)),
    ]
    
    let mockInterests = ["التطوع", "المبادرات الحكومية", "الهاكاثونات"]
          
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            Color.appBackground.ignoresSafeArea()
            
            VStack(alignment: .trailing, spacing: 20) {
                header
                
                interestsSummary
                
                latestAlerts
                
                Spacer()
            }
            .padding(20)
            
            NavigationLink(destination: ChatBotView()) {
                Image("RobotIcon")
                    .resizable().scaledToFit().frame(width: 30)
                    .padding(20)
                    .background(Color.appPrimary)
                    .foregroundColor(.black)
                    .clipShape(Circle())
            }
            .padding(.leading, 20)
            .padding(.bottom, 20)
        }
    }
    
    var header: some View {
        HStack {
            NavigationLink(destination: ProfileView()) {
                Image(systemName: "person.circle.fill")
                    .font(.title2)
                    .foregroundColor(.appPrimary)
            }
            
            NavigationLink(destination: SettingsView()) {
                Image(systemName: "gearshape.fill")
                    .font(.title2)
                    .foregroundColor(.appPrimary)
            }
            
            Spacer()
            
            Text("لوحة تحكم نَبّه")
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundColor(.appMainText)
        }
    }
    
    var interestsSummary: some View {
        VStack(alignment: .trailing) {
            Text("ملخص الاهتمامات").font(.headline).foregroundColor(.appPrimary)
            
            Text(mockInterests.joined(separator: "، "))
                .font(.body)
                .foregroundColor(.appMainText)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .trailing)
        .background(Color.appCard)
        .cornerRadius(10)
    }
    
    var latestAlerts: some View {
        VStack(alignment: .trailing, spacing: 10) {
            Text("آخر التنبيهات").font(.headline).foregroundColor(.appPrimary)
            
            ForEach(mockAlerts, id: \.0) { title, source, date in
                AlertRow(title: title, source: source, date: date)
            }
        }
    }
}

struct AlertRow: View {
    let title: String; let source: String; let date: Date
    
    var body: some View {
        HStack {
            Image(systemName: "chevron.left").foregroundColor(.appSecondaryText)
            
            Spacer()
            
            VStack(alignment: .trailing) {
                Text(title).font(.body).fontWeight(.medium).foregroundColor(.appMainText)
                
                HStack {
                    Text(date, style: .date)
                    Text("•")
                    Text(source)
                }
                .font(.caption).foregroundColor(.appSecondaryText)
            }
        }
        .padding(15).background(Color.appCard).cornerRadius(8)
    }
}
struct DashboardView_Previews: PreviewProvider {
    static var previews: some View {
        DashboardView()
            .environmentObject(AppSettings())
    }
}
