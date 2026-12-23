extension LinkedIn.Post {
    public static let reserved: Set<Character> = ["|", "{", "}", "@", "[", "]", "(", ")", "<", ">", "#", "\\", "*", "_", "~"]

    public static func commentary(_ text: String) -> String {
        var result = ""
        var previous: Character? = nil
        var index = text.startIndex
        while index < text.endIndex {
            let character = text[index]
            index = text.index(after: index)
            let next = index < text.endIndex ? text[index] : nil
            let hashtag =
                character == "#" && (previous.map(\.isWhitespace) ?? true)
                && (next?.isLetter == true || next?.isNumber == true)
            if reserved.contains(character), !hashtag { result.append("\\") }
            result.append(character)
            previous = character
        }
        return result
    }
}
