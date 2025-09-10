//
//  ContentView.swift
//  walletcard
//
//  Created by Anthony Alessio Tralongo on 10/09/25.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    var body: some View {
        ZStack{
            Image(systemName: "globe")
        }
    }
}
#Preview {
    ContentView()
        .modelContainer(for: Item.self, inMemory: true)
}
