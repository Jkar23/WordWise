import Foundation

enum DictionaryError: Error {
    case badURL
    case wordNotFound
    case badResponse
}

class DictionaryService {
    static let baseURL = "https://api.dictionaryapi.dev/api/v2/entries/en/"

    /// Looks up a word and returns the first entry from the API.
    static func fetchWord(_ word: String) async throws -> WordEntry {
        let cleaned = word.trimmingCharacters(in: .whitespaces).lowercased()

        guard let encoded = cleaned.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed),
              let url = URL(string: baseURL + encoded) else {
            throw DictionaryError.badURL
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        // The API sends a 404 (with different JSON) when it doesn't know the word
        if let http = response as? HTTPURLResponse {
            if http.statusCode == 404 { throw DictionaryError.wordNotFound }
            if http.statusCode != 200 { throw DictionaryError.badResponse }
        }

        // The API returns an ARRAY of entries, not just one object
        let entries = try JSONDecoder().decode([WordEntry].self, from: data)

        guard let first = entries.first else {
            throw DictionaryError.wordNotFound
        }
        return first
    }
}
