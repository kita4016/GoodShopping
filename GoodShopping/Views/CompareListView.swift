//
//  CompareListView.swift
//  GoodShopping
//
//  Created by Shoichiro Kita on 2025/02/27.
//

import SwiftUI
import GoogleMobileAds
import SwiftData

struct CompareListView: View {
    
    @Environment(\.modelContext) private var context
    @Query private var histories: [History]
    
    @State private var resultImage: String = "resultImageThinking"
    @State private var hImage: String = ""
    
    @State private var isModalPresented01 = false
    @State private var isModalPresented02 = false
    @State private var isModalPresented03 = false
    @State private var isModalPresented04 = false
    @ObservedObject var inputNumbers01 = InputNumbers()
    @ObservedObject var inputNumbers02 = InputNumbers()
    @ObservedObject var inputNumbers03 = InputNumbers()
    @ObservedObject var inputNumbers04 = InputNumbers()
    
    var body: some View {
        NavigationStack {
            GeometryReader { geometry in
                let adSize = currentOrientationAnchoredAdaptiveBanner(width: geometry.size.width)
                VStack {
                    ZStack(alignment: .top) {
                        // Background
                        Color(red: 255/255, green: 249/255, blue: 239/255)
                        VStack(spacing: 5) {
                            HStack(spacing: 5) {
                                
                                // Section A
                                VStack(spacing: 15) {
                                    Text("A")
                                        .font(.title)
                                        .fontWeight(.bold)
                                        .foregroundColor(.white)
                                    VStack(spacing: 7) {
                                        HStack {
                                            Text("容量（g, ml, 個)")
                                                .foregroundColor(.black)
                                            Spacer()
                                        }
                                        Button(action: {
                                            if isModalPresented02 {
                                                isModalPresented02.toggle()
                                                isModalPresented01.toggle()
                                            } else if isModalPresented03 {
                                                isModalPresented03.toggle()
                                                isModalPresented01.toggle()
                                            } else if isModalPresented04 {
                                                isModalPresented04.toggle()
                                                isModalPresented01.toggle()
                                            } else {
                                                withAnimation(.easeInOut(duration: 0.5)) {
                                                    isModalPresented01.toggle()
                                                }
                                            }
                                        }) {
                                            Text(inputNumbers01.display)
                                                .font(.title)
                                                .fontWeight(.light)
                                                .foregroundColor(Color.black)
                                                .padding()
                                                .frame(width: 170, height: 40, alignment: .trailing)
                                                .background(Color.white)
                                                .cornerRadius(8)
                                                .overlay(
                                                    Group {
                                                        if isModalPresented01 {
                                                            RoundedRectangle(cornerRadius: 8)
                                                                .stroke(Color.blue, lineWidth: 2)
                                                        }
                                                    }
                                                )
                                        }
                                        .buttonStyle(PlainButtonStyle())
                                    }
                                    
                                    VStack(spacing: 7) {
                                        HStack {
                                            Text("価格")
                                                .foregroundColor(.black)
                                            Spacer()
                                        }
                                        Button(action: {
                                            if isModalPresented01 {
                                                isModalPresented01.toggle()
                                                isModalPresented02.toggle()
                                            } else if isModalPresented03 {
                                                isModalPresented03.toggle()
                                                isModalPresented02.toggle()
                                            } else if isModalPresented04 {
                                                isModalPresented04.toggle()
                                                isModalPresented02.toggle()
                                            } else {
                                                withAnimation(.easeInOut(duration: 0.5)) {
                                                    isModalPresented02.toggle()
                                                }
                                            }
                                        }) {
                                            Text("¥\(inputNumbers02.display)")
                                                .font(.title)
                                                .fontWeight(.light)
                                                .foregroundColor(Color.black)
                                                .padding()
                                                .frame(width: 170, height: 40, alignment: .trailing)
                                                .background(Color.white)
                                                .cornerRadius(8)
                                                .overlay(
                                                    Group {
                                                        if isModalPresented02 {
                                                            RoundedRectangle(cornerRadius: 8)
                                                                .stroke(Color.blue, lineWidth: 2)
                                                        }
                                                    }
                                                )
                                        }
                                        .buttonStyle(PlainButtonStyle())
                                    }
                                    
                                    Button(action: {
                                        inputNumbers01.display = ""
                                        inputNumbers02.display = ""
                                        self.resultImage = "resultImageThinking"
                                    }) {
                                        HStack {
                                            Image(systemName: "xmark.circle.fill")
                                                .foregroundColor(Color(red: 86/255, green: 133/255, blue: 154/255))
                                                .background(.white)
                                                .font(.system(size: 30))
                                                .clipShape(Circle())
                                        }
                                    }
                                }
                                .padding()
                                .frame(width: abs(geometry.size.width / 2 - 10))
                                .background(Color(red: 106/255, green: 193/255, blue: 164/255))
                                .cornerRadius(15)
                                
                                // Section B
                                VStack(spacing: 15) {
                                    Text("B")
                                        .font(.title)
                                        .fontWeight(.bold)
                                        .foregroundColor(.white)
                                    VStack(spacing: 7) {
                                        HStack {
                                            Text("容量（g, ml, 個)")
                                                .foregroundColor(.black)
                                            Spacer()
                                        }
                                        Button(action: {
                                            if isModalPresented01 {
                                                isModalPresented01.toggle()
                                                isModalPresented03.toggle()
                                            } else if isModalPresented02 {
                                                isModalPresented02.toggle()
                                                isModalPresented03.toggle()
                                            } else if isModalPresented04 {
                                                isModalPresented04.toggle()
                                                isModalPresented03.toggle()
                                            } else {
                                                withAnimation(.easeInOut(duration: 0.5)) {
                                                    isModalPresented03.toggle()
                                                }
                                            }
                                        }) {
                                            Text(inputNumbers03.display)
                                                .font(.title)
                                                .fontWeight(.light)
                                                .foregroundColor(Color.black)
                                                .padding()
                                                .frame(width: 170, height: 40, alignment: .trailing)
                                                .background(Color.white)
                                                .cornerRadius(8)
                                                .overlay(
                                                    Group {
                                                        if isModalPresented03 {
                                                            RoundedRectangle(cornerRadius: 8)
                                                                .stroke(Color.blue, lineWidth: 2)
                                                        }
                                                    }
                                                )
                                        }
                                        .buttonStyle(PlainButtonStyle())
                                    }
                                    VStack(spacing: 7) {
                                        HStack {
                                            Text("価格")
                                                .foregroundColor(.black)
                                            Spacer()
                                        }
                                        Button(action: {
                                            if isModalPresented01 {
                                                isModalPresented01.toggle()
                                                isModalPresented04.toggle()
                                            } else if isModalPresented02 {
                                                isModalPresented02.toggle()
                                                isModalPresented04.toggle()
                                            } else if isModalPresented03 {
                                                isModalPresented03.toggle()
                                                isModalPresented04.toggle()
                                            } else {
                                                withAnimation(.easeInOut(duration: 0.5)) {
                                                    isModalPresented04.toggle()
                                                }
                                            }
                                        }) {
                                            Text("¥\(inputNumbers04.display)")
                                                .font(.title)
                                                .fontWeight(.light)
                                                .foregroundColor(Color.black)
                                                .padding()
                                                .frame(width: 170, height: 40, alignment: .trailing)
                                                .background(Color.white)
                                                .cornerRadius(8)
                                                .overlay(
                                                    Group {
                                                        if isModalPresented04 {
                                                            RoundedRectangle(cornerRadius: 8)
                                                                .stroke(Color.blue, lineWidth: 2)
                                                        }
                                                    }
                                                )
                                        }
                                        .buttonStyle(PlainButtonStyle())
                                    }
                                    
                                    Button(action: {
                                        inputNumbers03.display = ""
                                        inputNumbers04.display = ""
                                        self.resultImage = "resultImageThinking"
                                    }) {
                                        HStack {
                                            Image(systemName: "xmark.circle.fill")
                                                .foregroundColor(Color(red: 86/255, green: 133/255, blue: 154/255))
                                                .background(.white)
                                                .font(.system(size: 30))
                                                .clipShape(Circle())
                                        }
                                    }
                                }
                                .padding()
                                .frame(width: abs(geometry.size.width / 2 - 10))
                                .background(Color(red: 161/255, green: 222/255, blue: 210/255))
                                .cornerRadius(15)
                            }
                            
                            VStack(spacing: 30) {
                                
                                // CompareButton
                                Button(action: {
                                    closeKeyboard()
                                    cmpUnitPrince()
                                }) {
                                    HStack {
                                        Image(systemName: "cart.fill.badge.questionmark")
                                            .foregroundColor(.white)
                                            .font(.title)
                                        Spacer()
                                        Text("比較する")
                                            .fontWeight(.bold)
                                            .font(.title2)
                                            .foregroundColor(.white)
                                        Spacer()
                                        Text("＞")
                                            .fontWeight(.bold)
                                            .font(.title2)
                                            .foregroundColor(.white)
                                    }
                                    .padding()
                                    .frame(width: abs(geometry.size.width - 20), height: 60)
                                    .background(Color(red: 236/255, green: 126/255, blue: 133/255))
                                    .cornerRadius(45)
                                }
                                
                                // Display resultImage
                                Image(self.resultImage)
                                    .resizable()
                                    .scaledToFit()
                                    .padding(.horizontal, 5)
                                    .frame(width: geometry.size.width)
                                
                                // Navigation
                                
//                                HStack(spacing: 50) {
//                                    Group {
//                                        NavigationLink {
//                                            HistoryListView()
//                                            //                                            .navigationBarBackButtonHidden()
//                                        } label: {
//                                            Label("保存", systemImage: "document.badge.plus")
//                                                
//                                        }
//                                        .foregroundStyle(Color(.darkGray))
//                                        
//                                        
//                                        NavigationLink {
//                                            HistoryListView()
//                                            //                                            .navigationBarBackButtonHidden()
//                                        } label: {
//                                            Label("履歴", systemImage: "clock.arrow.trianglehead.counterclockwise.rotate.90")
//                                            
//                                        }
//                                        .foregroundStyle(Color(.darkGray))
//                                        
//                                        
//                                    }
//                                }
                                
                                
                                
                                Spacer()
                            }
                        }
                        .overlay(
                            calculatorModal
                                .padding(.top, 30)
                                .padding(.bottom, 30)
                        )
                        
                    }
                }
//                .safeAreaInset(edge: .bottom) {
//                    BannerViewContainer(adSize)
//                        .frame(height: adSize.size.height)
//                }
            }
            
            .onTapGesture {
                closeKeyboard()
                cmpUnitPrince()
            }
            .ignoresSafeArea(edges: [.bottom])
        }
        
    }
}

