//
//  SampleHistoryListView.swift
//  GoodShopping
//
//  Created by Shoichiro Kita on 2025/03/05.
//

import SwiftUI
import SwiftData

struct HistoryListView: View {
    
    var body: some View {
        NavigationStack {
            List {
                Section {
                    HistoryView()
                }
            }
            .listRowSpacing(10.0)
            .navigationTitle("履歴")
            .scrollContentBackground(.hidden)
            .background(Color(red: 255/255, green: 249/255, blue: 239/255))
            .navigationDestination(for: History.self) { history in
                UpdateHistoryView(history: history)
                    .navigationBarBackButtonHidden()
            }
        }
    }
}

#Preview {
    HistoryListView()
        .modelContainer(for: History.self)
}
