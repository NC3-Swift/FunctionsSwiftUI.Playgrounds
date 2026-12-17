import SwiftUI
import PlaygroundSupport

/*:
# ✂️ Breaking It Down
Each verse of the rhyme follows a pattern:
 - 🚣 Lines 1 and 2 are the **same** every verse
 - 🎶 Lines 3 and 4 **change** every verse
 - 〰️ Take a breath between verses
 */
/*:
 - Note: Splitting a long list of steps into small, meaningful pieces is called **decomposition**. 🧩
 */
func rowTheBoat() {
    sing("Row, row, row your boat")
    sing("Gently down the stream")
}

func merrilyDream() {
    sing("Merrily, merrily, merrily, merrily")
    sing("Life is but a dream")
}

func breatheBetweenVerses() {
    sing("        ~        ")
}
//: Now sing verse one and the start of verse two:
rowTheBoat()
merrilyDream()
breatheBetweenVerses()
rowTheBoat()

/*:
 - callout(Exercise ✍️): Write a function called `crocodileScream()` for the last two lines of verse two:\
 *“If you see a crocodile”*\
 *“Don't forget to scream”*\
 Then call it under your function to finish the verse. 🐊
 */


PlaygroundPage.current.setLiveView(
    SongStage()
        .padding()
        .frame(width: 480, height: 560)
)
/*:
 - callout(Tip 💡): Each tag on the stage names the function that sang the line. Same color = same function.

[Previous](@previous)  |  page 5 of 14  |  [Next: Functions Within Functions](@next)
 */