// MARK: -UI
extension CompareListView {
    private var calculatorModal: some View {
        VStack {
            Spacer()
            if isModalPresented01 {
                CalculatorView(inputNumbers: inputNumbers01, isPresented: $isModalPresented01)
                    .transition(.move(edge: .bottom))
            }
            if isModalPresented02 {
                CalculatorView(inputNumbers: inputNumbers02, isPresented: $isModalPresented02)
                    .transition(.move(edge: .bottom))
            }
            if isModalPresented03 {
                CalculatorView(inputNumbers: inputNumbers03, isPresented: $isModalPresented03)
                    .transition(.move(edge: .bottom))
            }
            if isModalPresented04 {
                CalculatorView(inputNumbers: inputNumbers04, isPresented: $isModalPresented04)
                    .transition(.move(edge: .bottom))
            }
        }
    }
}
// MARK: -Action
extension CompareListView {
    private func calcUnitPrice(inputPrice: String, inputAmount: String) -> Double {
        guard let priceInt = Int(inputPrice), let amountInt = Int(inputAmount), amountInt != 0 else {
            return 0
        }
        return Double(priceInt) / Double(amountInt)
    }
    
    private func cmpUnitPrince() {
        if inputNumbers01.display.isEmpty || inputNumbers02.display.isEmpty || inputNumbers03.display.isEmpty || inputNumbers04.display.isEmpty {
            return self.resultImage = "resultImageThinking"
        }
        
        let resultA = calcUnitPrice(inputPrice: inputNumbers01.display, inputAmount: inputNumbers02.display)
        let resultB = calcUnitPrice(inputPrice: inputNumbers03.display, inputAmount: inputNumbers04.display)
        
        if resultA > resultB && resultB != 0 {
            self.resultImage = "resultImageA"
            self.hImage = "result_A"
        } else if resultA < resultB && resultA != 0 {
            self.resultImage = "resultImageB"
            self.hImage = "result_B"
        } else {
            self.resultImage = "resultImageEqual"
            self.hImage = "result_Equal"
        }
        
        addHistories()
    }
    
    private func closeKeyboard() {
        isModalPresented01 = false
        isModalPresented02 = false
        isModalPresented03 = false
        isModalPresented04 = false
    }
    
    private func addHistories() {
        
        let history = History(amountA: inputNumbers01.display, priceA: inputNumbers02.display, amountB: inputNumbers03.display, priceB: inputNumbers04.display, image: hImage)
        context.insert(history)
    }
}


#Preview {
    CompareListView()
        .modelContainer(for: History.self)
}

