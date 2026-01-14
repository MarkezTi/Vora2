import SwiftUI

struct BusinessDetailView: View {
    @EnvironmentObject var vm: BusinessViewModel
    var business: Business

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                Text(business.name).font(.largeTitle).bold().foregroundColor(VoraTheme.mint)
                Text(business.description).foregroundColor(.white.opacity(0.7)).padding(.bottom)

                ForEach(business.products) { product in
                    HStack {
                        VStack(alignment: .leading) {
                            Text(product.name).foregroundColor(VoraTheme.white)
                            Text("$\(product.price, specifier: "%.2f")").foregroundColor(.white.opacity(0.7))
                        }
                        Spacer()
                        Button {
                            vm.addToCart(businessId: business.id, product: product)
                        } label: {
                            Text("Add")
                                .padding(.horizontal, 12)
                                .padding(.vertical, 6)
                                .background(VoraTheme.mint)
                                .foregroundColor(.black)
                                .cornerRadius(8)
                        }
                    }
                    .padding()
                    .background(VoraTheme.card)
                    .cornerRadius(12)
                    .shadow(radius: 2)
                }
            }
            .padding()
        }
        .background(VoraTheme.background.ignoresSafeArea())
    }
}
