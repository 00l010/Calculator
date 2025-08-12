
import SwiftUI

struct ContentView: View {
  @StateObject private var viewModel = CalculatorViewModel()
  
  //Button layout
  var buttons: [[String]] {
    [
      [viewModel.showDelete ? "⌫" : "AC", "±", "%", "÷"],
      ["7", "8", "9", "×"],
      ["4", "5", "6", "-"],
      ["1", "2", "3", "+"],
      ["calc", "0", ".", "="]
    ]
  }
  
  var body: some View {
    VStack {
      Spacer()
      
      //Display area for calculator output
      HStack {
        Spacer()
        Text(viewModel.display)
          .font(.system(size: 64))
          .foregroundColor(.white)
          .lineLimit(1)
          .minimumScaleFactor(0.5)
      }
      .padding()
      
      //Buttons grid
      ForEach(buttons, id: \.self) { row in
        HStack {
          ForEach(row, id: \.self) { item in
            CalculatorButton(
              title: item,
              backgroundColor: buttonColor(item),
              action: { buttonAction(item) }
            )
          }
        }
      }
    }
    .background(Color.black.edgesIgnoringSafeArea(.all))
  }
  
  //Button colors
  private func buttonColor(_ title: String) -> Color {
    if ["÷", "×", "-", "+", "="].contains(title) {
      return .orange
    } else if ["AC", "±", "%", "⌫"].contains(title) {
      return Color(.lightGray)
    } else {
      return Color(.darkGray)
    }
  }
  
  //Handle button actions
  private func buttonAction(_ title: String) {
    switch title {
    case "AC":
      viewModel.clearAll()
    case "⌫":
      viewModel.deleteLast()
    case "±":
      if let num = Double(viewModel.display) {
        viewModel.display = String(num * -1)
      }
    case "%":
      if let num = Double(viewModel.display) {
        viewModel.display = String(num / 100)
      }
    case "÷", "×", "-", "+":
      viewModel.setOperation(title)
    case "=":
      viewModel.calculateResult()
    case "calc":
      print("Calculator icon tapped") //Future: open a menu or settings
    default:
      viewModel.input(title)
    }
  }
}

#Preview {
  ContentView()
}

