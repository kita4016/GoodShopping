//
//  History.swift
//  GoodShopping
//
//  Created by Shoichiro Kita on 2025/03/03.
//

import Foundation
import SwiftData

@Model
final class History: Identifiable, ObservableObject {
    var id: String = UUID().uuidString
    var amountA: String
    var priceA: String
    var amountB: String
    var priceB: String
    var image: String
    var tag: String = ""
    var memo: String = ""
    var date: Date = Date()
    var favorite: Bool = false
    
    init(amountA: String, priceA: String, amountB: String, priceB: String, image: String) {
        self.amountA = amountA
        self.priceA = priceA
        self.amountB = amountB
        self.priceB = priceB
        self.image = image
    }
    
    func formattedTimestamp() -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        return formatter.string(from: self.date)
    }
}

extension History {
    static func mock() -> [History] {
        return [
            .init(amountA: "300", priceA: "400", amountB: "700", priceB: "1000", image: "result_A"),
            .init(amountA: "300", priceA: "310", amountB: "400", priceB: "400", image: "result_B"),
            .init(amountA: "500", priceA: "550", amountB: "1000", priceB: "1100", image: "result_Equal")
        ]
    }
}
