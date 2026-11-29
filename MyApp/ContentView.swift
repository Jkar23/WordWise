import SwiftUI

struct ContentView: View {
    // @State properties
    @State private var searchText = ""
    @State private var selectedPart = "all"
    @State private var entry: WordEntry?
    @State private var errorMessage: String?
    @State private var isLoading = false
    @State private var favorites: [String] = []

    let parts = ["all", "noun", "verb", "adjective", "adverb"]

    // Only show definitions that match the Picker
    var filteredDefinitions: [DefinitionItem] {
        guard let entry else { return [] }
        if selectedPart == "all" { return entry.allDefinitions }
        return entry.allDefinitions.filter { $0.partOfSpeech == selectedPart }
    }

    // Binding for FavoriteButton: is the current word in favorites?
    var isFavoriteBinding: Binding<Bool> {
        Binding(
            get: {
                guard let word = entry?.word else { return false }
                return favorites.contains(word)
            },
            set: { newValue in
                guard let word = entry?.word else { return }
                if newValue {
                    if !favorites.contains(word) { favorites.append(word) }
                } else {
                    favorites.removeAll { $0 == word }
                }
            }
        )
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 12) {
                // Input 1: TextField
                HStack {
                    TextField("Type a word...", text: $searchText)
                        .textFieldStyle(.roundedBorder)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .onSubmit { Task { await search() } }

                    Button("Search") {
                        Task { await search() }
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(searchText.trimmingCharacters(in: .whitespaces).isEmpty)
                }

                // Input 2: Picker
                Picker("Part of Speech", selection: $selectedPart) {
                    ForEach(parts, id: \.self) { part in
                        Text(part.capitalized).tag(part)
                    }
                }
                .pickerStyle(.segmented)

                // Saved words
                if !favorites.isEmpty {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack {
                            ForEach(favorites, id: \.self) { word in
                                Button(word) {
                                    searchText = word
                                    Task { await search() }
                                }
                                .buttonStyle(.bordered)
                            }
                        }
                    }
                }

                // Results
                if isLoading {
                    Spacer()
                    ProgressView()
                    Spacer()
                } else if let errorMessage {
                    Spacer()
                    Text(errorMessage)
                        .foregroundStyle(.secondary)
                    Spacer()
                } else if let entry {
                    HStack {
                        VStack(alignment: .leading) {
                            Text(entry.word)
                                .font(.largeTitle)
                                .bold()
                            if let phonetic = entry.phonetic {
                                Text(phonetic)
                                    .foregroundStyle(.secondary)
                            }
                        }
                        Spacer()
                        FavoriteButton(isFavorite: isFavoriteBinding)
                    }

                    if filteredDefinitions.isEmpty {
                        Spacer()
                        Text("No \(selectedPart) definitions for this word.")
                            .foregroundStyle(.secondary)
                        Spacer()
                    } else {
                        // ForEach with reusable subview
                        List {
                            ForEach(filteredDefinitions) { item in
                                DefinitionRowView(item: item)
                            }
                        }
                        .listStyle(.plain)
                    }
                } else {
                    Spacer()
                    Text("Search for a word to get started!")
                        .foregroundStyle(.secondary)
                    Spacer()
                }
            }
            .padding()
            .navigationTitle("WordWise")
        }
    }

    func search() async {
        let word = searchText.trimmingCharacters(in: .whitespaces)
        guard !word.isEmpty else { return }

        isLoading = true
        errorMessage = nil

        do {
            entry = try await DictionaryService.fetchWord(word)
            selectedPart = "all"
        } catch DictionaryError.wordNotFound {
            entry = nil
            errorMessage = "Couldn't find \"\(word)\". Check the spelling?"
        } catch {
            entry = nil
            errorMessage = "Something went wrong. Check your internet and try again."
        }

        isLoading = false
    }
}

#Preview {
    ContentView()
}
