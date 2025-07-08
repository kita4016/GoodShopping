//
//  CalculatorView.swift
//  GoodShopping
//
//  Created by Shoichiro Kita on 2025/02/27.
//

import SwiftUI

enum CalculatorButton: String, CaseIterable {
    case zerozero, zero, one, two, three, four, five, six, seven, eight, nine
    case decimal
    case ac, delete, tax
    
    var title: String {
        switch self {
        case .zerozero: return "00"
        case .zero: return "0"
        case .one: return "1"
        case .two: return "2"
        case .three: return "3"
        case .four: return "4"
        case .five: return "5"
        case .six: return "6"
        case .seven: return "7"
        case .eight: return "8"
        case .nine: return "9"
        case .delete: return "delete"
        case .tax: return "+税"
        case .decimal: return "."
        case .ac: return "AC"
        }
    }
    
    var backgroundColor: Color {
        switch self {
        case .zerozero, .zero, .one, .two, .three, .four, .five, .six, .seven, .eight, .nine, .decimal:
            return Color(.brown)
        case .ac, .delete, .tax:
            return Color(.yellow)
        }
    }
}

class InputNumbers: ObservableObject {
    @Published var display = ""
    
    func receiveInput(calculatorButton: CalculatorButton) {
        switch calculatorButton {
        case .ac:
            display = ""
        case .delete:
            display = String(display.dropLast())
        case .tax:
            tax(display: display)
            print(display)
        case .decimal:
            if !display.isEmpty && !display.contains(".") {
                display += "."
            }
        case .zerozero:
            if !display.isEmpty {
                display += "00"
            }
        case .zero:
            if !display.isEmpty {
                display += "0"
            }
        default:
            display += calculatorButton.title
        }
    }
    
    func tax(display: String) {
        if let dDisplay = Double(display) {
            let sDisplay: String
            sDisplay = String(Int(dDisplay * 1.08))
            self.display = sDisplay
        } else {
            print("error")
        }
    }
}

struct CalculatorView: View {
    @ObservedObject var inputNumbers: InputNumbers
    @Binding var isPresented: Bool
    
    let buttons: [[CalculatorButton]] = [
        [.seven, .eight, .nine, .ac],
        [.four, .five, .six, .delete],
        [.one, .two, .three, .tax],
        [.zerozero, .zero, .decimal]
    ]
    
    var body: some View {
        ZStack(alignment: .bottom) {
            Color(red: 255/255, green: 249/255, blue: 239/255).edgesIgnoringSafeArea(.all)
            
            VStack(spacing: 9) {
                ForEach(buttons, id: \.self) { row in
                    HStack(spacing: 12) {
                        ForEach(row, id: \.self) { button in
                            CalculatorButtonView(button: button, inputNumbers: inputNumbers)
                        }
                    }
                }
            }
            .padding(.top, 40)
            .padding(.bottom, 40)
        }
        .frame(height: (UIScreen.main.bounds.width - 5 * 10) / 4 * 4 + 9 * 3 + 10)
        .animation(.easeInOut(duration: 0.5), value: isPresented)
    }
}

struct CalculatorButtonView: View {
    var button: CalculatorButton
    @ObservedObject var inputNumbers: InputNumbers
    
    var body: some View {
        Button(action: {
            inputNumbers.receiveInput(calculatorButton: button)
        }) {
            if button == .delete {
                Image(systemName: "delete.left")
                    .font(.system(size: 32))
                    .frame(width: buttonWidth(for: button), height: buttonHeight)
                    .foregroundColor(.white)
                    .background(button.backgroundColor)
                    .cornerRadius(buttonWidth(for: button) / 2)
            } else {
                Text(button.title)
                    .font(.system(size: 32))
                    .frame(width: buttonWidth(for: button), height: buttonHeight)
                    .foregroundColor(.white)
                    .background(button.backgroundColor)
                    .cornerRadius(buttonWidth(for: button) / 2)
            }
        }
    }
    
    private var buttonHeight: CGFloat {
        (UIScreen.main.bounds.width - 5 * 10) / 4
    }
    
    private func buttonWidth(for button: CalculatorButton) -> CGFloat {
        if button == .zero {
            return (UIScreen.main.bounds.width - 3 * 10) / 2
        }
        return (UIScreen.main.bounds.width - 5 * 10) / 4
    }
}

#Preview {
    CalculatorView(inputNumbers: InputNumbers(), isPresented: .constant(true))
}

