import SwiftUI
import UIKit
import SwiftData

struct newItemView: View {
    @Bindable var item: Item
    
    private var fallbackName: String {
        "WalletCard #\(item.displayNumber)"
    }

    var body: some View {
        Form {
            Section(header: Text("Name")) {
                TextField("\(fallbackName)", text: Binding(
                    get: { item.name ?? "" },
                    set: { item.name = $0 }
                ))
                .textInputAutocapitalization(.words)
                .disableAutocorrection(false)
            }
        }
        .navigationTitle(item.name?.isEmpty == false ? item.name! : fallbackName)
    }
}

#Preview {
    struct PreviewContainer: View {
        let container: ModelContainer
        let sample: Item

        init() {
            let container = try! ModelContainer(for: Item.self, configurations: .init(isStoredInMemoryOnly: true))
            let context = container.mainContext
            let sample = Item(timestamp: .now, displayNumber: 1)
            context.insert(sample)
            self.container = container
            self.sample = sample
        }

        var body: some View {
            NavigationView {
                newItemView(item: sample)
            }
            .modelContainer(container)
        }
    }

    return PreviewContainer()
}

