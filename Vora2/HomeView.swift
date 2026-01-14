import SwiftUI

struct HomeView: View {
    @EnvironmentObject var vm: BusinessViewModel

    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(colors: [.black, .mint.opacity(0.2)],
                               startPoint: .top,
                               endPoint: .bottom)
                .ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 20) {
                        Text("Welcome to Vora")
                            .font(.largeTitle.bold())
                            .foregroundColor(.mint)
                            .padding(.top, 20)

                        NavigationLink(destination: BusinessListView()) {
                            HomeCard(title: "Businesses",
                                     icon: "building.2.fill",
                                     color: .mint)
                        }

                        NavigationLink(destination: ExploreProductsView()) {
                            HomeCard(title: "Products",
                                     icon: "cart.fill",
                                     color: .white)
                        }

                        NavigationLink(destination: OrdersView()) {
                            HomeCard(title: "Orders",
                                     icon: "bag.fill",
                                     color: .mint)
                        }
                    }
                    .padding(.bottom, 40)
                }
            }
        }
    }
}

struct HomeCard: View {
    var title: String
    var icon: String
    var color: Color

    var body: some View {
        HStack {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(color)

            Text(title)
                .foregroundColor(color)
                .font(.headline)

            Spacer()
        }
        .padding()
        .background(.ultraThinMaterial)
        .cornerRadius(16)
        .shadow(radius: 3)
        .padding(.horizontal)
    }
}
