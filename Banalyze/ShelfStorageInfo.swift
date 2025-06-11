import Foundation

let shelfStorageDatabase: [String: [String: String]] = [
    "banana": [
        "unripe": "2–7 days at room temperature before ripening",
        "fresh unripe": "1–3 days before ripening",
        "ripe": "2–3 days at room temp, refrigerate to extend",
        "fresh ripe": "1–2 days; refrigerate if needed",
        "overripe": "1–2 days; refrigerate or freeze",
        "rotten": "Dispose immediately"
    ],
    "avocado": [
        "unripe": "4–7 days at room temp before ripening",
        "fresh": "2–4 days before ripening",
        "ripe": "1–3 days at room temp, refrigerate to extend",
        "fresh ripe": "1–2 days; refrigerate immediately",
        "overripe": "1–2 days; consume quickly or freeze"
    ],
    "mango": [
        "unripe": "4–7 days at room temperature",
        "ripe": "3–5 days in fridge"
    ],
    "tomato": [
        "green": "5–7 days at room temperature",
        "ripe": "5–7 days room temp / 1–2 weeks fridge"
    ]
]

func shelfStorageLife(for fruit: String, ripeness: String) -> String {
    let fruitKey = fruit.lowercased().trimmingCharacters(in: .whitespacesAndNewlines)
    let normalizedRipeness = ripeness
        .lowercased()
        .replacingOccurrences(of: "(", with: "")
        .replacingOccurrences(of: ")", with: "")
        .replacingOccurrences(of: "-", with: "–")
        .replacingOccurrences(of: "_", with: " ")
        .replacingOccurrences(of: "  ", with: " ")
        .trimmingCharacters(in: .whitespacesAndNewlines)

    guard let fruitStages = shelfStorageDatabase[fruitKey] else {
        return "Storage info unavailable"
    }

    // Exact match first
    if let exact = fruitStages[normalizedRipeness] {
        return exact
    }

    // Partial matching (for misaligned ML labels)
    for (storedKey, value) in fruitStages {
        let keyNormalized = storedKey
            .lowercased()
            .replacingOccurrences(of: "(", with: "")
            .replacingOccurrences(of: ")", with: "")
            .replacingOccurrences(of: "-", with: "–")
            .replacingOccurrences(of: "_", with: " ")
            .replacingOccurrences(of: "  ", with: " ")
            .trimmingCharacters(in: .whitespacesAndNewlines)

        if keyNormalized.contains(normalizedRipeness) || normalizedRipeness.contains(keyNormalized) {
            return value
        }
    }

    return "Storage info unavailable"
}
