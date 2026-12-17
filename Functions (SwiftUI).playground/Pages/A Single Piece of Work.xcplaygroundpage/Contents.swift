import SwiftUI
import PlaygroundSupport

/*:
# 🧱 A Single Piece of Work
 - 📦 Put code you want to reuse into a **function**.
 - 🏷 Like `let` declares a constant, `func` declares a function.

 ![func keyword, name, parentheses, and the body in braces](function-anatomy.png)
 */
func rowTheBoat() {
    sing("Row, row, row your boat")
    sing("Gently down the stream")
}
/*:
 - 🏷 The **name** is `rowTheBoat()`. A name followed by `()` is a function.
 - 🧱 The code between `{` and `}` is the **body**.
 - 🤫 Nothing shows in the sidebar, the console, or the stage yet. **Declaring** a function only describes the work.

 ▶️ To do the work, **call** the function. Uncomment the line below (delete the `//`):
 */
//rowTheBoat()

PlaygroundPage.current.setLiveView(
    SongStage()
        .padding()
        .frame(width: 480, height: 560)
)
/*:
 - callout(Exercise ✍️): Write your own function that sings (or prints) something, then call it. Use the example above to check where the `()` and `{ }` go.\
 What happens if you call your function **more than once**? 🔁
*/
/*:
 - callout(Error? 🛑): *Expected '{' in body of function declaration* means a brace is missing. Count your `{` and `}`.

[Previous](@previous)  |  page 4 of 14  |  [Next: Breaking It Down](@next)
 */
