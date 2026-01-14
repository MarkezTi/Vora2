import SwiftUI

struct SplashScreenView: View {
    @State private var showV = false
    @State private var showName = false
    @State private var goHome = false

    var body: some View {
        ZStack {
            // Background
            Color.black.ignoresSafeArea()

            if goHome {
                HomeView()     // << Loads the home screen
            } else {
                VStack(spacing: 24) {

                    // Glowing mint glass V
                    ZStack {
                        RoundedRectangle(cornerRadius: 28)
                            .fill(.ultraThinMaterial)
                            .frame(width: 150, height: 150)
                            .overlay(
                                RoundedRectangle(cornerRadius: 28)
                                    .stroke(Color.mint.opacity(0.6), lineWidth: 2)
                            )
                            .shadow(color: .mint.opacity(0.7), radius: 25, x: 0, y: 0)

                        Text("V")
                            .font(.system(size: 90, weight: .bold))
                            .foregroundColor(.mint)
                            .opacity(showV ? 1 : 0)
                            .scaleEffect(showV ? 1 : 0.6)
                            .animation(.easeOut(duration: 0.7), value: showV)
                    }

                    Text("vora")
                        .font(.system(size: 36, weight: .semibold))
                        .foregroundColor(.mint)
                        .opacity(showName ? 1 : 0)
                        .animation(.easeIn(duration: 0.6).delay(0.4), value: showName)
                }
            }
        }
        .onAppear {
            withAnimation {
                showV = true
            }
            withAnimation {
                showName = true
            }

            // After animation ends, go to HomeView
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                withAnimation(.easeInOut(duration: 0.6)) {
                    goHome = true
                }
            }
        }
    }
}
