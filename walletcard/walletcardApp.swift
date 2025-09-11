//
//  walletcardApp.swift
//  walletcard
//
//  Created by Anthony Alessio Tralongo on 11/09/25.
//


//
//  walletcardApp.swift
//  walletcard
//
//  Created by Anthony Alessio Tralongo on 10/09/25.
//

import SwiftUI
import SwiftData

@main
struct walletcardApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Item.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(sharedModelContainer)
    }
}