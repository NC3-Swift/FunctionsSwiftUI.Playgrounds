/*:
# ♾️ Infinite Loops
What if a function calls **itself**? 🤯

 ![Lather, rinse, repeat; and verseOne() calling verseOne()](infinite-loop.png)

 - 🧴 Shampoo bottles say: *“Lather, rinse, repeat.”*
 - 🤖 A computer would lather, rinse, lather, rinse… forever!
 - 💥 This is an **infinite loop**. It isn’t truly infinite: the program runs out of memory and **crashes** (or the bottle runs out of shampoo 😅).
 */
/*:
 - Note: This page has no live view. An infinite loop never finishes, so the stage would never get its turn!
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
 - Experiment: Make an infinite loop! In `verseOne()`, add a call to `verseOne()` after `merrilyDream()`. Watch the console and sidebar. 👀\
 Then **delete that line** to stop the loop.

 - callout(Error? 🛑): The playground may freeze or crash. That’s expected! Delete the extra line, then click ▶︎ again. It can take a little while to recover. Infinite loops are hard work. 😮‍💨

[Previous](@previous)  |  page 7 of 14  |  [Next: Hiding Complexity](@next)
 */
