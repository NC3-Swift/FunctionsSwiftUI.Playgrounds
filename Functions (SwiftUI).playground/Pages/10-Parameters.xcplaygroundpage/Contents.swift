import SwiftUI
import PlaygroundSupport

/*:
# 🎁 Parameters
What if you want to row a **kayak**? Or a **rubber duck**? 🦆\
Instead of writing a new function for each one, give the function a **parameter**.

 - 🎁 A parameter is a value you hand to the function when you call it.
 - 📝 Declare it inside the `( )`: a name, a colon, and a type.
 - 🧵 `\(vehicle)` drops the value into the text.

 ![func row(your vehicle: String) with the label, name, and type marked, and the call row(your: "boat")](parameters.png)
 */
func row(your vehicle: String) {
    sing("Row, row, row your \(vehicle)")
    sing("Gently down the stream")
}

row(your: "boat")
row(your: "kayak")
row(your: "rubber duck")

PlaygroundPage.current.setLiveView(
    SongStage("🛶 Row Your…")
        .padding()
        .frame(width: 480, height: 640)
)
/*:
 - Experiment: Add your own call, like `row(your: "pizza")`. 🍕 One function, endless songs!

 - callout(Exercise ✍️): Add a **second** parameter so the stream can change too.
 */
/*:
 - Separate parameters with a comma: `(your vehicle: String, down place: String)`
 - Change the second line to `"Gently down the \(place)"`
 - Fix the three calls above. Example: `row(your: "boat", down: "stream")`
 - Then delete the opening and closing block comment marker lines below to sing two more verses. 🚲🛷
 */
/*:
 - callout(Error? 🛑): *Missing argument for parameter 'down' in call* means a call needs the new value. Add `, down: "..."` to it.
 */
/*
row(your: "bike", down: "street")
row(your: "sled", down: "hill")
*/

/*:
[Previous](@previous)  |  page 10 of 14  |  [Next: Argument Labels](@next)
 */
