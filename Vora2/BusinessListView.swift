import SwiftUI

struct BusinessListView: View {
    @EnvironmentObject var vm: BusinessViewModel
    @State private var searchText = ""

    var filtered: [Business] {
        if searchText.isEmpty { return vm.businesses }
        return vm.businesses.filter {
            $0.name.localizedCaseInsensitiveContains(searchText) ||
            $0.category.localizedCaseInsensitiveContains(searchText)
        }
    }

    var body: some View {
        List {
            ForEach(filtered) { b in
                NavigationLink(destination: BusinessDetailView(business: b)) {
                    HStack {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(VoraTheme.card)
                            .frame(width: 60, height: 60)
                            .overlay(Text(String(b.name.prefix(1))).bold().foregroundColor(VoraTheme.mint))
                        VStack(alignment: .leading) {
                            Text(b.name).font(.headline).foregroundColor(VoraTheme.white)
                            Text(b.category).font(.subheadline).foregroundColor(.secondary)
                        }
                        Spacer()
                    }
                    .padding(.vertical, 6)
                    .listRowBackground(VoraTheme.background)
                }
            }
        }
        .searchable(text: $searchText, prompt: "Search businesses")
        .listStyle(.plain)
        .navigationTitle("Discover")
        .background(VoraTheme.background)
    }
}
