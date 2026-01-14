import SwiftUI

struct ProductCard: View {
    let product: Product
    let animation: Namespace.ID

    var body: some View {
        VStack(spacing: 12) {
            RoundedRectangle(cornerRadius: 22)
                .fill(.ultraThinMaterial)
                .overlay(
                    RoundedRectangle(cornerRadius: 22)
                        .stroke(Color.mint.opacity(0.3), lineWidth: 1)
                )
                .overlay(
                    VStack(spacing: 10) {
                        Image(product.image)
                            .resizable()
                            .scaledToFit()
                            .frame(height: 90)

                        Text(product.name)
                            .foregroundColor(.white)
                            .fontWeight(.semibold)

                        Text("$\(product.price, specifier: "%.2f")")
                            .foregroundColor(.mint)
                    }
                    .padding()
                )
                .matchedGeometryEffect(id: product.id, in: animation)
                .frame(height: 200)
        }
    }
}
``
