import SwiftUI

struct ProductDetailView: View {
    let product: Product
    var animation: Namespace.ID
    let onClose: () -> Void
    
    @State private var addedToCart = false
    
    var body: some View {
        ZStack {
            Color.black.opacity(0.6)
                .ignoresSafeArea()
                .onTapGesture {
                    onClose()
                }
            
            VStack(spacing: 20) {
                ZStack(alignment: .topTrailing) {
                    RoundedRectangle(cornerRadius: 30)
                        .fill(.ultraThinMaterial)
                        .opacity(0.3)
                        .background(
                            RoundedRectangle(cornerRadius: 30)
                                .fill(Color.white.opacity(0.07))
                        )
                        .matchedGeometryEffect(id: product.id + "bg", in: animation)
                    
                    CloseButton
                }
                .frame(height: 450)
                .padding(.horizontal)
                
                BuyButton
                    .padding(.horizontal)
                    .padding(.bottom)
            }
        }
    }
}

private extension ProductDetailView {
    var CloseButton: some View {
        Button(action: onClose) {
            Image(systemName: "xmark.circle.fill")
                .font(.system(size: 30))
                .foregroundColor(Color.white.opacity(0.9))
                .padding()
        }
    }
    
    var BuyButton: some View {
        Button(action: {
            withAnimation(.easeInOut) {
                addedToCart = true
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                addedToCart = false
                onClose()
            }
        }) {
            Text(addedToCart ? "Added!" : "Buy Now")
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.mint.opacity(0.85))
                .foregroundColor(.black)
                .font(.system(size: 20, weight: .semibold))
                .cornerRadius(20)
                .shadow(color: Color.mint.opacity(0.6), radius: 20)
        }
    }
}
