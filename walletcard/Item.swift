//
//  Item.swift
//  walletcard
//
//  Created by Anthony Alessio Tralongo on 11/09/25.
//


//
//  Item.swift
//  walletcard
//
//  Created by Anthony Alessio Tralongo on 10/09/25.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}