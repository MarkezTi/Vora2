import Foundation

struct Business: Identifiable, Codable {
    var id = UUID().uuidString
    var name: String
    var category: String
    var description: String
    var products: [Product] = []
}

struct Product: Identifiable, Codable {
    var id = UUID().uuidString
    var name: String
    var price: Double
    var stock: Int
}

struct CartItem: Identifiable {
    var id = UUID().uuidString
    var businessId: String
    var productId: String
    var name: String
    var price: Double
    var quantity: Int
}

struct Order: Identifiable {
    var id = UUID().uuidString
    var items: [CartItem]
    var total: Double
    var paid: Bool
}
