import SwiftUI
import AVFoundation

struct SuccessView: View {
    
    @EnvironmentObject var settingsManager: AppSettings
    
    @State private var navigateToDashboard = false
    @State private var audioPlayer: AVAudioPlayer?
        private func getSuccessSoundFileName() -> String {
        let selected = settingsManager.selectedInterests
        
        if selected.contains("المناسبات الوطنية") {
            return "اليوم-الوطني"
        }
        
        if selected.contains("الحملات التطوعية") {
            return "تطوع"
        }
        
        if selected.contains("المبادرات الحكومية") {
            return "مبادرة-حكوميه"
        }
        
        if selected.contains("الفعاليات العامة (معارض ومؤتمرات)") {
            return "فعاليات-عامه"
        }
        
        return "فعاليات-عامه"
    }
    
    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()
            
            VStack(spacing: 30) {
                Image(systemName: "checkmark.circle.fill")
                    .resizable().scaledToFit()
                    .frame(width: 100, height: 100)
                    .foregroundColor(.appPrimary)
                    .padding(.top, 50)
                
                Text("تم تفعيل خدمة نَبّه بنجاح")
                    .font(.title).fontWeight(.bold)
                    .multilineTextAlignment(.center)
                    .foregroundColor(.appMainText)
                
                Text("أصبحت جاهزاً الآن ستصلك تنبيهات مخصصة وفورية بناءً على تفضيلاتك.")
                    .font(.body)
                    .multilineTextAlignment(.center)
                    .foregroundColor(.appSecondaryText)
                    .padding(.horizontal)
                
                Spacer()
                
                Button(" لوحة التحكم") {
                    audioPlayer?.stop()
                    navigateToDashboard = true
                }
                .frame(maxWidth: .infinity).padding().background(Color.appPrimary).foregroundColor(.black).font(.headline).cornerRadius(12)
            }
            .padding(20)
        }
        .onAppear {
            let soundFile = getSuccessSoundFileName()
            playSound(sound: soundFile, type: "mp3")
          
        }
        .navigationDestination(isPresented: $navigateToDashboard) {
            DashboardView()
        }
        .navigationBarBackButtonHidden(true)
    }
    
    func playSound(sound: String, type: String) {
        if let path = Bundle.main.path(forResource: sound, ofType: type) {
            do {
                try AVAudioSession.sharedInstance().setCategory(.playback, mode: .default, options: [.mixWithOthers])
                try AVAudioSession.sharedInstance().setActive(true)
                
                audioPlayer = try AVAudioPlayer(contentsOf: URL(fileURLWithPath: path))
                audioPlayer?.play()
            } catch {
                print("Error setting up or playing sound: \(error.localizedDescription)")
            }
        } else {
            print("Error: File path not found in bundle for: \(sound).\(type)")
            print("DEBUG: The sound file being sought is: \(sound).\(type)")
        }
    }
}

