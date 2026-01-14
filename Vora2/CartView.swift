import SwiftUI

struct CartView: View {
    @EnvironmentObject var vm: BusinessViewModel

    var body: some View {
        VStack {
            if vm.cart.isEmpty {
                Text("Your cart is empty").foregroundColor(.white.opacity(0.7))
                Spacer()
            } else {
                List {
                    ForEach(vm.cart) { item in
                        HStack {
                            Text(item.name).foregroundColor(VoraTheme.white)
                            Spacer()
                            Text("x\(item.quantity) - $\(item.price * Double(item.quantity), specifier: "%.2f")")
                                .foregroundColor(.white.opacity(0.7))
                        }
                    }
                    .onDelete { idx in
                        idx.forEach { vm.removeFromCart(item: vm.cart[$0]) }
                    }
                }
                Text("Total: $\(vm.cart.reduce(0) { $0 + ($1.price * Double($1.quantity)) }, specifier: "%.2f")")
                    .foregroundColor(VoraTheme.mint)
                    .bold()
                    .padding()
                Button("Checkout") {
                    vm.checkoutMock()
                }
                .padding()
                .background(VoraTheme.mint)
                .foregroundColor(.black)
                .cornerRadius(12)
            }
        }
        .navigationTitle("Cart")
        .background(VoraTheme.background.ignoresSafeArea())
    }
}
