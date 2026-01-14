import SwiftUI

struct ExploreProductsView: View {
    @State private var searchText = ""
    @State private var selectedProduct: Product?
    @Namespace private var animation

//    private var filteredProducts: [Product2] {
//        if searchText.isEmpty {
//            return sampleProducts
//        }
//        return sampleProducts.filter {
//            $0.name.lowercased().contains(searchText.lowercased())
//        }
//    }

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(alignment: .leading, spacing: 20) {

                Text("Explore Products")
                    .font(.system(size: 34, weight: .bold))
                    .foregroundColor(.white)
                    .padding(.horizontal)

                searchBar

                ScrollView(showsIndicators: false) {
                    LazyVGrid(
                        columns: [
                            GridItem(.flexible(), spacing: 20),
                            GridItem(.flexible(), spacing: 20)
                        ],
                        spacing: 25
                    ) {
//                        ForEach(filteredProducts) { product in
//                            ProductCard(
//                                product: product,
//                                animation: animation
//                            )
//                            .onTapGesture {
//                                withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
//                                    selectedProduct = product
//                                }
//                            }
//                        }
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 80)
                }
            }

            if let product = selectedProduct {
                ProductDetailView(
                    product: product,
                    animation: animation
                ) {
                    withAnimation(.spring()) {
                        selectedProduct = nil
                    }
                }
            }
        }
    }

    private var searchBar: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.mint.opacity(0.8))

            TextField("Search products", text: $searchText)
                .foregroundColor(.white)
        }
        .padding()
        .background(.ultraThinMaterial)
        .cornerRadius(18)
        .overlay(
            RoundedRectangle(cornerRadius: 18)
                .stroke(Color.mint.opacity(0.4), lineWidth: 1)
            )
        }
            
            }
