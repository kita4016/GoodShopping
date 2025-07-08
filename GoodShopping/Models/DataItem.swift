//
//  DataItem.swift
//  GoodShopping
//
//  Created by Shoichiro Kita on 2025/03/09.
//

import Foundation
import SwiftData

@Model
final class DataItem: Identifiable {
    
    var id: String
    var name: String
    
    init(name: String) {
        
        self.id = UUID().uuidString
        self.name = name
    }
}
