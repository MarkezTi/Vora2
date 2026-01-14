import SwiftUI

struct ContentView: View {
    @EnvironmentObject var vm: BusinessViewModel
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            NavigationStack {
                BusinessListView()
            }
            .tabItem {
                Label("Discover", systemImage: "magnifyingglass")
            }
            .tag(0)

            NavigationStack {
                CartView()
            }
            .tabItem {
                Label("Cart", systemImage: "cart.fill")
            }
            .badge(vm.cartCount)
            .tag(1)

            NavigationStack {
                OrdersView()
            }
            .tabItem {
                Label("Orders", systemImage: "list.bullet.rectangle")
            }
            .tag(2)
        }
        .accentColor(VoraTheme.mint)
        .background(VoraTheme.background.ignoresSafeArea())
    }
}
