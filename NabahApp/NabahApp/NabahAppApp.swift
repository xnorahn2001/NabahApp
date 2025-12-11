import SwiftUI
@main
struct NabahAppApp: App {
    @StateObject var settingsManager = AppSettings()
    
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                ValuePropositionView()
            }
            .environmentObject(settingsManager)
        }
    }
}
