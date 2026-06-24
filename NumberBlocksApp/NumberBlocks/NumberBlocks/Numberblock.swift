import SwiftUI

/// One Numberblock character: its value, name, signature colour and a fun fact.
struct Numberblock: Identifiable, Equatable {
    let value: Int
    let name: String
    let color: Color
    let fact: String

    var id: Int { value }

    /// A friendly text colour that reads well on top of the block colour.
    var inkColor: Color {
        value == 10 ? Color(red: 0.55, green: 0.42, blue: 0.05) : .white
    }
}

enum NumberblockLibrary {
    /// Colours roughly follow the show: 1 red, 2 orange, 3 yellow ... 10 gold.
    static let all: [Numberblock] = [
        Numberblock(value: 1,  name: "One",   color: Color(red: 0.91, green: 0.18, blue: 0.20), fact: "One is the start of everything!"),
        Numberblock(value: 2,  name: "Two",   color: Color(red: 0.96, green: 0.55, blue: 0.13), fact: "Two loves to do things in pairs."),
        Numberblock(value: 3,  name: "Three", color: Color(red: 0.98, green: 0.80, blue: 0.15), fact: "Three is a tower of three blocks."),
        Numberblock(value: 4,  name: "Four",  color: Color(red: 0.36, green: 0.74, blue: 0.36), fact: "Four can make a perfect square!"),
        Numberblock(value: 5,  name: "Five",  color: Color(red: 0.20, green: 0.74, blue: 0.72), fact: "Five has a high five for you!"),
        Numberblock(value: 6,  name: "Six",   color: Color(red: 0.25, green: 0.46, blue: 0.90), fact: "Six makes two rows of three."),
        Numberblock(value: 7,  name: "Seven", color: Color(red: 0.55, green: 0.35, blue: 0.85), fact: "Seven is a lucky rainbow number."),
        Numberblock(value: 8,  name: "Eight", color: Color(red: 0.93, green: 0.36, blue: 0.66), fact: "Eight is double four. Octoblock!"),
        Numberblock(value: 9,  name: "Nine",  color: Color(red: 0.45, green: 0.55, blue: 0.62), fact: "Nine is a big square: three by three."),
        Numberblock(value: 10, name: "Ten",   color: Color(red: 1.00, green: 0.84, blue: 0.25), fact: "Ten is one and zero together. Hooray!")
    ]

    static func block(for value: Int) -> Numberblock {
        all.first(where: { $0.value == value }) ?? all[0]
    }
}
