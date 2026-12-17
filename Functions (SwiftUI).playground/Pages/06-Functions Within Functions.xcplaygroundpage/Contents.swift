import SwiftUI
import PlaygroundSupport

/*:
# 🪆 Functions Within Functions
 - 📦 A function groups lines of code and gives the group a name.
 - 📞 Calling it takes just **one line**…
 - 🪆 …and that line can go inside **another** function!

 ![verseOne() contains rowTheBoat() and merrilyDream()](nesting.png)
 */
func rowTheBoat() {
    sing("Row, row, row your boat")
    sing("Gently down the stream")
}

func merrilyDream() {
    sing("Merrily, merrily, merrily, merrily")
    sing("Life is but a dream")
}

func verseOne() {
    rowTheBoat()
    merrilyDream()
}

verseOne()

/*:
 - callout(Exercise ✍️): Write a function for a new second verse 🚢 using `laughingSubmarine()` below. Call it `submarineVerse()`. Then delete the opening and closing block comment marker lines under it to call it.
 */
func laughingSubmarine() {
    sing("Ha! Ha! Fooled you all")
    sing("I’m a submarine")
}

// Write the second verse function below


/*
submarineVerse()
*/

PlaygroundPage.current.setLiveView(
    SongStage()
        .padding()
        .frame(width: 480, height: 560)
)
/*:
 - callout(Tip 💡): Look at the tags. `verseOne()` never sings a line itself. It asks `rowTheBoat()` and `merrilyDream()` to do the singing.

[Previous](@previous)  |  page 6 of 14  |  [Next: Infinite Loops](@next)
 */
