
import SwiftUI

struct CalculatorButton: View {
  var title: String
  var backgroundColor: Color
  var action: () -> Void
  
  var body: some View {
    Button(action: action) {
      //"calc" Button icon
      if title == "calc" {
        Image(systemName: "rectangle.grid.3x2.fill")
          .font(.system(size: 28))
          .frame(width: buttonWidth(title), height: buttonHeight())
          .background(backgroundColor)
          .foregroundColor(.white)
          .cornerRadius(buttonWidth(title) / 2)
      }
      //"±" Button icon
      else if title == "±" {
        Image(systemName: "plus.slash.minus")
          .font(.system(size: 28))
          .frame(width: buttonWidth(title), height: buttonHeight())
          .background(backgroundColor)
          .foregroundColor(.white)
          .cornerRadius(buttonWidth(title) / 2)
      }
      // Default text button
      else {
        Text(title)
          .font(.system(size: 28))
          .frame(width: buttonWidth(title), height: buttonHeight())
          .background(backgroundColor)
          .foregroundColor(.white)
          .cornerRadius(buttonWidth(title) / 2)
      }
      
    }
  }
  
  // Button width
  private func buttonWidth(_ title: String) -> CGFloat {
    (UIScreen.main.bounds.width - 5 * 12) / 4
  }
  
  //Button height
  private func buttonHeight() -> CGFloat {
    (UIScreen.main.bounds.width - 5 * 12) / 4
  }
}
