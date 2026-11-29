import Foundation

// MARK: - Codable structs that match the Free Dictionary API JSON

struct WordEntry: Codable {
    let word: String
    let phonetic: String?
    let meanings: [Meaning]
}

struct Meaning: Codable {
    let partOfSpeech: String
    let definitions: [Definition]
}

struct Definition: Codable {
    let definition: String
    let example: String?
}

// MARK: - One row in the list (flattened so ForEach is easy)

struct DefinitionItem: Identifiable {
    let id = UUID()
    let partOfSpeech: String
    let definition: String
    let example: String?
}

extension WordEntry {
    /// Turns the nested meanings -> definitions into one flat list of rows.
    var allDefinitions: [DefinitionItem] {
        meanings.flatMap { meaning in
            meaning.definitions.map { def in
                DefinitionItem(
                    partOfSpeech: meaning.partOfSpeech,
                    definition: def.definition,
                    example: def.example
                )
            }
        }
    }
}
