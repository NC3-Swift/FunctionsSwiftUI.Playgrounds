// Shared SwiftUI building blocks for the pages in this playground.
// Students don't need to read this file. The pages use these views
// like LEGO bricks, so the code on each page stays short and readable.

import SwiftUI

// MARK: - 🎤 sing()

/// One line that was sung, and the name of the function that sang it.
public struct SungLine {
    public let text: String
    public let singer: String
}

/// Remembers every line that `sing()` has sung on this page.
public enum Stage {
    nonisolated(unsafe) public static var lines: [SungLine] = []
}

/// Works just like `print()`: it prints the line to the console.
/// It also puts the line on the karaoke stage, tagged with the
/// name of the function that sang it.
public func sing(_ line: String, singer: String = #function) {
    print(line)
    if Stage.lines.count < 500 {
        Stage.lines.append(SungLine(text: line, singer: singer))
    }
}

// MARK: - The nursery rhyme, ready made
// Used by "Hiding Complexity" and "Change Something Once".
// Any page that declares a function with the same name uses its own version instead.

public func rowTheBoat() {
    sing("Row, row, row your boat")
    sing("Gently down the stream")
}
public func merrilyDream() {
    sing("Merrily, merrily, merrily, merrily")
    sing("Life is but a dream")
}
public func crocodileScream() {
    sing("If you see a crocodile")
    sing("Don't forget to scream")
}
public func repetitiveTheme() {
    sing("This song is quite repetitive")
    sing("Can you spot the theme")
}
public func breatheBetweenVerses() {
    sing("        ~        ")
}
public func verseOne() {
    rowTheBoat()
    merrilyDream()
}
public func verseTwo() {
    rowTheBoat()
    crocodileScream()
}
public func verseThree() {
    rowTheBoat()
    repetitiveTheme()
}

// MARK: - Colors

let singerPalette: [Color] = [.blue, .pink, .orange, .green, .purple, .teal, .red, .indigo, .brown, .mint]

/// Each function gets its own color, in the order it first sang.
func singerColors(_ lines: [SungLine]) -> [String: Color] {
    var colors: [String: Color] = [:]
    for line in lines where colors[line.singer] == nil {
        colors[line.singer] = singerPalette[colors.count % singerPalette.count]
    }
    return colors
}

/// Lines sung straight from the page (not inside a function) get this tag.
func singerLabel(_ singer: String) -> String {
    singer.contains("(") ? singer : "📄 page"
}

func isBreath(_ text: String) -> Bool {
    text.trimmingCharacters(in: .whitespaces) == "~"
}

/// How many times each line of text was sung.
func lineCounts(_ lines: [SungLine]) -> [String: Int] {
    var counts: [String: Int] = [:]
    for line in lines where !isBreath(line.text) {
        counts[line.text, default: 0] += 1
    }
    return counts
}

/// The functions that sang, in the order they first sang.
func singerOrder(_ lines: [SungLine]) -> [String] {
    var order: [String] = []
    for line in lines where !order.contains(line.singer) {
        order.append(line.singer)
    }
    return order
}

/// How many lines each function sang.
func singerCounts(_ lines: [SungLine]) -> [String: Int] {
    var counts: [String: Int] = [:]
    for line in lines {
        counts[line.singer, default: 0] += 1
    }
    return counts
}

// MARK: - 🎤 Karaoke stage

/// Shows every sung line as a card. The tag on the right names the function that sang it.
/// Set showRepeats to true to put a badge on lines that appear more than once.
public struct SongStage: View {
    let title: String
    let showRepeats: Bool
    let lines: [SungLine]

    public init(_ title: String = "🎤 Karaoke Stage", showRepeats: Bool = false) {
        self.title = title
        self.showRepeats = showRepeats
        self.lines = Stage.lines
    }

