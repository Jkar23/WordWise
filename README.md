# WordWise

WordWise is a dictionary app I made with SwiftUI. You type in a word and it shows you how to say it, what it means, and some example sentences. You can filter by noun, verb, or adjective and save words you like. It gets all the info from the Free Dictionary API.

## Screenshots

<img width="362" height="577" alt="image" src="https://github.com/user-attachments/assets/f2a4b890-51fa-48c0-8a36-b7be5de222d2" />

<img width="399" height="576" alt="image" src="https://github.com/user-attachments/assets/19f952f4-0ee5-48af-9f66-73d80e2a1ada" />

<img width="400" height="597" alt="image" src="https://github.com/user-attachments/assets/e1ee600d-83f9-4fdd-8aa1-974ba7fd3a00" />

<img width="404" height="601" alt="image" src="https://github.com/user-attachments/assets/3af0329c-b17a-406a-944d-770f18fcd8ce" />



| Home | Search Results | Filtered by Verb | Favorites |
|------|----------------|------------------|-----------|
| ![Home](screenshots/home.png) | ![Search](screenshots/search.png) | ![Verb](screenshots/verb.png) | ![Favorites](screenshots/favorites.png) |

## Tools Used

- **Swift / SwiftUI**
- **Xcode**
- **[Free Dictionary API](https://dictionaryapi.dev/)** (found on the [public-apis](https://github.com/public-apis/public-apis) list, no API key needed)

## Features

- **Search any English word** and see its pronunciation, definitions, and example sentences
- **Part of speech filter** so you can only show noun, verb, adjective, or adverb definitions
- **Favorites** where you tap the star to save a word, and saved words show up as buttons you can tap to look them up again
- **Error messages** if a word isn't found or there's no internet

## How It Works

- `DictionaryService` has a static `fetchWord` function that calls the API with `async/await`
- The JSON gets decoded into Codable structs (`WordEntry`, `Meaning`, `Definition`)
- `ContentView` uses `@State` to keep track of the search text, the picked part of speech, and the results
- A `ForEach` shows each definition using a reusable `DefinitionRowView`
- `FavoriteButton` uses its own `@Binding` to update the favorites list in `ContentView`

## Obstacles

- **The API returns an array, not one object.** I had to decode `[WordEntry]` and just use the first one.
- **Words that don't exist break the decoding.** The API sends back a 404 with totally different JSON, so I had to check the status code first and show a "couldn't find" message.
- **The JSON is really nested.** Each word has meanings, and each meaning has definitions, so I flattened them into one list to make the `ForEach` and filter easier.
- **Build errors from running on Mac.** My project was set to run on "My Mac" at first, and some iPhone-only code wouldn't build. Switching to an iPhone simulator and cleaning the build folder fixed it.

## Future Additions

- Save favorites permanently so they don't disappear when you close the app (`@AppStorage` or SwiftData)
- Play the pronunciation audio (the API already gives audio links)
- Show synonyms and antonyms
- A "word of the day" on the home screen
- Search history
