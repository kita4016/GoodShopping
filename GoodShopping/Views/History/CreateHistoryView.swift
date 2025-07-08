//
//  CreateHistoryView.swift
//  GoodShopping
//
//  Created by Shoichiro Kita on 2025/03/13.
//

import SwiftUI
import SwiftData

struct CreateHistoryView: View {
    
    // model properties
    @Environment(\.modelContext) private var context
    
    // view properties
    @Environment(\.dismiss) private var dismiss
    @ObservedObject var history: History
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            List {
                Section {
                    VStack(alignment: .leading, spacing: 0) {
                        HStack {
                            Image(systemName: history.favorite ? "heart.fill" : "heart")
                                .foregroundStyle(.pink)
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
            .frame(height: 200)
            .scrollContentBackground(.hidden)
            .background(Color(red: 255/255, green: 249/255, blue: 239/255))
            
            Form {
                Section("タグ") {
                    TextEditor(text: $history.tag)
                        .lineLimit(1, reservesSpace: true)
                        .frame(height: 40)
                        .frame(maxWidth: .infinity, alignment: .topLeading)
                }
                Section("メモ") {
                    TextEditor(text: $history.memo)
                        .frame(height: 80)
                        .lineLimit(2, reservesSpace: true)
                }
            }
            .navigationTitle("履歴作成")
            .scrollContentBackground(.hidden)
            .background(Color(red: 255/255, green: 249/255, blue: 239/255))
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("保存") {
//                        updateHistory()
                        dismiss()
                    }
                }
                ToolbarItem(placement: .topBarLeading) {
                    Button("キャンセル") {
                        dismiss()
                    }
                }
            }
        }
    }
}

// MARK: -Action
extension CreateHistoryView {
    private func updateHistory() {
        context.insert(history)
        do {
            try context.save()
        } catch {
            print(error.localizedDescription)
        }
    }
}

#Preview {
    //    HistoryListView()
    CreateHistoryView(history: History(amountA: "200", priceA: "400", amountB: "600", priceB: "800", image: "result_A"))
        .modelContainer(for: History.self)
}
