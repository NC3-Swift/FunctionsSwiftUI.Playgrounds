import SwiftUI
import PlaygroundSupport

/*:
# 🔁 Repeating Yourself
The code runs from top to bottom 👇 and sings a nursery rhyme. Look at the console **and** the stage.
 */
sing("Row, row, row your boat")
sing("Gently down the stream")
sing("Merrily, merrily, merrily, merrily")
sing("Life is but a dream")
sing("        ~        ")
sing("Row, row, row your boat")
sing("Gently down the stream")
sing("If you see a crocodile")
sing("Don't forget to scream")
sing("        ~        ")
sing("Row, row, row your boat")
sing("Gently down the stream")
sing("This song is quite repetitive")
sing("Can you spot the theme")

PlaygroundPage.current.setLiveView(
    SongStage("🔍 Spot the Repeats", showRepeats: true)
        .padding()
        .frame(width: 480, height: 720)
)
/*:
 ### Two things programmers try to avoid:
 - 🙅 Repeating themselves
 - 🙅 Repeating themselves 😉

 Writing the same code twice means:
 - ✍️ More to write
 - 🧠 More to understand
 - 🛠 More to fix
 */
/*:
 - callout(Think about it 🤔): The red **×** badges mark repeated lines. How many lines are repeats? How could you fix that? Find out on the next page.

[Previous](@previous)  |  page 3 of 14  |  [Next: A Single Piece of Work](@next)
 */
