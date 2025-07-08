//
//  ItemView.swift
//  GoodShopping
//
//  Created by Shoichiro Kita on 2025/03/09.
//

import SwiftUI
import SwiftData

struct ItemView: View {
    
    @Environment(\.modelContext) private var context
    
    @Query private var items: [DataItem]
    
    var body: some View {
        Text("Tap on this button to add data")
        Button("Add an item") {
            addItem()
        }
        
        List {
            ForEach(items) { item in
                Text(item.name)
            }
        }
    }
    
    func addItem() {
        let item = DataItem(name: "Taro Kita")
        context.insert(item)
    }
}

#Preview {
    ItemView()
        .modelContainer(for: DataItem.self)
}
