import SwiftUI
import PlaygroundSupport

/*:
# 🏷 Argument Labels
Each parameter can have **two** names:
 - 🏷 The **argument label** is used when you **call** the function.
 - 🔧 The **parameter name** is used **inside** the body.
 - 📖 Good labels make a call read like a sentence: `row(your: "boat")`

 ![Three kinds of labels: label same as name, custom label, and no label with an underscore](argument-labels.png)
 */
// 🏷 Label = name: write just one name, Swift uses it for both
func greet(name: String) {
    sing("Hello, \(name)! 👋")
}
greet(name: "Kim")

// ✨ Custom label: label first, then the parameter name
func row(your vehicle: String) {
    sing("Row, row, row your \(vehicle)")
}
row(your: "canoe")

// 🙈 No label: write _ in place of a label
// sing() is declared like this: func sing(_ line: String)
sing("No label needed!")

/*:
 ---
 ### 🎨 You’ve already used labels!
 SwiftUI modifiers are functions too. Look at their labels:
 - 📏 `.frame(width: 300, height: 120)` has two labels: `width` and `height`
 - 🧊 `.padding(20)` has no label
 */
struct LabelDemo: View {
    var body: some View {
        VStack(spacing: 12) {
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.orange.gradient)
                .frame(width: 300, height: 120)
            SongStage("🏷 Label Stage")
        }
        .padding(20)
        .frame(width: 480, height: 720)
    }
}

PlaygroundPage.current.setLiveView(LabelDemo())
/*:
 - Experiment: Change the **arguments** for `width` and `height` in `.frame(width: 300, height: 120)` and watch the rectangle change. 🟧 What happens if you swap the order of the labels?
*/
/*:
 - callout(Exercise ✍️): Write a function `cheer(for name: String)` that sings `"Go, \(name), go! 📣"`. Then delete the comment marker lines below (slash-star and star-slash) to call it.
*/
/*:
 - callout(Error? 🛑): *Incorrect argument label in call* means the label in the call doesn't match the declaration. Type the function name and let autocompletion fill in the labels.
*/

/*
cheer(for: "Kim")
cheer(for: "Jeremy")
*/

/*:
[Previous](@previous)  |  page 11 of 14  |  [Next: Wrapping Up](@next)
 */
