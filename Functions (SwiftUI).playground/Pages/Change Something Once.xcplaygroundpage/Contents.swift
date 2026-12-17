import SwiftUI
import PlaygroundSupport

/*:
# ✏️ Change Something Once
 - 🔧 When work lives in a function, you change it in **one place**.
 - 🌍 The change shows up **everywhere** the function is called.

 `merrilyDream()`, `crocodileScream()`, `repetitiveTheme()` and `breatheBetweenVerses()` are built in. 🎁\
 The rest are declared here:
 */
func rowTheBoat() {
    sing("Row, row, row your boat")
    sing("Gently down the stream")
}

func verseOne() {
    rowTheBoat()
    merrilyDream()
}

func verseTwo() {
    rowTheBoat()
    crocodileScream()
}

func verseThree() {
    rowTheBoat()
    repetitiveTheme()
}

verseOne()
breatheBetweenVerses()
verseTwo()
breatheBetweenVerses()
verseThree()

struct SongReport: View {
    var body: some View {
        VStack(spacing: 12) {
            SongStage()
            SingerChart()
        }
        .padding()
        .frame(width: 480, height: 820)
    }
}

PlaygroundPage.current.setLiveView(SongReport())
/*:
 - callout(Exercise ✍️): The rhyme isn’t about boats anymore! 🚲\
 Change the two lines in `rowTheBoat()` so the song is about something else. Keep the pattern:\
 *verb, verb, verb your noun* 🎵\
 *la la la la rhyme* 🎵\
 Example: *“Ride, ride, ride your bike”*, *“With your cycling team”*
*/
/*:
 - callout(Think about it 🤔): You change **2 lines** of code. How many lines on the stage change? Check the chart. 📊

[Previous](@previous)  |  page 9 of 14  |  [Next: Parameters](@next)
 */
