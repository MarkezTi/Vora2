import Foundation

struct Product2: Identifiable, Hashable {
    let id: String
    let name: String
    let price: Double
    let image: String

    init(
        id: String = UUID().uuidString,
        name: String,
        price: Double,
        image: String
    ) {
        self.id = id
        self.name = name
        self.price = price
        self.image = image
    }
}
