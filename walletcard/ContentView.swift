//
//  ContentView.swift
//  walletcard
//
//  Created by Anthony Alessio Tralongo on 10/09/25.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var items: [Item]
    @State private var selectedItem: Item? = nil
    @State private var showHeader: Bool = true
    
    private var headerCard: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 30)
                .fill(Color.red)
                .frame(maxWidth: .infinity, minHeight: 125, maxHeight: 125)
                .shadow(radius: 5)
                .padding()
            
            VStack {
                Image(systemName: "wallet.pass.fill")
                    .font(.largeTitle)
                    .symbolEffect(.bounce.up.byLayer, options: .repeat(.periodic(delay: 3.0)))
                    .padding(.top, 10)
                    .foregroundStyle(Color.white)
                Text("Welcome to Wallet Card Generator")
                    .font(.system(size: 18, weight: .black, design: .rounded))
                    .foregroundColor(.white)
                    .padding(.top, 5)
                    .padding(.bottom, 10)
            }
        }
    }

    var body: some View {
        VStack{
            if showHeader {
                headerCard
                    .transition(.move(edge: .top).combined(with: .opacity))
            }
                
            NavigationView {
                List {
                    ForEach(Array(items.enumerated()), id: \.element.id) { index, item in
                        Button {
                            selectedItem = item
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.10) {
                                withAnimation(.easeInOut(duration: 0.2)) {
                                    showHeader = false
                                }
                            }
                        } label: {
                            Text(item.name?.isEmpty == false ? item.name! : "WalletCard #\(item.displayNumber)")
                        }
                    }
                    .onDelete(perform: deleteItems)
                }
                .toolbar {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        EditButton()
                    }
                    ToolbarItem {
                        Button(action: addItem) {
                            Label("Add Item", systemImage: "plus")
                        }
                    }
                }
            }
        }
        .fullScreenCover(item: $selectedItem) { item in
            NavigationView {
                newItemView(item: item)
                    .toolbar {
                        ToolbarItem(placement: .cancellationAction) {
                            Button("Close") {
                                selectedItem = nil
                                withAnimation(.easeInOut(duration: 0.2)) {
                                    showHeader = true
                                }
                            }
                        }
                    }
            }
        }
    }

    private func addItem() {
        withAnimation {
            // Compute the next stable display number (max existing + 1)
            let nextNumber = (items.map { $0.displayNumber }.max() ?? 0) + 1
            let newItem = Item(timestamp: Date(), displayNumber: nextNumber)
            modelContext.insert(newItem)
        }
    }

    private func deleteItems(offsets: IndexSet) {
        withAnimation {
            for index in offsets {
                modelContext.delete(items[index])
            }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Item.self, inMemory: true)
}
