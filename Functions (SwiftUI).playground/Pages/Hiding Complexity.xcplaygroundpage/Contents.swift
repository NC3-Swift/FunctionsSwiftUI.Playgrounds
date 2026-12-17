import SwiftUI
import PlaygroundSupport

/*:
# 🫣 Hiding Complexity
Using functions looks **longer** than the plain list on page 3. So why bother?

 - 🧩 Each function does **one clear job**.
 - 🙈 You call a function knowing **what** it does, not **how**.
 - 📱 In a real app, nobody reads every line at once!

 All the song functions are already built into this page. 🎁 So the whole song is just:
 */
verseOne()
breatheBetweenVerses()
verseTwo()
breatheBetweenVerses()
verseThree()

PlaygroundPage.current.setLiveView(
    SongStage("🎶 The Whole Song")
        .padding()
        .frame(width: 480, height: 720)
)
/*:
 - Experiment: Move the lines around to sing the verses in a different order. 🔀 Copy a line to repeat a verse. Watch the stage change!
*/
/*:
 - callout(Tip 💡): Want to see how a function works? Hold **⌘ Command** and click its name, then choose **Jump to Definition**.

[Previous](@previous)  |  page 8 of 14  |  [Next: Change Something Once](@next)
 */
