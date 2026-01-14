import SwiftUI

struct OrdersView: View {
    @EnvironmentObject var vm: BusinessViewModel

    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                ForEach(vm.businesses) { business in
                    if let orders = vm.businessOrders[business.id], !orders.isEmpty {
                        VStack(alignment: .leading, spacing: 8) {
                            Text(business.name)
                                .font(.title2)
                                .bold()
                                .foregroundColor(VoraTheme.mint)
                                .padding(.bottom, 4)

                            ForEach(orders) { order in
                                VStack(alignment: .leading, spacing: 4) {
                                    Text("Order ID: \(String(order.id.prefix(6)))") // <-- FIXED
                                        .font(.headline)
                                        .foregroundColor(VoraTheme.white)
                                    Text("Total: $\(order.total, specifier: "%.2f")")
                                        .foregroundColor(VoraTheme.mint)
                                        .bold()

                                    ForEach(order.items) { item in
                                        Text("\(item.name) x\(item.quantity)")
                                            .foregroundColor(.white.opacity(0.7))
                                            .font(.caption)
                                    }
                                }
                                .padding()
                                .background(VoraTheme.card)
                                .cornerRadius(12)
                                .shadow(radius: 2)
                                .padding(.bottom, 4)
                            }

                            
                           
                        }
                        .padding(.horizontal)
                        .padding(.top, 8)
                    }
                }

                if vm.businessOrders.values.allSatisfy({ $0.isEmpty }) || vm.businessOrders.isEmpty {
                    Text("No orders yet.")
                        .foregroundColor(.white.opacity(0.7))
                        .padding(.top, 50)
                }
            }
        }
        .background(VoraTheme.background.ignoresSafeArea())
        .navigationTitle("Orders")
    }
}
