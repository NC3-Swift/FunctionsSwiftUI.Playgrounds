import SwiftUI
import PlaygroundSupport

/*:
# 📞 Calling a Function
You’ve already used a function: `print()`! Using a function is called **calling** it.
 */
print("Hello, world!")
print(360)
/*:
 ### 📦 What `print()` does behind the scenes
 - 🔤 Turns what you give it (even a number) into text
 - ↩️ Adds a new line at the end
 - 🖥 Shows the text in the console
 */
/*:
 - callout(The big idea 💡): You don’t need to know **how** `print()` works to use it. Someone else wrote it once. Everyone reuses it. ♻️

 ---
 ### 🎤 Meet `sing()`
 This playground comes with a function called `sing()`. It works like `print()`, **and** it shows each line on a karaoke stage. You don’t need to know how it works either!
 */
sing("Hello, world!")
sing("Functions are fun")

struct InsidePrint: View {
    var body: some View {
        HiddenSteps(
            call: "print(360)",
            steps: [
                "Turn 360 into the text \"360\"",
                "Add a new line at the end",
                "Send the text to the console"
            ],
            result: "360",
            peek: false
        )
        .padding()
        .frame(width: 480, height: 560)
    }
}

PlaygroundPage.current.setLiveView(InsidePrint())
/*:
 - Experiment: Change `peek: false` to `peek: true` to open the box and see the hidden steps. 👀

 - Experiment: Change the number in `print(360)` and in `call: "print(360)"`. Then add your own `sing("...")` line above. Want to see the stage? Change `InsidePrint()` to `SongStage()` in the last line of code.

[Previous](@previous)  |  page 2 of 14  |  [Next: Repeating Yourself](@next)
 */
