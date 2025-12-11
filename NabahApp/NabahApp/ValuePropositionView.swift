import SwiftUI

struct ValuePropositionView: View {
    
    @EnvironmentObject var settingsManager: AppSettings
    
    @State private var isAnimating = false
    
    @State private var shouldTransition = false
    
    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()
            
            VStack(spacing: 30) {
                
                Image(systemName: "bell.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 80, height: 80)
                    .foregroundColor(.appPrimary)
                    .rotationEffect(Angle(degrees: isAnimating ? 10 : -10))
                
                
                Text("خدمة نَبّه تنبيهاتك الحكومية في مكان واحد")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)
                    .foregroundColor(.appMainText)
                
                Text("كن أول من يعلم بالميزة المُخصصة لتنبيهك بالأشياء والمستجدات التي تهمّك تحديداً مثل المبادرات، الفعاليات الحكومية بناءً على اهتماماتك وموقعك.")
                    .font(.body)
                    .multilineTextAlignment(.center)
                    .foregroundColor(.appSecondaryText)
                    .padding(.horizontal)
                
                Spacer()
                
                // 4. زر البدء
                Button("تفضل الله يحييك") {
                    shouldTransition = true
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.appPrimary)
                .foregroundColor(.black)
                .font(.headline)
                .cornerRadius(12)
            }
            .padding(20)
        }
        .onAppear {
            withAnimation(Animation.easeInOut(duration: 1.5).repeatForever(autoreverses: true)) {
                isAnimating = true
            }
        }
        .navigationDestination(isPresented: $shouldTransition) {
             PreferencesView()
        }
    }
}
