
import SwiftUI

class CalculatorViewModel: ObservableObject {
  @Published var display = "0"
  @Published var currentOperation: String? = nil
  @Published var firstOperand: Double? = nil
  @Published var showDelete = false
  
  // Append digit or decimal point to display
  func input(_ value: String) {
    if display == "0" && value != "." {
      display = value
    } else {
      display += value
    }
    updateDeleteButton()
  }
  
  // Clear everything
  func clearAll() {
    display = "0"
    firstOperand = nil
    currentOperation = nil
    updateDeleteButton()
  }
  
  // Delete last character
  func deleteLast() {
    if !display.isEmpty {
      display.removeLast()
      if display.isEmpty {
        display = "0"
      }
    }
    updateDeleteButton()
  }
  
  // Store first operand and operation type
  func setOperation(_ op: String) {
    firstOperand = Double(display)
    currentOperation = op
    display = "0"
    updateDeleteButton()
  }
  
  // Perform calculation
  func calculateResult() {
    guard let first = firstOperand,
          let second = Double(display),
          let op = currentOperation else { return }
    
    var result: Double = 0
    
    switch op {
    case "+": result = first + second
    case "-": result = first - second
    case "×": result = first * second
    case "÷": result = second != 0 ? first / second : 0
    default: break
    }
    
    // Display integer without decimal point if possible
    if result.truncatingRemainder(dividingBy: 1) == 0 {
      display = String(Int(result))
    } else {
      display = String(result)
    }
    
    firstOperand = nil
    currentOperation = nil
    updateDeleteButton()
  }
  
  private func updateDeleteButton() {
    showDelete = display != "0"
  }
}
