//
//  HistoryCardView.swift
//  GoodShopping
//
//  Created by Shoichiro Kita on 2025/03/09.
//

import SwiftUI
import SwiftData

struct HistoryView: View {
    
    // model properties
    @Environment(\.modelContext) private var context
    @Query private var histories: [History]
    
    var body: some View {
                ForEach(histories) { history in
//        ForEach(History.mock()) { history in
            NavigationLink(value: history) {
                VStack(alignment: .leading, spacing: 0) {
                    HStack {
                        if history.favorite {
                            Image(systemName:  "heart.fill")
                                .foregroundStyle(.yellow)
                        }
                        Text(history.formattedTimestamp())
                            .font(.caption2)
                            .foregroundStyle(Color(.gray))
                    }
                    HStack(spacing: 20) {
                        Image(history.image)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 75, height: 75)
                        VStack(spacing: 10) {
                            Text("A")
                                .font(.subheadline)
                                .fontWeight(.bold)
                            Group {
                                Text(history.amountA)
                                Text("¥\(history.priceA)")
                            }
                            .font(.footnote)
                            .tint(.gray)
                            
                        }
                        
                        VStack(spacing: 10) {
                            Text("B")
                                .font(.subheadline)
                                .fontWeight(.bold)
                            Group {
                                Text(history.amountB)
                                Text("¥\(history.priceB)")
                            }
                            .font(.footnote)
                            .tint(.gray)
                        }
                        
                        VStack(alignment: .leading, spacing: 6) {
                            if !history.tag.isEmpty {
                                HStack(spacing: 2) {
                                    Image(systemName: "tag")
                                        .foregroundStyle(Color(.blue))
                                        .font(.caption2)
                                    Text(history.tag)
                                        .foregroundStyle(Color(.gray))
                                        .font(.caption2)
                                }
                            } else {
                                Spacer()
                            }
                            if !history.memo.isEmpty {
                                Text(history.memo)
                                    .font(.caption)
                            } else {
                                Spacer()
                            }
                        }
                        
                    }
                }
            }
        }
        
        .onDelete { indexes in
            for index in indexes {
                deleteHistory(histories[index])
            }
        }
    }
}

// MARK: -Action
extension HistoryView {
    private func deleteHistory(_ history: History) {
        context.delete(history)
    }
}


#Preview {
    ContentView()
            .modelContainer(for: History.self)
}
