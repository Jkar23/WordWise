import SwiftUI

// Reusable subview used inside the ForEach
struct DefinitionRowView: View {
    let item: DefinitionItem

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(item.partOfSpeech.capitalized)
                .font(.caption)
                .bold()
                .padding(.horizontal, 8)
                .padding(.vertical, 3)
                .background(Color.blue.opacity(0.15))
                .clipShape(Capsule())

            Text(item.definition)
                .font(.body)

            if let example = item.example {
                Text("\"\(example)\"")
                    .font(.subheadline)
                    .italic()
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    DefinitionRowView(item: DefinitionItem(
        partOfSpeech: "noun",
        definition: "A greeting (salutation) said when meeting someone.",
        example: "Hello, everyone."
    ))
}
