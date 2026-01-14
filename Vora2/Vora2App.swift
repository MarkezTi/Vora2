import SwiftUI

@main
struct Vora2App: App {
    @StateObject private var vm = BusinessViewModel()

    var body: some Scene {
        WindowGroup {
            SplashScreenView()        // << starts with the animated V intro
                .environmentObject(vm)
        }
    }
}
