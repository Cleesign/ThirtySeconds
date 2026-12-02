import SwiftUI
import UIKit

@main
struct ThirtySecondsApp: App {
    var body: some Scene {
        WindowGroup {
            GameView()
                .ignoresSafeArea()
                .background(Color("LaunchBackground").ignoresSafeArea())
                // Keep the screen on while the app is open, so the 30-second rounds never dim mid-turn.
                .onAppear { UIApplication.shared.isIdleTimerDisabled = true }
        }
    }
}
