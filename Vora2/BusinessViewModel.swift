import SwiftUI

final class BusinessViewModel: ObservableObject {
    @Published var businesses: [Business] = []
    @Published var cart: [CartItem] = []
    @Published var cartCount: Int = 0
    @Published var businessOrders: [String: [Order]] = [:]

    init() {
        loadSampleData()
    }

    func loadSampleData() {
        let bakery = Business(
            name: "Bella's Bakery",
            category: "Bakery",
            description: "Fresh cakes & pastries",
            products: [
                Product(name: "Chocolate Cake", price: 25.0, stock: 5),
                Product(name: "Cupcake Box", price: 15.0, stock: 12)
            ]
        )

        let salon = Business(
            name: "Lux Salon",
            category: "Beauty",
            description: "Hair & nails with style",
            products: [
                Product(name: "Haircut", price: 40, stock: 10),
                Product(name: "Manicure", price: 25, stock: 8)
            ]
        )

        businesses = [bakery, salon]
    }

    func addToCart(businessId: String, product: Product, qty: Int = 1) {
        guard product.stock > 0 else { return }
        if let idx = cart.firstIndex(where: { $0.productId == product.id }) {
            cart[idx].quantity += qty
        } else {
            let item = CartItem(businessId: businessId, productId: product.id, name: product.name, price: product.price, quantity: qty)
            cart.append(item)
        }
        updateCartCount()
    }

    func removeFromCart(item: CartItem) {
        cart.removeAll(where: { $0.id == item.id })
        updateCartCount()
    }

    func clearCart() {
        cart.removeAll()
        updateCartCount()
    }

    private func updateCartCount() {
        withAnimation {
            cartCount = cart.reduce(0) { $0 + $1.quantity }
        }
    }

    func checkoutMock() {
        let grouped = Dictionary(grouping: cart, by: { $0.businessId })
        var created: [Order] = []

        for (bizId, items) in grouped {
            let total = items.reduce(0) { $0 + ($1.price * Double($1.quantity)) }
            let order = Order(items: items, total: total, paid: true)
            created.append(order)
            if businessOrders[bizId] != nil {
                businessOrders[bizId]?.append(order)
            } else {
                businessOrders[bizId] = [order]
            }

            // Deduct stock
            if let bizIndex = businesses.firstIndex(where: { $0.id == bizId }) {
                for item in items {
                    if let pIdx = businesses[bizIndex].products.firstIndex(where: { $0.id == item.productId }) {
                        businesses[bizIndex].products[pIdx].stock = max(0, businesses[bizIndex].products[pIdx].stock - item.quantity)
                    }
                }
            }
        }

        clearCart()
    }
}
