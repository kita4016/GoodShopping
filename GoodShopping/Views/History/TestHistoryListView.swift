//
//  TestHistoryListView.swift
//  GoodShopping
//
//  Created by Shoichiro Kita on 2025/03/08.
//

import SwiftUI
import SwiftData

struct TestHistoryListView: View {
    
    @State private var memo = ""
    @Query private var histories: [History]
    @Environment(\.modelContext) private var context
    
    var body: some View {
        List {
            ForEach(histories) { history in
                Text(history.amountA)
            }
        }
    }
}

// MARK: -Action
extension TestHistoryListView {
    private func deleteHistory(_ history: History) {
        context.delete(history)
    }
}

#Preview {
    ContentView()
        .modelContainer(for: History.self)
}