    public var body: some View {
        let colors = singerColors(lines)
        let counts = lineCounts(lines)
        let sungCount = lines.filter { !isBreath($0.text) }.count

        return VStack(spacing: 10) {
            Text(title)
                .font(.largeTitle)
                .bold()
            if lines.isEmpty {
                Spacer()
                Text("🤫")
                    .font(.system(size: 80))
                Text("The stage is empty.")
                    .font(.title2)
                    .bold()
                Text("Call a function to start the song!")
                    .foregroundStyle(.secondary)
                Spacer()
            } else {
                if showRepeats {
                    HStack {
                        BigCount("Lines sung", sungCount, color: .purple)
                        BigCount("Different lines", counts.count, color: .green)
                    }
                }
                ScrollView {
                    VStack(spacing: 6) {
                        ForEach(Array(lines.enumerated()), id: \.offset) { _, line in
                            if isBreath(line.text) {
                                Text("〰️ breathe 〰️")
                                    .foregroundStyle(.secondary)
                                    .padding(.vertical, 2)
                            } else {
                                let color = colors[line.singer] ?? .blue
                                HStack(spacing: 8) {
                                    Text(line.text)
                                        .font(.title3)
                                    Spacer()
                                    if showRepeats, let count = counts[line.text], count > 1 {
                                        Text("×\(count)")
                                            .font(.headline)
                                            .foregroundStyle(.white)
                                            .padding(.horizontal, 8)
                                            .padding(.vertical, 2)
                                            .background(Color.red.gradient, in: Capsule())
                                    }
                                    if !showRepeats {
                                        Text(singerLabel(line.singer))
                                            .font(.caption.monospaced())
                                            .foregroundStyle(.white)
                                            .padding(.horizontal, 8)
                                            .padding(.vertical, 3)
                                            .background(color.gradient, in: Capsule())
                                    }
                                }
                                .padding(10)
                                .background(color.opacity(0.15), in: RoundedRectangle(cornerRadius: 10))
                            }
                        }
                    }
                }
            }
        }
    }
}

/// A big, bold number on a colored card.
public struct BigCount: View {
    let title: String
    let value: Int
    let color: Color

    public init(_ title: String, _ value: Int, color: Color = .purple) {
        self.title = title
        self.value = value
        self.color = color
    }

    public var body: some View {
        VStack(spacing: 2) {
            Text(title)
                .font(.headline)
            Text("\(value)")
                .font(.system(size: 36, weight: .heavy, design: .rounded))
        }
        .foregroundStyle(.white)
        .padding(10)
        .frame(maxWidth: .infinity)
        .background(color.gradient, in: RoundedRectangle(cornerRadius: 14))
    }
}

// MARK: - 📊 Who sang what?

/// A bar chart: how many lines each function sang.
public struct SingerChart: View {
    let lines: [SungLine]

    public init() {
        self.lines = Stage.lines.filter { !isBreath($0.text) }
    }

    public var body: some View {
        let colors = singerColors(lines)
        let order = singerOrder(lines)
        let counts = singerCounts(lines)
        let most = max(counts.values.max() ?? 1, 1)

        return VStack(alignment: .leading, spacing: 8) {
            Text("📊 Lines sung by each function")
                .font(.headline)
            ForEach(order, id: \.self) { singer in
                let count = counts[singer] ?? 0
                HStack(spacing: 8) {
                    Text(singerLabel(singer))
                        .font(.callout.monospaced())
                        .frame(width: 150, alignment: .leading)
                    GeometryReader { geometry in
                        RoundedRectangle(cornerRadius: 6)
                            .fill((colors[singer] ?? .blue).gradient)
                            .frame(width: geometry.size.width * CGFloat(count) / CGFloat(most))
                    }
                    .frame(height: 18)
                    Text("\(count)")
                        .bold()
                        .frame(width: 30)
                }
            }
        }
        .padding(12)
        .background(Color.gray.opacity(0.12), in: RoundedRectangle(cornerRadius: 14))
    }
}

// MARK: - 📦 What happens inside a function call

/// Shows a function call on top, the hidden steps in a closed box, and the result at the bottom.
public struct HiddenSteps: View {
    let call: String
    let steps: [String]
    let result: String
    let peek: Bool

    public init(call: String, steps: [String], result: String, peek: Bool = false) {
        self.call = call
        self.steps = steps
        self.result = result
        self.peek = peek
    }

    public var body: some View {
        VStack(spacing: 10) {
            Text("✍️ You write")
                .font(.headline)
            Text(call)
                .font(.system(.title, design: .monospaced))
                .bold()
                .padding(10)
                .frame(maxWidth: .infinity)
                .background(Color.blue.opacity(0.15), in: RoundedRectangle(cornerRadius: 12))
            Text("⬇️")
                .font(.title)
            VStack(alignment: .leading, spacing: 6) {
                Text(peek ? "📦 Inside the box" : "📦 Hidden details")
                    .font(.headline)
                ForEach(Array(steps.enumerated()), id: \.offset) { index, step in
                    HStack {
                        Text("\(index + 1).")
                            .bold()
                        Text(peek ? step : String(repeating: "▒", count: max(step.count / 2, 6)))
                    }
                    .foregroundStyle(peek ? Color.primary : Color.secondary)
                }
            }
            .padding(12)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.orange.opacity(0.15), in: RoundedRectangle(cornerRadius: 12))
            Text("⬇️")
                .font(.title)
            Text("🖥 \(result)")
                .font(.system(.title2, design: .monospaced))
                .padding(10)
                .frame(maxWidth: .infinity)
                .background(Color.green.opacity(0.18), in: RoundedRectangle(cornerRadius: 12))
        }
    }
}
